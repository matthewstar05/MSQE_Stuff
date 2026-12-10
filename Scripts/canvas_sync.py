#!/usr/bin/env python3
"""
Canvas Course Sync for MSQE_Stuff
Scrapes Canvas LMS via active Arc browser session, identifies course differentials,
downloads newly published files into the appropriate course directories, and
optionally commits and pushes according to AGENTS.md rules.

What counts as "already synced": Canvas file IDs are tracked in
Scripts/canvas_sync_manifest.json as (file ID -> destinations it was delivered to).
A file posted directly in a module is placed at that module's destination unless that
exact (file ID, destination) pair was already delivered or a file already sits there, so
a re-posted or identical file in a *new* module/week lands in its own folder even when a
same-named copy exists elsewhere in the course. The first time a course is scanned (no
manifest entry yet) the old name/size matching seeds the manifest so history is not
re-downloaded in bulk.
"""

import os
import sys
import json
import time
import base64
import re
import shutil
import hashlib
import argparse
import subprocess
import tempfile
from pathlib import Path
from urllib.parse import urljoin, urlsplit

REPO_ROOT = str(Path(__file__).resolve().parents[1])
DOWNLOADS_DIR = os.path.expanduser("~/Downloads")
CANVAS_ORIGIN = "https://canvas.calpoly.edu"
API_CACHE = {}
SCAN_WARNINGS = set()

COURSE_MAP = {
    192233: "SS1-ECON5015-ComputingMLEcon",
    194701: "SS1-ECON5021-AdvEconometrics1",
    193727: "SS1-ECON5030-MicroeconomicAnalysis",
    192053: "SS1-ECON5040-DynamicStochasticModeling",
    192663: "SS1-ECON5560-AppliedEconProj1",
    197333: "EXT/Graduate_Student_Materials",
    185611: "SP26-ECON470-MicroeconAI",
    187003: "SU26-GSE510-MathEcon"
}

# ----------------------------------------------------------------------
# Browser Communication (Arc AppleScript)
# ----------------------------------------------------------------------

# Arc runs each AppleScript `execute` on its main thread and waits for the page's
# answer, so every call must return at once: requests run as async fetches in the
# page and are polled with tiny evals. A synchronous XHR here freezes all of Arc.
# The tab is addressed by id and never selected, so it can stay in the background.
CANVAS_TAB = {}
POLL_SECONDS = 0.25
CHUNK_CHARS = 512 * 1024
JOB_TIMEOUT = 300


def _osascript(script, timeout):
    return subprocess.run(['osascript', '-e', script], capture_output=True, text=True, timeout=timeout)


def find_canvas_tab():
    """Find a signed-in Canvas tab in Arc and remember it (selecting it only if Arc hangs)."""
    applescript = '''
    tell application "Arc"
        repeat with w in windows
            try
                if (URL of active tab of w) starts with "https://canvas.calpoly.edu" then
                    return (id of w) & " " & (id of active tab of w) & " " & (URL of active tab of w)
                end if
            end try
        end repeat
        repeat with w in windows
            repeat with t in tabs of w
                try
                    if (URL of t) starts with "https://canvas.calpoly.edu" then
                        return (id of w) & " " & (id of t) & " " & (URL of t)
                    end if
                end try
            end repeat
        end repeat
        return "NOT_FOUND"
    end tell
    '''
    p = _osascript(applescript, 20)
    if p.returncode:
        raise RuntimeError("Could not inspect Arc's Canvas tab: " + p.stderr.strip())
    parts = p.stdout.strip().split(" ", 2)
    if len(parts) != 3:
        CANVAS_TAB.clear()
        return "NOT_FOUND"
    CANVAS_TAB.update(window=parts[0], tab=parts[1])
    return parts[2]


def select_canvas_tab():
    """Bring the Canvas tab to the front. Arc only answers `execute javascript` promptly for
    the foreground tab of a window, so this is the cure for a hung background tab. The tab
    that was in front is remembered so restore_previous_tab() can put it back afterwards."""
    window, tab = CANVAS_TAB["window"], CANVAS_TAB["tab"]
    try:
        p = _osascript(f'tell application "Arc" to return id of active tab of window id "{window}"', 10)
        previous = p.stdout.strip() if p.returncode == 0 else ""
    except subprocess.TimeoutExpired:
        previous = ""
    if previous and previous != tab:
        CANVAS_TAB.setdefault("restore", previous)
    p = _osascript(f'tell application "Arc" to tell tab id "{tab}" of window id "{window}" to select', 15)
    if p.returncode:
        raise RuntimeError("Could not bring the Canvas tab to the front in Arc: " + p.stderr.strip())
    CANVAS_TAB["selected"] = True
    print("  [ARC] Canvas tab was in the background and not answering; brought it to the front.")
    time.sleep(0.5)


def restore_previous_tab():
    """Put back the Arc tab that was in front before select_canvas_tab() ran."""
    previous = CANVAS_TAB.pop("restore", None)
    if previous and CANVAS_TAB.get("window"):
        try:
            _osascript(f'tell application "Arc" to tell tab id "{previous}" of window id '
                       f'"{CANVAS_TAB["window"]}" to select', 10)
        except Exception:
            pass


def arc_eval(js_code):
    """Run a short JavaScript expression in the remembered Canvas tab."""
    if not CANVAS_TAB and "NOT_FOUND" in find_canvas_tab():
        raise RuntimeError("The Canvas tab in Arc was closed; scan is incomplete.")
    escaped_js = js_code.replace('\\', '\\\\').replace('"', '\\"').replace('\n', ' ')
    refound = False
    for attempt in range(3):
        applescript = (f'tell application "Arc" to return (execute (tab id "{CANVAS_TAB["tab"]}" '
                       f'of window id "{CANVAS_TAB["window"]}") javascript "{escaped_js}")')
        try:
            p = _osascript(applescript, 15 if not CANVAS_TAB.get("selected") else 30)
        except subprocess.TimeoutExpired:
            # Known Arc quirk: JS execution hangs on a background tab. Foreground it once and retry.
            if CANVAS_TAB.get("selected"):
                raise RuntimeError("Arc stopped answering JavaScript even with the Canvas tab in front; scan is incomplete.") from None
            select_canvas_tab()
            continue
        if p.returncode == 0:
            break
        # The tab may have moved windows or been closed; look for it once more.
        if refound or "NOT_FOUND" in find_canvas_tab():
            raise RuntimeError(f"AppleScript error: {p.stderr.strip()}")
        refound = True
    else:
        raise RuntimeError("Arc did not answer; scan is incomplete.")
    res = p.stdout.strip()
    if res.startswith('"') and res.endswith('"'):
        try:
            res = json.loads(res)
        except Exception:
            pass
    return res


def browser_run(async_body, timeout=JOB_TIMEOUT):
    """Run an async function body in the Canvas tab and return the string it resolves to.

    Arc is only busy for the instant each start, poll, or chunk read takes. The body
    must resolve to JSON or ASCII: non-ASCII is sent as \\uXXXX escapes so chunk
    boundaries never split a character."""
    key = "j" + os.urandom(6).hex()
    slot = f"window.__canvasSync[{json.dumps(key)}]"
    started = arc_eval(f"""(() => {{
        window.__canvasSync = window.__canvasSync || {{}};
        const s = {slot} = {{done: false}};
        (async () => {{ {async_body} }})().then(
            v => {{ s.value = String(v).replace(/[\\u0080-\\uffff]/g,
                c => '\\\\u' + c.charCodeAt(0).toString(16).padStart(4, '0')); s.done = true; }},
            e => {{ s.error = String(e); s.done = true; }});
        return 'started';
    }})()""")
    if started != "started":
        raise RuntimeError("Could not start a request in the Canvas tab; scan is incomplete.")
    deadline = time.monotonic() + timeout
    wait = 0.05
    try:
        while True:
            state = arc_eval(f"""(() => {{ const s = {slot};
                if (!s) return 'MISSING'; if (!s.done) return 'PENDING';
                if (s.error !== undefined) return 'ERROR:' + s.error;
                return 'LEN:' + s.value.length; }})()""")
            if state.startswith("LEN:"):
                length = int(state[4:])
                break
            if state == "MISSING":
                raise RuntimeError("The Canvas tab reloaded during the scan; scan is incomplete.")
            if state.startswith("ERROR:"):
                raise RuntimeError("Canvas request failed in Arc: " + state[6:])
            if time.monotonic() > deadline:
                raise RuntimeError("A Canvas request in Arc timed out; scan is incomplete.")
            time.sleep(wait)
            wait = min(wait * 2, POLL_SECONDS)
        chunks = []
        for start in range(0, length, CHUNK_CHARS):
            chunks.append(arc_eval(f"{slot}.value.slice({start}, {start + CHUNK_CHARS})"))
        value = "".join(chunks)
        if len(value) != length:
            raise RuntimeError("Arc returned a truncated response; scan is incomplete.")
        return value
    finally:
        try:
            arc_eval(f"(delete {slot}, 'ok')")
        except Exception:
            pass

def canvas_api_response(endpoint):
    """Read JSON and pagination headers with the existing browser session."""
    url = urljoin(CANVAS_ORIGIN, endpoint)
    parsed = urlsplit(url)
    if (parsed.scheme != "https" or parsed.netloc != urlsplit(CANVAS_ORIGIN).netloc
            or not parsed.path.startswith("/api/v1/")):
        raise RuntimeError("Refusing a Canvas API link outside the configured Canvas origin.")
    if url in API_CACHE:
        return API_CACHE[url]
    js = f"""const r = await fetch({json.dumps(url)}, {{credentials: 'same-origin'}});
        return JSON.stringify({{status: r.status, body: await r.text(),
                               link: r.headers.get('Link') || ''}});"""
    for attempt in range(4):
        raw = browser_run(js)
        try:
            response = json.loads(raw)
            if isinstance(response, str):
                response = json.loads(response)
            status = response["status"]
        except (ValueError, TypeError, KeyError):
            raise RuntimeError("Canvas did not return a valid API response; check the signed-in Arc tab.") from None
        if status in (429, 500, 502, 503, 504) and attempt < 3:
            time.sleep(2 ** attempt)
            continue
        if status in (403, 404):
            warning = f"HTTP {status}: {parsed.path}"
            if warning not in SCAN_WARNINGS:
                print("  [UNAVAILABLE] " + warning)
                SCAN_WARNINGS.add(warning)
            return None, ""
        if status != 200:
            raise RuntimeError(f"Canvas API HTTP {status}: {parsed.path}; scan is incomplete.")
        try:
            body = json.loads(response["body"])
        except (ValueError, TypeError):
            raise RuntimeError("Canvas returned a login page or invalid JSON; scan is incomplete.") from None
        API_CACHE[url] = (body, response.get("link", ""))
        return API_CACHE[url]


def canvas_api_get(endpoint):
    return canvas_api_response(endpoint)[0]


def canvas_api_list(endpoint):
    """Follow Canvas's opaque next links, including lists shorter than per_page."""
    rows, seen = [], set()
    while endpoint:
        url = urljoin(CANVAS_ORIGIN, endpoint)
        if url in seen:
            raise RuntimeError("Canvas returned a repeated pagination link; scan is incomplete.")
        seen.add(url)
        data, link = canvas_api_response(url)
        if data is None:
            break
        if not isinstance(data, list):
            raise RuntimeError("Canvas returned an invalid list; scan is incomplete.")
        rows.extend(data)
        match = re.search(r'<([^>]+)>\s*;\s*rel="next"', link)
        endpoint = match.group(1) if match else None
    return rows

def download_file_to(url, dest_path, expected_size=None, existing_hashes=None):
    """Download a file through the Canvas tab's session; the page base64-encodes it natively."""
    print(f"  Downloading: {os.path.basename(dest_path)}...")
    dl_js = f"""const r = await fetch({json.dumps(url)}, {{credentials: 'include'}});
        if (r.status !== 200) return 'ERROR:' + r.status;
        const blob = await r.blob();
        const data = await new Promise((resolve, reject) => {{
            const reader = new FileReader();
            reader.onload = () => resolve(reader.result);
            reader.onerror = () => reject(reader.error);
            reader.readAsDataURL(blob);
        }});
        return data.slice(data.indexOf(',') + 1);"""
    raw = browser_run(dl_js)
    if not isinstance(raw, str) or raw.startswith('ERROR:'):
        raise RuntimeError("Canvas file download failed: " + (raw if isinstance(raw, str) and raw.startswith("ERROR:") else "invalid response"))

    data = base64.b64decode(raw, validate=True)
    if expected_size is not None and len(data) != expected_size:
        raise RuntimeError(f"Incomplete download: expected {expected_size:,} bytes, received {len(data):,}.")
    if not dest_path.lower().endswith(('.html', '.htm')) and data.lstrip().lower().startswith((b'<!doctype html', b'<html')):
        raise RuntimeError("Canvas returned an HTML page instead of the requested document.")
    digest = hashlib.sha256(data).hexdigest()
    if existing_hashes and digest in existing_hashes:
        print("    -> Identical content already present: " + existing_hashes[digest])
        return None
    os.makedirs(os.path.dirname(dest_path), exist_ok=True)
    fd, temporary = tempfile.mkstemp(prefix=".canvas-", dir=os.path.dirname(dest_path))
    try:
        with os.fdopen(fd, "wb") as f:
            f.write(data)
            f.flush()
            os.fsync(f.fileno())
        os.replace(temporary, dest_path)
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)
    print(f"    -> Saved {len(data):,} bytes to {os.path.relpath(dest_path, REPO_ROOT)}")
    return len(data)

# ----------------------------------------------------------------------
# Local Inventory & Helpers
# ----------------------------------------------------------------------

def extract_file_ids_from_html(html_text):
    if not html_text:
        return set()
    matches = set(re.findall(r'/files/(\d+)', html_text))
    matches.update(re.findall(r'data-api-endpoint="[^"]*?/files/(\d+)"', html_text))
    matches.update(re.findall(r'/preview/(\d+)', html_text))
    matches.update(re.findall(r'attachment_id=(\d+)', html_text))
    matches.update(re.findall(r'file_id=(\d+)', html_text))
    matches.update(re.findall(r'files%2F(\d+)', html_text, re.IGNORECASE))
    matches.update(re.findall(r'file_id%3D(\d+)', html_text, re.IGNORECASE))
    matches.update(re.findall(r'attachment_id%3D(\d+)', html_text, re.IGNORECASE))
    return matches

def normalize_name(name):
    """Normalize a filename or title for comparison by stripping extensions and punctuation."""
    if not name:
        return ""
    stem = os.path.splitext(name)[0].lower()
    cleaned = re.sub(r'[^a-z0-9]+', ' ', stem)
    return " ".join(cleaned.split())

def get_local_inventory():
    inventory = {}
    for root, dirs, files in os.walk(REPO_ROOT):
        if any(skip in root for skip in ['/.git', '/.vscode', '/.playwright-mcp']):
            continue
        for f in files:
            if f.startswith('.') or f.endswith(('.pyc', '.aux', '.log', '.out', '.toc', '.synctex.gz')):
                continue
            full_path = os.path.join(root, f)
            rel_path = os.path.relpath(full_path, REPO_ROOT)
            try:
                size = os.path.getsize(full_path)
                with open(full_path, 'rb') as fp:
                    h = hashlib.sha256(fp.read()).hexdigest()
                inventory[rel_path] = {
                    "filename": f,
                    "rel_path": rel_path,
                    "full_path": full_path,
                    "size": size,
                    "sha256": h
                }
            except Exception:
                pass
    return inventory

def is_ps(text):
    """True for a standalone 'ps' / 'ps4' / 'ps_sol' token, not the letters inside other words."""
    return bool(re.search(r'(?<![a-z])ps(?![a-z])', text))


def pick_dir(course_folder, *names):
    """First of `names` that already exists in the course folder (case-insensitively), else the first name."""
    base = os.path.join(REPO_ROOT, course_folder)
    existing = {d.lower(): d for d in os.listdir(base)} if os.path.isdir(base) else {}
    for name in names:
        if name.lower() in existing:
            return os.path.join(base, existing[name.lower()])
    return os.path.join(base, names[0])


def week_dir(course_folder, area, number):
    """Existing WeekN or WeekN_Title folder under `area`, else a new WeekN folder."""
    base = os.path.join(REPO_ROOT, course_folder, area)
    if os.path.isdir(base):
        for d in sorted(os.listdir(base)):
            if re.match(rf'week[ _-]*0*{number}(?!\d)', d, re.IGNORECASE) and os.path.isdir(os.path.join(base, d)):
                return os.path.join(base, d)
    return os.path.join(base, f"Week{number}")


def generic_dest(course_folder, filename, combined):
    """Keyword routing for course folders that have no dedicated rules (new terms, summer courses)."""
    fn_lower = filename.lower()
    if "syllabus" in combined:
        return os.path.join(pick_dir(course_folder, "Course_Info", "Syllabus"), filename)
    m_wk = re.search(r'\bweek[ _-]*(\d+)(?=\D|$)', combined)
    if m_wk and fn_lower.endswith('.ipynb'):
        return os.path.join(week_dir(course_folder, "In_Class_Notebooks", int(m_wk.group(1))), filename)
    if re.search(r'problem[ _-]*set|\bps[ _-]*\d|(?<![a-z])ps(?![a-z])', combined):
        return os.path.join(pick_dir(course_folder, "Problem Sets", "ProblemSets", "Problem_Sets"), filename)
    if re.search(r'homework|(?<![a-z])hw(?![a-z])', combined):
        return os.path.join(pick_dir(course_folder, "Homeworks", "Homework", "Homeworks"), filename)
    if "exam" in combined or "midterm" in combined or "prelim" in combined:
        return os.path.join(pick_dir(course_folder, "Exams", "Exam"), filename)
    if fn_lower.endswith('.ipynb'):
        return os.path.join(pick_dir(course_folder, "In_Class_Notebooks", "Notebooks"), filename)
    if fn_lower.endswith(('.py', '.r', '.do', '.jl')):
        return os.path.join(pick_dir(course_folder, "Scripts", "Code"), filename)
    if fn_lower.endswith(('.csv', '.dta', '.rds', '.xlsx', '.json')):
        return os.path.join(pick_dir(course_folder, "Data"), filename)
    if "lecture" in combined or "slides" in combined or "notes" in combined or fn_lower.endswith('.pptx'):
        return os.path.join(pick_dir(course_folder, "Lecture_Notes", "Lecture Notes", "Lectures"), filename)
    return os.path.join(pick_dir(course_folder, "Resources"), filename)

def target_dest_for_file(course_folder, filename, source, title=None):
    """Determines appropriate directory in course folder based on filename, source, and display title."""
    if not filename or filename in (".", "..") or any(c in filename for c in ("/", "\\", "\x00")):
        raise RuntimeError("Canvas returned an invalid filename.")
    fn_lower = filename.lower()
    src_lower = source.lower()
    t_lower = (title or "").lower()
    combined = f"{fn_lower} {t_lower} {src_lower}"

    if course_folder == "SS1-ECON5015-ComputingMLEcon":
        if "syllabus" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Course_Info", filename)
        if "quiz" in combined:
            if "practice" in combined:
                return os.path.join(REPO_ROOT, course_folder, "Quizzes", "Practice", filename)
            return os.path.join(REPO_ROOT, course_folder, "Quizzes", filename)
        if "midterm" in combined or "exam" in combined:
            if "practice" in combined or "additional" in combined:
                return os.path.join(REPO_ROOT, course_folder, "Homeworks", "Exams", "Midterm", "Practice", filename)
            return os.path.join(REPO_ROOT, course_folder, "Homeworks", "Exams", "Midterm", filename)
        if "algorithmic" in combined or "efficiency" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Homeworks", "Homework5", "Algorithmic_Efficiency", filename)
        if "model_selection" in combined and ("assignment" in combined or "hw" in combined):
            return os.path.join(REPO_ROOT, course_folder, "Homeworks", "Model_Selection", filename)
        if "chinook" in combined or "sql" in combined or "db_2025" in combined or "northwind" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Homeworks", "Homework10_DatabasesSQL", filename)
        if "world bank" in combined or "api" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Homeworks", "Homework9_WorldBankAPI", filename)
        if "datawrangling" in combined or "data_wrangling" in combined or "wrangling" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Homeworks", "Homework8_DataWrangling", filename)
        m_hw = re.search(r'(?:hw|homework)\s*(\d+)', combined)
        if m_hw:
            hw_num = m_hw.group(1)
            hw_folder = f"Homework{hw_num}"
            if os.path.isdir(os.path.join(REPO_ROOT, course_folder, "Homeworks", hw_folder)):
                return os.path.join(REPO_ROOT, course_folder, "Homeworks", hw_folder, filename)
        if fn_lower.endswith(('.ipynb', '.html')):
            return os.path.join(REPO_ROOT, course_folder, "In_Class_Notebooks", filename)
        if fn_lower.endswith('.py'):
            return os.path.join(REPO_ROOT, course_folder, "Scripts", filename)
        if fn_lower.endswith(('.pptx', '.pdf')) or "statistical learning" in combined or "model_selection" in combined or "database" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Lecture_Notes", filename)
        if fn_lower.endswith('.csv'):
            return os.path.join(REPO_ROOT, course_folder, "In_Class_Notebooks", filename)
        if "hw" in combined or "assignment" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Homeworks", filename)
        return os.path.join(REPO_ROOT, course_folder, "Resources", filename)

    elif course_folder == "SS1-ECON5560-AppliedEconProj1":
        if "presentation" in src_lower or "presentation" in combined or "slidedoc" in combined or "zettlemeyer" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Deliverables", "Presentation", "Resources", filename)
        if "replication" in combined or "charter" in combined or "milestone" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Replication-Project", "Resources", filename)
        return os.path.join(REPO_ROOT, course_folder, "Resources", filename)

    elif course_folder == "SS1-ECON5021-AdvEconometrics1":
        if "proposal" in combined or "replication" in combined or "replication" in src_lower:
            return os.path.join(REPO_ROOT, course_folder, "Replication_Project", filename)
        if "exam 1" in combined or "exam1" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Exam1", filename)
        if "exam 2" in combined or "exam2" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Exam2", filename)
        if fn_lower.endswith('.pdf') and ("lecture" in combined or "note" in combined):
            return os.path.join(REPO_ROOT, course_folder, "Lecture_Notes", filename)
        if "practice" in combined or "in_class" in combined:
            return os.path.join(REPO_ROOT, course_folder, "In_Class_Practice", filename)
        if "syllabus" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Course_Info", filename)
        return os.path.join(REPO_ROOT, course_folder, "Exercises", filename)

    elif course_folder == "SS1-ECON5030-MicroeconomicAnalysis":
        if "syllabus" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Course_Info", filename)
        if "midterm" in combined or "exam" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Midterm", filename)
        if "problem set" in combined or is_ps(combined) or "ak" in combined:
            m = re.search(r'set\s*(\d+)', combined)
            ps_num = m.group(1) if m else "1"
            return os.path.join(REPO_ROOT, course_folder, "ProblemSets", f"ProblemSet{ps_num}", filename)
        return os.path.join(REPO_ROOT, course_folder, "Lecture_Notes", filename)

    elif course_folder == "SS1-ECON5040-DynamicStochasticModeling":
        if "prelim" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Course_Info", "Exams", "Prelim", filename)
        if "midterm" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Course_Info", "Exams", "Midterm", filename)
        if re.search(r'\bweek[ _-]*11(?=\D|$)', combined):
            if (any(k in combined for k in ("problem_set", "starter", "answer_key", "solution")) or is_ps(combined)):
                return os.path.join(REPO_ROOT, course_folder, "ProblemSets", "ProblemSet10", filename)
            if fn_lower.endswith('.ipynb'):
                return os.path.join(REPO_ROOT, course_folder, "In_Class_Notebooks", "Week11_Asset_Pricing", filename)
            return os.path.join(REPO_ROOT, course_folder, "Lecture_Notes", "Week11_Lucas_Tree", filename)
        if re.search(r'\bweek[ _-]*12(?=\D|$)', combined) or "complete_markets" in combined or "arrow_securities" in combined:
            if (any(k in combined for k in ("problem_set", "starter", "answer_key", "solution")) or is_ps(combined)):
                return os.path.join(REPO_ROOT, course_folder, "ProblemSets", "ProblemSet11", filename)
            if fn_lower.endswith('.ipynb'):
                return os.path.join(REPO_ROOT, course_folder, "In_Class_Notebooks", filename)
            return os.path.join(REPO_ROOT, course_folder, "Lecture_Notes", "Week12_Complete_Markets", filename)
        if re.search(r'\bweek[ _-]*13(?=\D|$)', combined) or "incomplete_markets" in combined or "hall" in combined or "bewley" in combined:
            if (any(k in combined for k in ("problem_set", "starter", "answer_key", "solution")) or is_ps(combined)):
                return os.path.join(REPO_ROOT, course_folder, "ProblemSets", "ProblemSet12", filename)
            if fn_lower.endswith('.ipynb'):
                return os.path.join(REPO_ROOT, course_folder, "In_Class_Notebooks", "Week13_Incomplete_Markets", filename)
            return os.path.join(REPO_ROOT, course_folder, "Lecture_Notes", "Week13_Incomplete_Markets", filename)
        if re.search(r'\bweek[ _-]*1(?=\D|$)', combined) or "intertemporal" in combined or "slutsky" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Lecture_Notes", "Week1_Intertemporal_Choice", filename)
        if "final" in src_lower or "final" in combined:
            if "project" in combined or "sir" in combined or fn_lower.endswith('.ipynb'):
                return os.path.join(REPO_ROOT, course_folder, "Final_Project", filename)
            if fn_lower.endswith(('.pdf', '.doc', '.docx')):
                return os.path.join(REPO_ROOT, course_folder, "Readings", filename)
            return os.path.join(REPO_ROOT, course_folder, "Final_Project", filename)
        m_wk = re.search(r'\bweek[ _-]*(\d+)(?=\D|$)', combined)
        if m_wk:
            wk_num = int(m_wk.group(1))
            if (any(k in combined for k in ("problem_set", "starter", "answer_key", "solution")) or is_ps(combined)):
                ps_num = wk_num - 1 if wk_num >= 10 else wk_num
                return os.path.join(REPO_ROOT, course_folder, "ProblemSets", f"ProblemSet{ps_num}", filename)
            if fn_lower.endswith('.ipynb'):
                return os.path.join(week_dir(course_folder, "In_Class_Notebooks", wk_num), filename)
            if fn_lower.endswith(('.pdf', '.pptx')):
                return os.path.join(week_dir(course_folder, "Lecture_Notes", wk_num), filename)
        m_ps = re.search(r'(?:problem_set_|ps)(\d+)', combined)
        if m_ps:
            return os.path.join(REPO_ROOT, course_folder, "ProblemSets", f"ProblemSet{m_ps.group(1)}", filename)
        if fn_lower.endswith('.ipynb'):
            return os.path.join(REPO_ROOT, course_folder, "In_Class_Notebooks", filename)
        return os.path.join(REPO_ROOT, course_folder, "Readings", filename)

    elif course_folder == "SP26-ECON470-MicroeconAI":
        if "syllabus" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Course_Info", filename)
        if "lab" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Labs", filename)
        if "exam" in combined or "midterm" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Exams", filename)
        if "pres" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Presentations", filename)
        if "reading" in combined or "essay" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Readings", filename)
        if "lecture" in combined or fn_lower.endswith(('.pptx', '.pdf')):
            return os.path.join(REPO_ROOT, course_folder, "Lectures", filename)
        return os.path.join(REPO_ROOT, course_folder, "Readings", filename)

    elif course_folder == "SU26-GSE510-MathEcon":
        if "syllabus" in combined:
            return os.path.join(REPO_ROOT, course_folder, filename)
        if "homework" in combined or "hw" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Homeworks", filename)
        if "practice" in combined and "exam" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Practice Exams", filename)
        if "exam" in combined and ("solution" in combined or "sol" in combined):
            return os.path.join(REPO_ROOT, course_folder, "Exam Solutions", filename)
        if "claude" in combined:
            return os.path.join(REPO_ROOT, course_folder, "Claude Exams", filename)
        if "lecture" in combined or fn_lower.endswith(('.pdf', '.pptx')):
            return os.path.join(REPO_ROOT, course_folder, "Lecture Notes", filename)
        return os.path.join(REPO_ROOT, course_folder, "Homeworks", filename)

    elif course_folder == "EXT/Graduate_Student_Materials":
        return os.path.join(REPO_ROOT, course_folder, filename)

    return generic_dest(course_folder, filename, combined)

def _course_label(folder):
    m = re.search(r'-([A-Z]+)(\d{3,4})-', folder)
    return f"{m.group(1)} {m.group(2)}" if m else folder.split("/")[-1]


def discover_courses():
    """Canvas course ID -> local folder: the fixed COURSE_MAP plus current courses found in Canvas.

    New courses are matched to a top-level folder by department and number (ECON5560, GSE518),
    skipping folders already mapped to another course and folders whose term prefix belongs to a
    different Canvas term (so a Spring ECON 5560 does not land in the Fall SS1-ECON5560 folder)."""
    discovered = dict(COURSE_MAP)
    try:
        user_courses = canvas_api_list('/api/v1/courses?per_page=100&include[]=term')
    except RuntimeError as exc:
        print(f"  [WARN] Could not list Canvas courses for auto-discovery: {exc}")
        return discovered
    local_dirs = sorted(d for d in os.listdir(REPO_ROOT)
                        if os.path.isdir(os.path.join(REPO_ROOT, d)) and not d.startswith('.'))

    def term_of(course):
        m = re.search(r'-(\d{4})$', (course.get('course_code') or '').strip())
        return m.group(1) if m else None

    prefix_term = {}  # folder prefix (SS1, SU26) -> Canvas term code, learned from mapped courses
    for c in user_courses:
        folder = discovered.get(c.get('id'))
        if folder and term_of(c):
            prefix_term[folder.split('-')[0]] = term_of(c)
    mapped_folders = set(discovered.values())
    current_terms = set(prefix_term.values())

    for c in user_courses:
        cid = c.get('id')
        if not cid or cid in discovered or c.get('access_restricted_by_date'):
            continue
        name = (c.get('name') or '').strip()
        code = (c.get('course_code') or '').strip()
        term = term_of(c)
        candidates = []
        for ld in local_dirs:
            m = re.match(r'^[A-Za-z]+\d+-([A-Za-z]+)(\d{3,4})-', ld)
            if not m or ld in mapped_folders:
                continue
            pattern = rf'{m.group(1)}[- ]*S?{m.group(2)}(?!\d)'
            if not (re.search(pattern, code, re.IGNORECASE) or re.search(pattern, name, re.IGNORECASE)):
                continue
            if term and prefix_term.get(ld.split('-')[0], term) != term:
                continue
            candidates.append(ld)
        if len(candidates) == 1:
            discovered[cid] = candidates[0]
            mapped_folders.add(candidates[0])
            print(f"  [DISCOVERED] Auto-mapped Canvas course {cid} ({code or name}) -> {candidates[0]}")
        elif len(candidates) > 1:
            print(f"  [AMBIGUOUS] Canvas course {cid} ({code or name}) fits {', '.join(candidates)}; add it to COURSE_MAP.")
        elif term and term in current_terms:
            print(f"  [UNMAPPED] Current-term Canvas course {cid} ({code or name}) has no local folder; add one and map it.")
    return discovered

# ----------------------------------------------------------------------
# Synced-file manifest (Canvas file ID -> destinations already delivered)
# ----------------------------------------------------------------------

MANIFEST_RELPATH = "Scripts/canvas_sync_manifest.json"
DOC_UPDATE_SKIP = ('.ipynb', '.py')  # executed or edited locally, so size differences are expected


def manifest_path():
    return os.path.join(REPO_ROOT, MANIFEST_RELPATH)


def load_manifest():
    try:
        with open(manifest_path(), encoding="utf-8") as handle:
            data = json.load(handle)
        if isinstance(data, dict) and isinstance(data.get("courses"), dict):
            return data
    except FileNotFoundError:
        pass
    except ValueError:
        raise RuntimeError(f"{MANIFEST_RELPATH} is not valid JSON; fix or delete it before syncing.") from None
    return {"version": 1, "courses": {}}


def save_manifest(manifest):
    os.makedirs(os.path.dirname(manifest_path()), exist_ok=True)
    fd, temporary = tempfile.mkstemp(prefix=".manifest-", dir=os.path.dirname(manifest_path()))
    try:
        with os.fdopen(fd, "w", encoding="utf-8") as handle:
            json.dump(manifest, handle, indent=1, sort_keys=True)
            handle.write("\n")
        os.replace(temporary, manifest_path())
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)


def record_placement(mcourse, fid, filename, size, rel_path):
    entry = mcourse["files"].setdefault(str(fid), {"name": filename, "size": size, "placements": []})
    entry["name"], entry["size"] = filename, size
    rel_path = rel_path.replace(os.sep, "/")
    if rel_path not in entry["placements"]:
        entry["placements"] = sorted(entry["placements"] + [rel_path])

# ----------------------------------------------------------------------
# Course scanning
# ----------------------------------------------------------------------

def add_ref(course_files, fid, source, title=None, meta=None):
    """Remember that Canvas file `fid` is referenced from `source` (a module, page, announcement...)."""
    fid = str(fid) if fid is not None else ""
    if not fid.isdigit():
        return
    entry = course_files.setdefault(fid, {"source": source, "title": title, "meta": meta, "refs": []})
    if meta and not entry.get("meta"):
        entry["meta"] = meta
    entry["refs"].append({"source": source, "title": title})


def add_html_refs(course_files, html, source):
    for fid in extract_file_ids_from_html(html or ""):
        add_ref(course_files, fid, source)


def add_attachment_refs(course_files, rows, source):
    for att in rows or []:
        if isinstance(att, dict):
            add_ref(course_files, att.get('id'), source, att.get('display_name'), att)


def is_canvas_link(url):
    url = url or ""
    return url.startswith("/") or urlsplit(url).netloc == urlsplit(CANVAS_ORIGIN).netloc


def scan_course_refs(cid):
    """Collect every Canvas file ID a course references, with where it was referenced from."""
    course_files = {}

    # Direct files endpoint (often 403/404 for students)
    for f in canvas_api_list(f'/api/v1/courses/{cid}/files?per_page=100'):
        add_ref(course_files, f.get('id'), "files_api", f.get('display_name'), f)

    # Modules and module items (File items are the authoritative "posted here" signal)
    modules = canvas_api_list(f'/api/v1/courses/{cid}/modules?include[]=items&per_page=100')
    if isinstance(modules, list):
        for m in modules:
            m_name = m.get('name', '')
            items = m.get('items')
            if not isinstance(items, list) or len(items) < m.get('items_count', 0):
                items = canvas_api_list(f'/api/v1/courses/{cid}/modules/{m["id"]}/items?per_page=100')
            for item in items:
                itype = item.get('type')
                fid = item.get('content_id')
                title = item.get('title')
                if itype == 'File':
                    if not fid and item.get('url'):
                        m_fid = re.search(r'/files/(\d+)', item.get('url') or '')
                        if m_fid:
                            fid = m_fid.group(1)
                    add_ref(course_files, fid, f"module:{m_name}", title)
                elif itype == 'ExternalUrl' and is_canvas_link(item.get('external_url')):
                    add_html_refs(course_files, item.get('external_url'), f"module_link:{m_name}/{title}")
                elif itype == 'Page' and item.get('page_url'):
                    p = canvas_api_get(f'/api/v1/courses/{cid}/pages/{item.get("page_url")}')
                    if isinstance(p, dict):
                        add_html_refs(course_files, p.get('body'), f"module_page:{m_name}/{title}")
                elif itype == 'Assignment' and item.get('url'):
                    a_data = canvas_api_get(item.get('url'))
                    if isinstance(a_data, dict):
                        add_html_refs(course_files, a_data.get('description'), f"module_assignment:{m_name}/{title}")
                elif itype == 'Quiz' and item.get('url'):
                    q_data = canvas_api_get(item.get('url'))
                    if isinstance(q_data, dict):
                        add_html_refs(course_files, q_data.get('description'), f"module_quiz:{m_name}/{title}")
                elif itype == 'Discussion' and item.get('url'):
                    d_data = canvas_api_get(item.get('url'))
                    if isinstance(d_data, dict):
                        add_html_refs(course_files, d_data.get('message'), f"module_discussion:{m_name}/{title}")
                        add_attachment_refs(course_files, d_data.get('attachments'), f"module_discussion_att:{m_name}/{title}")

    # All course pages, including ones not placed in modules, plus the front page
    all_pages = canvas_api_list(f'/api/v1/courses/{cid}/pages?per_page=100')
    if isinstance(all_pages, list):
        for p_meta in all_pages:
            p_url, p_title = p_meta.get('url'), p_meta.get('title')
            if p_url:
                p = canvas_api_get(f'/api/v1/courses/{cid}/pages/{p_url}')
                if isinstance(p, dict):
                    add_html_refs(course_files, p.get('body'), f"page:{p_title}")
    front = canvas_api_get(f'/api/v1/courses/{cid}/front_page')
    if isinstance(front, dict):
        add_html_refs(course_files, front.get('body'), f"page:{front.get('title') or 'Front page'}")

    # Assignments (description and attachments)
    assignments = canvas_api_list(f'/api/v1/courses/{cid}/assignments?per_page=100')
    if isinstance(assignments, list):
        for a in assignments:
            a_name = a.get('name', '')
            add_html_refs(course_files, a.get('description'), f"assignment:{a_name}")
            add_attachment_refs(course_files, a.get('attachments'), f"assignment_att:{a_name}")

    # Announcements and discussions (message body and attachments)
    for label, query in (("announcement", "only_announcements=true&per_page=50"), ("discussion", "per_page=50")):
        topics = canvas_api_list(f'/api/v1/courses/{cid}/discussion_topics?{query}')
        if isinstance(topics, list):
            for t in topics:
                t_title = t.get('title', '')
                add_html_refs(course_files, t.get('message'), f"{label}:{t_title}")
                add_attachment_refs(course_files, t.get('attachments'), f"{label}_att:{t_title}")

    # Syllabus
    c_info = canvas_api_get(f'/api/v1/courses/{cid}?include[]=syllabus_body')
    if isinstance(c_info, dict) and c_info.get('syllabus_body'):
        add_html_refs(course_files, c_info.get('syllabus_body'), "syllabus")

    # Quizzes (description)
    quizzes = canvas_api_list(f'/api/v1/courses/{cid}/quizzes?per_page=100')
    if isinstance(quizzes, list):
        for q in quizzes:
            add_html_refs(course_files, q.get('description'), f"quiz:{q.get('title', '')}")
    return course_files


def resolve_file_metadata(course_files):
    """Fetch /api/v1/files/<id> for every referenced file that has no metadata yet."""
    unresolved_fids = [fid for fid, finfo in course_files.items() if not finfo.get("meta")]
    chunk_size = 30
    for i in range(0, len(unresolved_fids), chunk_size):
        chunk = unresolved_fids[i:i + chunk_size]
        batch_js = f"""const fids = {json.dumps(chunk)};
            const out = {{}};
            let next = 0;
            const worker = async () => {{
                while (next < fids.length) {{
                    const id = fids[next++];
                    const r = await fetch('/api/v1/files/' + id, {{credentials: 'same-origin'}});
                    if (r.status === 200) {{
                        try {{ out[id] = JSON.parse(await r.text()); }} catch(e) {{}}
                    }} else {{
                        out[id] = {{_http_status: r.status}};
                    }}
                }}
            }};
            await Promise.all(Array.from({{length: 4}}, worker));
            return JSON.stringify(out);"""
        raw_res = browser_run(batch_js)
        try:
            batch_data = json.loads(raw_res) if isinstance(raw_res, str) else raw_res
            if isinstance(batch_data, str):
                batch_data = json.loads(batch_data)
            if not isinstance(batch_data, dict):
                continue
            for id_str, m in batch_data.items():
                if id_str not in course_files:
                    continue
                if "_http_status" in m:
                    status = m["_http_status"]
                    if status not in (403, 404):
                        raise RuntimeError(f"Canvas file metadata HTTP {status}; scan is incomplete.")
                    warning = f"HTTP {status}: /api/v1/files/{id_str}"
                    SCAN_WARNINGS.add(warning)
                    print("  [UNAVAILABLE] " + warning)
                    continue
                course_files[id_str]["meta"] = m
        except (ValueError, TypeError):
            raise RuntimeError("Canvas file metadata response was invalid; scan is incomplete.") from None

# ----------------------------------------------------------------------
# Planning: what is new, what is already delivered
# ----------------------------------------------------------------------

def build_legacy_index(local_files):
    by_name, by_norm = {}, {}
    for item in local_files:
        by_name[item["filename"].lower()] = item
        norm = normalize_name(item["filename"])
        if norm:
            by_norm[(norm, os.path.splitext(item["filename"])[1].lower())] = item
    return by_name, by_norm


def legacy_match(index, filename, title):
    """Old whole-course matching: same name, module-item title, or normalized name anywhere in the course."""
    by_name, by_norm = index
    ext = os.path.splitext(filename)[1].lower()
    found = by_name.get(filename.lower())
    if not found and title:
        found = by_name.get(f"{title.strip()}{ext}".lower())
    if not found:
        found = by_norm.get((normalize_name(filename), ext))
    if not found and title:
        found = by_norm.get((normalize_name(title), ext))
    return found


def _variant_if_protected(dest, fid, protected, planned):
    if dest in protected or dest in planned:
        stem, ext = os.path.splitext(dest)
        dest = f"{stem} (Canvas {fid}){ext}"
    if dest in protected or dest in planned:
        raise RuntimeError("A Canvas destination conflicts with existing local work.")
    return dest


def _update_target(path, fid, protected, planned):
    """Where an updated Canvas version of `path` may be written, or None if that would clobber local work.
    Files with uncommitted local changes are preserved and the Canvas copy gets a '(Canvas <id>)' name."""
    if path in protected:
        stem, ext = os.path.splitext(path)
        path = f"{stem} (Canvas {fid}){ext}"
    if path in protected or path in planned:
        print(f"  [PRESERVED] Local changes: {os.path.relpath(path, REPO_ROOT)}")
        return None
    return path


def plan_file(fid, finfo, folder, mcourse, seeded, legacy_index, protected, planned):
    """Decide what to do with one Canvas file. Returns a list of action dicts:
    kind 'new' / 'update' (download), 'adopt' (already on disk; just record), 'warn'.

    A file referenced by a module File item is placed at each distinct module destination
    unless that (file ID, destination) was delivered before or a file is already there. A
    file referenced only from pages, announcements, syllabus etc. has no authoritative
    location, so it is placed once and never when the course already has it."""
    meta = finfo.get("meta")
    filename = (meta.get("display_name") or meta.get("filename")) if meta else finfo.get("title")
    if not filename:
        return []
    size = meta.get("size") if meta else None
    url = meta.get("url") if meta else None
    refs = finfo.get("refs") or [{"source": finfo["source"], "title": finfo.get("title")}]
    first_title = refs[0].get("title")

    # Small announcement icons are not course material
    if filename.lower() in ('image.png', 'images.jpeg') and size and size < 500000 \
            and all("announcement" in r["source"].lower() for r in refs):
        return []

    direct = [r for r in refs if r["source"].startswith("module:")]
    # Page banners and decorations (embedded SVGs) are not course material
    if filename.lower().endswith('.svg') and not direct:
        return []
    dests = []
    for r in (direct or refs[:1]):
        d = target_dest_for_file(folder, filename, r["source"], title=r.get("title") or (first_title if r is refs[0] else None))
        if d not in dests:
            dests.append(d)

    entry = mcourse["files"].get(fid)
    placed = set(entry["placements"]) if entry else set()
    rel = lambda path: os.path.relpath(path, REPO_ROOT).replace(os.sep, "/")
    is_doc = not filename.lower().endswith(DOC_UPDATE_SKIP)
    actions, pending = [], []

    def maybe_update(path, is_known):
        """Replace a document in place when Canvas has a different version of it."""
        if not (is_doc and url and size and os.path.getsize(path) != size):
            return
        if is_known and entry.get("size") in (None, size):
            return  # Canvas file unchanged since we delivered it; the local difference is the user's edit
        target = _update_target(path, fid, protected, planned)
        if target:
            planned.add(target)
            actions.append({"kind": "update", "dest": target, "url": url, "meta": meta, "is_update": target == path})

    for dest in dests:
        if rel(dest) in placed:
            if os.path.isfile(dest):
                maybe_update(dest, True)
            continue
        if os.path.isfile(dest):
            actions.append({"kind": "adopt", "dest": dest, "untracked": dest in protected, "new_place": True})
            maybe_update(dest, False)
            continue
        pending.append(dest)

    if not pending:
        return actions

    if not seeded or not direct:
        # First look at this course, or a file with no authoritative module location: honour copies
        # filed anywhere in the course, as before, so history is not re-downloaded or duplicated.
        if not direct and placed:
            return actions  # delivered before; its other references need no second copy
        match = legacy_match(legacy_index, filename, first_title)
        if match:
            if filename.lower().endswith(DOC_UPDATE_SKIP) or size is None or match["size"] == size:
                actions.append({"kind": "adopt", "dest": match["full_path"], "untracked": False,
                                "new_place": False, "also_record": pending})
            elif url:
                target = _update_target(match["full_path"], fid, protected, planned)
                if target:
                    planned.add(target)
                    actions.append({"kind": "update", "dest": target, "url": url, "meta": meta,
                                    "is_update": target == match["full_path"]})
            return actions

    if not url:
        actions.append({"kind": "warn", "dest": pending[0],
                        "message": f"{filename}: Canvas gave no download link (file locked or hidden)"})
        return actions
    for dest in pending:
        dest = _variant_if_protected(dest, fid, protected, planned)
        planned.add(dest)
        actions.append({"kind": "new", "dest": dest, "url": url, "meta": meta, "is_update": False})
    return actions

# ----------------------------------------------------------------------
# Core Routine
# ----------------------------------------------------------------------

def run_sync(dry_run=False, push=False, audit=False):
    """audit=True treats every course as already seeded (location-aware matching only) and never writes."""
    if audit:
        dry_run = True
    API_CACHE.clear()
    SCAN_WARNINGS.clear()
    print("=" * 60)
    if push:
        staged = subprocess.run(["git", "diff", "--cached", "--quiet"], cwd=REPO_ROOT)
        if staged.returncode:
            raise RuntimeError("Existing staged changes must be committed separately before using --push.")
    print("MSQE Canvas Routine: Starting course differential sync")
    print("=" * 60)
    try:
        return _run_sync(dry_run, push, audit)
    finally:
        restore_previous_tab()


def _run_sync(dry_run, push, audit):
    # 1. Verify Canvas tab in Arc
    tab_status = find_canvas_tab()
    if not tab_status or "NOT_FOUND" in tab_status:
        print("[ERROR] Canvas tab is not currently open or logged in within Arc.")
        print("Please ensure https://canvas.calpoly.edu is loaded in an Arc tab.")
        sys.exit(1)

    user = canvas_api_get('/api/v1/users/self')
    if not user or not user.get('id'):
        print("[ERROR] Canvas tab is not currently open or logged in within Arc.")
        print("Please ensure https://canvas.calpoly.edu is loaded in an Arc tab.")
        sys.exit(1)
    print(f"Authenticated as: {user.get('name')} (ID: {user.get('id')})")

    # 2. Index local repository
    local_inv = get_local_inventory()
    protected = set()
    for flags in (("-m", "-d"), ("--others", "--exclude-standard")):
        result = subprocess.run(["git", "ls-files", "-z", *flags], cwd=REPO_ROOT, capture_output=True, check=True)
        protected.update(os.path.join(REPO_ROOT, os.fsdecode(path)) for path in result.stdout.split(b"\0") if path)
    # Staged changes also belong to their existing writer.
    result = subprocess.run(["git", "diff", "--cached", "--name-only", "-z"], cwd=REPO_ROOT, capture_output=True, check=True)
    protected.update(os.path.join(REPO_ROOT, os.fsdecode(path)) for path in result.stdout.split(b"\0") if path)
    print(f"Indexed {len(local_inv)} local files in MSQE_Stuff.")

    courses_to_scan = discover_courses()
    local_by_folder = {}
    for rel_path, finfo in local_inv.items():
        matched_fld = None
        for fld in courses_to_scan.values():
            if rel_path.startswith(fld + os.sep) or rel_path == fld:
                matched_fld = fld
                break
        if not matched_fld:
            matched_fld = rel_path.split(os.sep)[0]
        local_by_folder.setdefault(matched_fld, []).append(finfo)

    # 3. Scan each course comprehensively
    manifest = load_manifest()
    differentials = []  # (url, dest_path, file_meta, folder, is_update, cid, fid)
    planned = set()
    seeded_now = []
    untracked_notes = []
    adopted_count = 0
    for cid, folder in courses_to_scan.items():
        print(f"\nScanning {folder} (ID: {cid})...")
        course_files = scan_course_refs(cid)
        resolve_file_metadata(course_files)
        mcourse = manifest["courses"].setdefault(str(cid), {"folder": folder, "seeded": False, "files": {}})
        mcourse["folder"] = folder
        seeded = bool(mcourse.get("seeded")) or audit
        legacy_index = build_legacy_index(local_by_folder.get(folder, []))
        for fid, finfo in course_files.items():
            for act in plan_file(fid, finfo, folder, mcourse, seeded, legacy_index, protected, planned):
                meta = finfo.get("meta") or {}
                fname = (meta.get("display_name") or meta.get("filename") or finfo.get("title") or "")
                if act["kind"] == "adopt":
                    adopted_count += 1
                    targets = [act["dest"]] + list(act.get("also_record", []))
                    for t in targets:
                        record_placement(mcourse, fid, fname, meta.get("size"), os.path.relpath(t, REPO_ROOT))
                    if act.get("untracked") and act.get("new_place"):
                        src = (finfo.get("refs") or [{"source": finfo["source"]}])[0]["source"]
                        untracked_notes.append(f"  [ON DISK, UNCOMMITTED] {os.path.relpath(act['dest'], REPO_ROOT)} "
                                               f"matches Canvas file {fid} from {src} (not committed by the sync; commit it yourself)")
                elif act["kind"] == "warn":
                    print("  [NOT DOWNLOADABLE] " + act["message"])
                else:
                    differentials.append((act["url"], act["dest"], act["meta"], folder, act["is_update"], cid, fid))
        mcourse["seeded"] = True
        seeded_now.append(str(cid))
        print(f"  Found {len(course_files)} referenced files.")
    for note in untracked_notes:
        print(note)

    # 4. Check Downloads folder for recent course materials
    downloads_proposal = os.path.join(DOWNLOADS_DIR, "Replication Project Part 1 Proposal, Due 1028.pdf")
    dest_proposal = os.path.join(REPO_ROOT, "SS1-ECON5021-AdvEconometrics1/Replication_Project/Replication Project Part 1 Proposal, Due 1028.pdf")
    if os.path.exists(downloads_proposal) and not os.path.exists(dest_proposal):
        differentials.append(("file://" + downloads_proposal, dest_proposal, {"display_name": os.path.basename(downloads_proposal)}, "SS1-ECON5021-AdvEconometrics1", False, None, None))

    print("\n" + "=" * 60)
    print(f"DIFFERENTIALS FOUND: {len(differentials)} course file(s)")
    if SCAN_WARNINGS:
        print(f"Canvas restricted {len(SCAN_WARNINGS)} API endpoint(s); accessible sources were scanned.")
    print("=" * 60)
    for url, dest, meta, fld, is_update, _cid, _fid in differentials:
        tag = "[UPDATE]" if is_update else "[NEW]"
        csize = meta.get("size") if meta else 0
        size_str = f" ({csize:,} bytes)" if csize else ""
        print(f"  {tag} [{fld}] {os.path.basename(dest)}{size_str} -> {os.path.relpath(dest, REPO_ROOT)}")

    if dry_run:
        print("\nDry-run mode: no files downloaded, manifest untouched, nothing committed.")
        return []

    # 5. Download differentials
    created_paths = []
    failures = []
    if differentials:
        print("\nDownloading course materials...")
    for url, dest, meta, fld, is_update, cid, fid in differentials:
        try:
            if url.startswith("file://"):
                src_path = url[7:]
                os.makedirs(os.path.dirname(dest), exist_ok=True)
                shutil.copy2(src_path, dest)
                print(f"  Organized: {os.path.basename(dest)} -> {os.path.relpath(dest, REPO_ROOT)}")
            else:
                if download_file_to(url, dest, expected_size=meta.get("size")) is None:
                    continue
            created_paths.append(os.path.relpath(dest, REPO_ROOT))
            if cid is not None:
                record_placement(manifest["courses"][str(cid)], fid, meta.get("display_name") or os.path.basename(dest),
                                 meta.get("size"), os.path.relpath(dest, REPO_ROOT))
        except Exception as e:
            print(f"  [ERROR] Failed to save {os.path.basename(dest)}: {e}")
            failures.append(os.path.basename(dest))

    save_manifest(manifest)

    report = {"created_paths": created_paths, "failed_files": failures,
              "restricted_endpoints": sorted(SCAN_WARNINGS), "dry_run": False}
    report_path = os.environ.get("CANVAS_SYNC_REPORT")
    if report_path:
        with open(report_path, "w", encoding="utf-8") as handle:
            json.dump(report, handle, indent=2)
    print(f"\nSaved {len(created_paths)} files; {len(failures)} downloads failed.")
    if failures:
        raise RuntimeError("Canvas sync is incomplete; failed downloads are listed above. No commit was made.")

    # 6. Commit & Push if requested
    manifest_changed = bool(subprocess.run(["git", "status", "--porcelain", "--", MANIFEST_RELPATH],
                                           cwd=REPO_ROOT, capture_output=True, text=True).stdout.strip())
    if push and (created_paths or manifest_changed):
        print("\n" + "=" * 60)
        print("Committing and pushing following AGENTS.md rules...")
        print("=" * 60)
        # Stage only this invocation's downloads and the manifest, never unrelated edits.
        paths_to_stage = list(created_paths) + ([MANIFEST_RELPATH] if manifest_changed else [])
        if any(os.path.getsize(os.path.join(REPO_ROOT, path)) > 50 * 1024 * 1024 for path in paths_to_stage):
            raise RuntimeError("A download exceeds the repository's 50 MB commit limit; files remain local.")
        subprocess.run(["git", "add", "--"] + paths_to_stage, cwd=REPO_ROOT, check=True)
        # Commit once per prompt
        subprocess.run(["git", "commit", "-m", commit_message(created_paths)], cwd=REPO_ROOT, check=True)
        # Rebase sync
        subprocess.run(["git", "pull", "--rebase", "--autostash", "origin", "main"], cwd=REPO_ROOT, check=True)
        # Verify only self commit is being pushed
        log_p = subprocess.run(["git", "log", "--format=%h %s", "origin/main..HEAD"], cwd=REPO_ROOT, capture_output=True, text=True, check=True)
        lines = [line.strip() for line in log_p.stdout.strip().splitlines() if line.strip()]
        if len(lines) != 1:
            print(f"[GUARD] Multiple or unexpected unpushed commits detected ({len(lines)}). Aborting push.")
            print(log_p.stdout)
            return created_paths
        subprocess.run(["git", "push", "origin", "main"], cwd=REPO_ROOT, check=True)
        rev_p = subprocess.run(["git", "rev-parse", "--short", "HEAD"], cwd=REPO_ROOT, capture_output=True, text=True, check=True)
        print(f"Committed {rev_p.stdout.strip()} and pushed.")
    return created_paths


def commit_message(created_paths):
    """Subject names the courses and file count; body lists the files."""
    if not created_paths:
        return "Canvas sync: update synced-file manifest"
    labels = []
    for path in created_paths:
        label = _course_label(path.split(os.sep)[0])
        if label not in labels:
            labels.append(label)
    noun = "file" if len(created_paths) == 1 else "files"
    subject = f"Canvas sync: add {len(created_paths)} {noun} for {', '.join(labels[:4])}" + (" and others" if len(labels) > 4 else "")
    body = "\n".join(f"- {path}" for path in created_paths[:30])
    if len(created_paths) > 30:
        body += f"\n- ...and {len(created_paths) - 30} more"
    return subject + "\n\n" + body


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description="Sync Canvas course differentials to MSQE_Stuff")
    parser.add_argument("--dry-run", action="store_true", help="Scan and list differences without downloading")
    parser.add_argument("--push", action="store_true", help="Automatically commit and push added materials according to AGENTS.md rules")
    parser.add_argument("--audit", action="store_true",
                        help="Dry-run with location-aware matching only (ignores old whole-course name matching) to find missed files")
    args = parser.parse_args()
    try:
        run_sync(dry_run=args.dry_run, push=args.push, audit=args.audit)
    except (RuntimeError, subprocess.SubprocessError) as exc:
        print(f"[ERROR] {exc}", file=sys.stderr)
        sys.exit(1)
