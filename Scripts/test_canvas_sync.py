"""Offline checks for complete scans and preservation of course materials."""

import base64
import contextlib
import hashlib
import io
import json
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

import canvas_sync as sync


class CanvasSyncTests(unittest.TestCase):
    def setUp(self):
        sync.API_CACHE.clear()
        sync.SCAN_WARNINGS.clear()
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        setting = patch.object(sync, "REPO_ROOT", str(self.root))
        setting.start()
        self.addCleanup(setting.stop)

    def response(self, data, status=200, link=""):
        return json.dumps({"status": status, "body": json.dumps(data), "link": link})

    def test_pagination_follows_opaque_next_even_on_a_short_page(self):
        next_url = sync.CANVAS_ORIGIN + "/api/v1/courses/1/files?cursor=opaque"
        with patch.object(sync, "browser_run", side_effect=[
                self.response([{"id": 1}], link=f'<{next_url}>; rel="next"'),
                self.response([{"id": 2}])]) as browser:
            self.assertEqual(sync.canvas_api_list("/api/v1/courses/1/files?per_page=100"), [{"id": 1}, {"id": 2}])
        self.assertIn(next_url, browser.call_args_list[1].args[0])

    def test_pagination_does_not_follow_an_external_origin(self):
        with patch.object(sync, "browser_run", return_value=self.response([], link='<https://example.org/api/v1/files>; rel="next"')):
            with self.assertRaisesRegex(RuntimeError, "outside"):
                sync.canvas_api_list("/api/v1/courses/1/files")

    def test_login_html_is_an_error_rather_than_an_empty_course(self):
        response = json.dumps({"status": 200, "body": "<html>Login</html>", "link": ""})
        with patch.object(sync, "browser_run", return_value=response):
            with self.assertRaisesRegex(RuntimeError, "login page"):
                sync.canvas_api_get("/api/v1/users/self")

    def test_transient_read_error_recovers_and_is_cached(self):
        with patch.object(sync, "browser_run", side_effect=[self.response({}, 503), self.response({"id": 1})]) as browser, \
                patch.object(sync.time, "sleep") as wait:
            self.assertEqual(sync.canvas_api_get("/api/v1/users/self"), {"id": 1})
            self.assertEqual(sync.canvas_api_get("/api/v1/users/self"), {"id": 1})
        self.assertEqual(browser.call_count, 2)
        wait.assert_called_once_with(1)

    def test_incomplete_download_does_not_replace_an_existing_document(self):
        dest = self.root / "notes.pdf"
        dest.write_bytes(b"Existing notes")
        with patch.object(sync, "browser_run", return_value=base64.b64encode(b"partial").decode()):
            with self.assertRaisesRegex(RuntimeError, "Incomplete download"):
                sync.download_file_to("https://canvas.calpoly.edu/files/1/download", str(dest), expected_size=100)
        self.assertEqual(dest.read_bytes(), b"Existing notes")
        self.assertEqual(list(self.root.glob(".canvas-*")), [])

    def test_content_hash_confirms_a_renamed_duplicate(self):
        data = b"Same file under another name"
        dest = self.root / "new-name.pdf"
        with patch.object(sync, "browser_run", return_value=base64.b64encode(data).decode()):
            result = sync.download_file_to("https://canvas.calpoly.edu/files/1/download", str(dest), len(data),
                                           {hashlib.sha256(data).hexdigest(): "existing.pdf"})
        self.assertIsNone(result)
        self.assertFalse(dest.exists())

    def test_valid_download_replaces_only_after_validation(self):
        data = b"New lecture notes"
        dest = self.root / "notes.pdf"
        dest.write_bytes(b"Old notes")
        with patch.object(sync, "browser_run", return_value=base64.b64encode(data).decode()):
            self.assertEqual(sync.download_file_to("https://canvas.calpoly.edu/files/1/download", str(dest), len(data)), len(data))
        self.assertEqual(dest.read_bytes(), data)
        self.assertEqual(list(self.root.glob(".canvas-*")), [])

    def test_browser_requests_poll_briefly_and_read_in_chunks(self):
        calls = []

        def page(js):
            calls.append(js)
            if "return 'started'" in js:
                return "started"
            if "PENDING" in js:
                return "PENDING" if len(calls) < 4 else "LEN:5"
            if ".slice(0, 3)" in js:
                return "abc"
            if ".slice(3, 6)" in js:
                return "de"
            return "ok"

        with patch.object(sync, "arc_eval", side_effect=page), patch.object(sync, "CHUNK_CHARS", 3), \
                patch.object(sync.time, "sleep"):
            self.assertEqual(sync.browser_run("return 'abcde';"), "abcde")
        self.assertNotIn("XMLHttpRequest", "".join(calls))
        self.assertIn("delete window.__canvasSync", calls[-1])

    def test_browser_request_error_is_reported(self):
        def page(js):
            return "started" if "return 'started'" in js else ("ERROR:TypeError" if "PENDING" in js else "ok")

        with patch.object(sync, "arc_eval", side_effect=page):
            with self.assertRaisesRegex(RuntimeError, "TypeError"):
                sync.browser_run("throw new TypeError();")

    def test_model_selection_assignment_goes_into_homeworks(self):
        path = sync.target_dest_for_file("SS1-ECON5015-ComputingMLEcon", "model_selection_assignment_2026.docx", "files_api")
        self.assertIn("/Homeworks/Model_Selection/", path)

    def test_week11_is_not_mistaken_for_week1(self):
        course = "SS1-ECON5040-DynamicStochasticModeling"
        for filename, folder in (("Week11_Lecture_1_Euler_to_Lucas_Tree.ipynb", "/In_Class_Notebooks/Week11_Asset_Pricing/"),
                                 ("Week11_Markov_Asset_Pricing_Problem_Set.pdf", "/ProblemSets/ProblemSet10/"),
                                 ("Week11_Markov_Asset_Pricing_Starter.ipynb", "/ProblemSets/ProblemSet10/"),
                                 ("Week11_Lecture_Notes.pdf", "/Lecture_Notes/Week11_Lucas_Tree/")):
            with self.subTest(filename=filename):
                self.assertIn(folder, sync.target_dest_for_file(course, filename, "module:Week 11"))

    def test_filename_cannot_escape_a_course_folder(self):
        for filename in ("../notes.pdf", "..\\notes.pdf", "/tmp/notes.pdf"):
            with self.subTest(filename=filename), self.assertRaises(RuntimeError):
                sync.target_dest_for_file("SS1-ECON5015-ComputingMLEcon", filename, "files_api")

    def test_same_size_with_a_different_name_is_not_silently_skipped(self):
        folder = "SS1-ECON5021-AdvEconometrics1"
        existing = self.root / folder / "Lecture_Notes" / "old.pdf"
        existing.parent.mkdir(parents=True)
        existing.write_bytes(b"x" * 6000)
        metadata = {"id": 1, "display_name": "new.pdf", "size": 6000,
                    "url": "https://canvas.calpoly.edu/files/1/download"}
        with patch.object(sync, "COURSE_MAP", {1: folder}), \
                patch.object(sync, "find_canvas_tab", return_value=sync.CANVAS_ORIGIN), \
                patch.object(sync, "canvas_api_get", return_value={"id": 1}), \
                patch.object(sync, "canvas_api_list", side_effect=lambda path: [metadata] if "/files?" in path else []), \
                patch.object(sync.subprocess, "run", return_value=subprocess.CompletedProcess([], 0, stdout=b"")), \
                contextlib.redirect_stdout(io.StringIO()) as output:
            sync.run_sync(dry_run=True)
        self.assertIn("DIFFERENTIALS FOUND: 1", output.getvalue())
        self.assertEqual(existing.read_bytes(), b"x" * 6000)
        self.assertFalse((existing.parent / "new.pdf").exists())

    def test_updated_document_preserves_existing_local_edits(self):
        folder = "SS1-ECON5021-AdvEconometrics1"
        relative = folder + "/Lecture_Notes/notes.pdf"
        existing = self.root / relative
        existing.parent.mkdir(parents=True)
        existing.write_bytes(b"My local edits")
        metadata = {"id": 7, "display_name": "notes.pdf", "size": 100,
                    "url": "https://canvas.calpoly.edu/files/7/download"}

        def git_result(command, **kwargs):
            paths = (relative + "\0").encode() if "-m" in command else b""
            return subprocess.CompletedProcess(command, 0, stdout=paths)

        with patch.object(sync, "COURSE_MAP", {1: folder}), \
                patch.object(sync, "find_canvas_tab", return_value=sync.CANVAS_ORIGIN), \
                patch.object(sync, "canvas_api_get", return_value={"id": 1}), \
                patch.object(sync, "canvas_api_list", side_effect=lambda path: [metadata] if "/files?" in path else []), \
                patch.object(sync.subprocess, "run", side_effect=git_result), contextlib.redirect_stdout(io.StringIO()) as output:
            sync.run_sync(dry_run=True)
        self.assertIn("notes (Canvas 7).pdf", output.getvalue())
        self.assertEqual(existing.read_bytes(), b"My local edits")

    def test_module_items_omitted_from_inline_response_are_still_scanned(self):
        folder = "SS1-ECON5040-DynamicStochasticModeling"
        endpoints = []

        def listing(path):
            endpoints.append(path)
            if "/modules?" in path:
                return [{"id": 2, "name": "Week 11", "items_count": 1, "items": None}]
            if "/modules/2/items?" in path:
                return [{"type": "File", "content_id": 7, "title": "Week11_notes.pdf"}]
            return []

        metadata = {"7": {"id": 7, "display_name": "Week11_notes.pdf", "size": 100,
                          "url": "https://canvas.calpoly.edu/files/7/download"}}
        with patch.object(sync, "COURSE_MAP", {1: folder}), \
                patch.object(sync, "find_canvas_tab", return_value=sync.CANVAS_ORIGIN), \
                patch.object(sync, "canvas_api_get", return_value={"id": 1}), \
                patch.object(sync, "canvas_api_list", side_effect=listing), \
                patch.object(sync, "browser_run", return_value=json.dumps(metadata)), \
                patch.object(sync.subprocess, "run", return_value=subprocess.CompletedProcess([], 0, stdout=b"")), \
                contextlib.redirect_stdout(io.StringIO()) as output:
            sync.run_sync(dry_run=True)
        self.assertIn("/api/v1/courses/1/modules/2/items?per_page=100", endpoints)
        self.assertIn("Week11_Lucas_Tree/Week11_notes.pdf", output.getvalue())

    def test_matching_by_module_item_title_with_extension(self):
        folder = "SS1-ECON5015-ComputingMLEcon"
        existing = self.root / folder / "Lecture_Notes" / "Introduction to Python.pptx"
        existing.parent.mkdir(parents=True)
        existing.write_bytes(b"ppt content" * 100)
        file_size = len(existing.read_bytes())

        # Module item has title 'Introduction to Python', but file metadata has display_name 'lecture1 2024.pptx'
        module_item = {"type": "File", "content_id": 99, "title": "Introduction to Python"}
        metadata = {"99": {"id": 99, "display_name": "lecture1 2024.pptx", "size": file_size,
                           "url": "https://canvas.calpoly.edu/files/99/download"}}

        def listing(path):
            if "/modules?" in path:
                return [{"id": 1, "name": "Module 1", "items_count": 1, "items": [module_item]}]
            return []

        with patch.object(sync, "COURSE_MAP", {1: folder}), \
                patch.object(sync, "find_canvas_tab", return_value=sync.CANVAS_ORIGIN), \
                patch.object(sync, "canvas_api_get", return_value={"id": 1}), \
                patch.object(sync, "canvas_api_list", side_effect=listing), \
                patch.object(sync, "browser_run", return_value=json.dumps(metadata)), \
                patch.object(sync.subprocess, "run", return_value=subprocess.CompletedProcess([], 0, stdout=b"")), \
                contextlib.redirect_stdout(io.StringIO()) as output:
            sync.run_sync(dry_run=True)
        # Should recognize the file as already present and not report a differential
        self.assertIn("DIFFERENTIALS FOUND: 0", output.getvalue())

    def test_matching_by_normalized_filename_with_punctuation(self):
        folder = "SS1-ECON5040-DynamicStochasticModeling"
        existing = self.root / folder / "Readings" / "WSJ - Printing Covid Lessons Learned Four Years Later.pdf"
        existing.parent.mkdir(parents=True)
        existing.write_bytes(b"pdf content" * 50)
        file_size = len(existing.read_bytes())

        # Canvas file has comma in name: 'WSJ - Printing Covid Lessons Learned, Four Years Later.pdf'
        metadata = {"id": 88, "display_name": "WSJ - Printing Covid Lessons Learned, Four Years Later.pdf",
                    "size": file_size, "url": "https://canvas.calpoly.edu/files/88/download"}

        with patch.object(sync, "COURSE_MAP", {1: folder}), \
                patch.object(sync, "find_canvas_tab", return_value=sync.CANVAS_ORIGIN), \
                patch.object(sync, "canvas_api_get", return_value={"id": 1}), \
                patch.object(sync, "canvas_api_list", side_effect=lambda p: [metadata] if "/files?" in p else []), \
                patch.object(sync.subprocess, "run", return_value=subprocess.CompletedProcess([], 0, stdout=b"")), \
                contextlib.redirect_stdout(io.StringIO()) as output:
            sync.run_sync(dry_run=True)
        self.assertIn("DIFFERENTIALS FOUND: 0", output.getvalue())

    def test_econ5015_quiz_and_exam_routing(self):
        course = "SS1-ECON5015-ComputingMLEcon"
        self.assertIn("/Quizzes/Practice/", sync.target_dest_for_file(course, "quiz_practice_2026.docx", "module"))
        self.assertIn("/Quizzes/", sync.target_dest_for_file(course, "quiz_1.docx", "module"))
        self.assertIn("/Homeworks/Exams/Midterm/Practice/", sync.target_dest_for_file(course, "midterm_additional_practice.docx", "module"))
        self.assertIn("/Homeworks/Homework5/Algorithmic_Efficiency/", sync.target_dest_for_file(course, "hw_algorithmic_efficiency.docx", "module"))

    def test_econ5040_prelim_and_final_project_routing(self):
        course = "SS1-ECON5040-DynamicStochasticModeling"
        self.assertIn("/Course_Info/Exams/Prelim/", sync.target_dest_for_file(course, "prelim2026.pdf", "module"))
        self.assertIn("/Final_Project/", sync.target_dest_for_file(course, "final_project.pdf", "module:Final Project"))
        self.assertIn("/Readings/", sync.target_dest_for_file(course, "covid_lessons.pdf", "module:Finals week"))

    def test_econ5040_week13_and_answer_key_routing(self):
        course = "SS1-ECON5040-DynamicStochasticModeling"
        self.assertIn("/ProblemSets/ProblemSet10/", sync.target_dest_for_file(course, "Week11_Markov_Asset_Pricing_Answer_Key.ipynb", "module:Week 11"))
        self.assertIn("/ProblemSets/ProblemSet12/", sync.target_dest_for_file(course, "Week13_Problem_Set.pdf", "module:Week 13: Incomplete Markets"))
        self.assertIn("/ProblemSets/ProblemSet12/", sync.target_dest_for_file(course, "Week13_Starter.ipynb", "module:Week 13: Incomplete Markets"))
        self.assertIn("/Lecture_Notes/Week13_Incomplete_Markets/", sync.target_dest_for_file(course, "lecture1_hall.pdf", "module:Week 13: Incomplete Markets"))
        self.assertIn("/Lecture_Notes/Week13_Incomplete_Markets/", sync.target_dest_for_file(course, "lecture2_bewley.pdf", "module:Week 13: Incomplete Markets"))

    def test_extract_file_ids_from_html_handles_encoded_urls(self):
        html = '<a href="/courses/1/files%2F12345/download?file_id%3D67890&amp;attachment_id%3D11223">Link</a>'
        fids = sync.extract_file_ids_from_html(html)
        self.assertIn("12345", fids)
        self.assertIn("67890", fids)
        self.assertIn("11223", fids)

    def test_module_file_without_content_id_uses_url(self):
        folder = "SS1-ECON5015-ComputingMLEcon"
        module_item = {"type": "File", "content_id": None, "title": "Missing ID Doc", "url": "https://canvas.calpoly.edu/api/v1/courses/1/files/54321"}
        metadata = {"54321": {"id": 54321, "display_name": "test_doc.pdf", "size": 100,
                              "url": "https://canvas.calpoly.edu/files/54321/download"}}

        def listing(path):
            if "/modules?" in path:
                return [{"id": 1, "name": "Module 1", "items_count": 1, "items": [module_item]}]
            return []

        with patch.object(sync, "COURSE_MAP", {1: folder}), \
                patch.object(sync, "find_canvas_tab", return_value=sync.CANVAS_ORIGIN), \
                patch.object(sync, "canvas_api_get", return_value={"id": 1}), \
                patch.object(sync, "canvas_api_list", side_effect=listing), \
                patch.object(sync, "browser_run", return_value=json.dumps(metadata)), \
                patch.object(sync.subprocess, "run", return_value=subprocess.CompletedProcess([], 0, stdout=b"")), \
                contextlib.redirect_stdout(io.StringIO()) as output:
            sync.run_sync(dry_run=True)
        self.assertIn("test_doc.pdf", output.getvalue())

    def _plan_sir_model(self, seeded, placed=()):
        folder = "SS1-ECON5040-DynamicStochasticModeling"
        old = self.root / folder / "Final_Project" / "sir_model.ipynb"
        old.parent.mkdir(parents=True)
        old.write_bytes(b"x" * 340910)
        meta = {"id": 22191312, "display_name": "sir_model.ipynb", "size": 340910,
                "url": "https://canvas.calpoly.edu/files/22191312/download"}
        finfo = {"source": "module:Week 15: Review and Project Development", "title": "sir_model.ipynb", "meta": meta,
                 "refs": [{"source": "module:Week 15: Review and Project Development", "title": "sir_model.ipynb"}]}
        mcourse = {"seeded": seeded, "files": {}}
        if placed:
            mcourse["files"]["22191312"] = {"name": "sir_model.ipynb", "size": 340910, "placements": list(placed)}
        local = [{"filename": "sir_model.ipynb", "full_path": str(old), "size": 340910, "rel_path": "x"}]
        return sync.plan_file("22191312", finfo, folder, mcourse, seeded, sync.build_legacy_index(local), set(), set())

    def test_identical_copy_elsewhere_does_not_hide_a_file_posted_in_a_new_week(self):
        actions = self._plan_sir_model(seeded=True)
        self.assertEqual([a["kind"] for a in actions], ["new"])
        self.assertTrue(actions[0]["dest"].endswith("In_Class_Notebooks/Week15/sir_model.ipynb"))

    def test_already_delivered_placement_is_not_downloaded_again(self):
        placed = ["SS1-ECON5040-DynamicStochasticModeling/In_Class_Notebooks/Week15/sir_model.ipynb"]
        self.assertEqual(self._plan_sir_model(seeded=True, placed=placed), [])

    def test_first_scan_of_a_course_keeps_old_name_matching_to_seed_history(self):
        self.assertEqual([a["kind"] for a in self._plan_sir_model(seeded=False)], ["adopt"])

    def test_week_folder_reuses_existing_titled_week_directory(self):
        folder = "SS1-ECON5040-DynamicStochasticModeling"
        (self.root / folder / "In_Class_Notebooks" / "Week14_Aiyagari_Model").mkdir(parents=True)
        self.assertTrue(sync.week_dir(folder, "In_Class_Notebooks", 14).endswith("Week14_Aiyagari_Model"))
        self.assertTrue(sync.week_dir(folder, "In_Class_Notebooks", 15).endswith("Week15"))
        self.assertIn("/In_Class_Notebooks/Week15/", sync.target_dest_for_file(folder, "sir_model.ipynb", "module:Week 15: Review and Project Development"))

    def test_ps_is_matched_as_a_token_not_inside_words(self):
        self.assertTrue(sync.is_ps("ps4_sol.pdf"))
        self.assertFalse(sync.is_ps("module:week 15: topics and steps"))

    def test_commit_message_names_courses_and_files(self):
        message = sync.commit_message(["SS1-ECON5040-DynamicStochasticModeling/a.pdf", "SS1-ECON5021-AdvEconometrics1/b.pdf"])
        self.assertTrue(message.startswith("Canvas sync: add 2 files for ECON 5040, ECON 5021"))


if __name__ == "__main__":
    unittest.main()
