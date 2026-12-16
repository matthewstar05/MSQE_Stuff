#!/usr/bin/env python3
"""Generate consolidated Part A (Unit 3, Q1-15) + Part C (Unit 4, Q16-35) Data Analysis
practice files, solution keys, and LaTeX exam/key wrappers in Final_Prep/Data_Analysis/.

Reads directly from ../Exam3_Unit3/ and ../Exam4_Unit4/ so the consolidated 35-question
sets stay synchronized with the single-unit folders.
"""
from pathlib import Path
import re
import shutil

OUT = Path(__file__).resolve().parent
TEX = OUT / "tex"
E3 = OUT.parent / "Exam3_Unit3"
E4 = OUT.parent / "Exam4_Unit4"

TEX.mkdir(parents=True, exist_ok=True)

VARIANTS = [
    ("original", "original", "Original", "Original Sample (Unit 3 + Unit 4)"),
    ("A", "practiceA", "PracticeA", "Practice A (self-made)"),
    ("B", "practiceB", "PracticeB", "Practice B (self-made)"),
    ("C", "practiceC", "PracticeC", "Practice C (self-made)"),
]


def shift_partc_r_questions(text: str) -> str:
    """Shift Exam4 question numbers 1..20 -> 16..35 inside R practice files."""
    text = re.sub(
        r"^(# )(\d+)(\.)",
        lambda m: f"{m.group(1)}{int(m.group(2)) + 15}{m.group(3)}",
        text,
        flags=re.MULTILINE,
    )
    text = re.sub(
        r"question (\d+) to question (\d+)",
        lambda m: f"question {int(m.group(1)) + 15} to question {int(m.group(2)) + 15}",
        text,
    )
    return text


def shift_partc_r_solutions(text: str) -> str:
    """Shift Exam4 question numbers 1..20 -> 16..35 inside R solution keys."""
    text = re.sub(
        r"^(# ---- Q)(\d+)-(\d+):",
        lambda m: f"{m.group(1)}{int(m.group(2)) + 15}-{int(m.group(3)) + 15}:",
        text,
        flags=re.MULTILINE,
    )
    text = re.sub(
        r"^(# Q)(\d+)(\.)",
        lambda m: f"{m.group(1)}{int(m.group(2)) + 15}{m.group(3)}",
        text,
        flags=re.MULTILINE,
    )
    return text


def shift_partc_tex_body(text: str) -> str:
    """Shift \\multipart{a}{b} by +15 in Part C LaTeX body files."""
    return re.sub(
        r"\\multipart\{(\d+)\}\{(\d+)\}",
        lambda m: f"\\multipart{{{int(m.group(1)) + 15}}}{{{int(m.group(2)) + 15}}}",
        text,
    )


def polish_tex_body(text: str) -> str:
    """Escape any unescaped '%' in prose (outside lstlisting) and prevent orphan question headers."""
    out_lines = []
    in_lst = False
    in_opts = False
    for line in text.splitlines(keepends=True):
        if "\\begin{lstlisting}" in line:
            in_lst = True
        elif "\\end{lstlisting}" in line:
            in_lst = False
        elif "\\begin{opts}" in line:
            in_opts = True
        elif "\\end{opts}" in line:
            in_opts = False

        if not in_lst:
            # Escape unescaped '%' in LaTeX prose
            line = re.sub(r"(?<!\\)%", r"\\%", line)
            # Keep top-level question item attached to its prompt/options
            if not in_opts and line.startswith("\\item "):
                line = "\\needspace{7\\baselineskip}" + line
        out_lines.append(line)
    return "".join(out_lines)


def strip_exam3_practice_header(lines: list[str]) -> str:
    for i, line in enumerate(lines):
        if line.startswith("# 1. "):
            return "".join(lines[i:])
    raise ValueError("Could not find '# 1. ' in Exam3 practice file")


def strip_exam4_practice_header(lines: list[str]) -> str:
    for i, line in enumerate(lines):
        if line.startswith("# 1. "):
            return "".join(lines[i:])
    raise ValueError("Could not find '# 1. ' in Exam4 practice file")


def parse_mcq_key_line(lines: list[str], shift: int = 0) -> str:
    for line in lines:
        if line.startswith("# MCQ:"):
            tokens = line.split(":", 1)[1].strip().split()
            shifted = []
            for tok in tokens:
                m = re.match(r"^(\d+)([a-e])$", tok)
                if not m:
                    raise ValueError(f"Unexpected MCQ token: {tok}")
                shifted.append(f"{int(m.group(1)) + shift}{m.group(2)}")
            return " ".join(shifted)
    raise ValueError("Missing # MCQ: line")


def extract_solution_sections(e3_lines: list[str], e4_lines: list[str]):
    # Syntax block lines from e3 and e4
    def get_syntax(lines):
        syn = []
        in_syn = False
        for line in lines:
            if line.startswith("# Syntax to memorize"):
                in_syn = True
                continue
            if in_syn:
                if line.startswith("#"):
                    syn.append(line)
                else:
                    break
        return syn

    def get_body(lines):
        for i, line in enumerate(lines):
            if line.startswith("# ---- Q"):
                return "".join(lines[i:])
        raise ValueError("Missing # ---- Q section")

    # Also grab conclusion() helper from e3
    concl_lines = []
    in_concl = False
    for line in e3_lines:
        if line.startswith("conclusion = function"):
            in_concl = True
        if in_concl:
            concl_lines.append(line)
            if line.strip() == "}":
                break

    e3_syntax = get_syntax(e3_lines)
    e4_syntax = get_syntax(e4_lines)
    e3_body = get_body(e3_lines)
    e4_body = shift_partc_r_solutions(get_body(e4_lines))
    # Ensure explicit dplyr::lag in Part C ARCH setup so package order never trips anyone up
    e4_body = e4_body.replace(
        "  lr = lag(returns)[3:n]",
        "  lr = dplyr::lag(returns)[3:n]   # dplyr::lag (stats::lag does NOT shift numeric vectors!)",
    )
    return "".join(concl_lines), e3_syntax, e4_syntax, e3_body, e4_body


def write_examstyle():
    content = r"""% Shared style for the Consolidated Final Data Analysis practice exams (Part A Q1-15 + Part C Q16-35)
\documentclass[11pt]{article}
\usepackage[letterpaper,top=0.95in,bottom=0.9in,left=1.0in,right=1.0in,headsep=0.28in]{geometry}
\usepackage[T1]{fontenc}
\usepackage{helvet}
\renewcommand{\familydefault}{\sfdefault}
\usepackage{amsmath}
\usepackage{amssymb}
\usepackage[italic]{mathastext}
\usepackage{enumitem}
\usepackage{fancyhdr}
\usepackage[table]{xcolor}
\usepackage{listings}
\usepackage{array}
\usepackage{longtable}
\usepackage{needspace}

\newif\ifhighlight
\highlightfalse
\ifdefined\HIGHLIGHT \highlighttrue \fi

\definecolor{ansgreen}{RGB}{140,230,140}
\setlength{\fboxsep}{1.5pt}
% \ca{...}: the correct option; highlighted in green only in the highlighted version
\newcommand{\ca}[1]{\ifhighlight\colorbox{ansgreen}{#1}\else #1\fi}

\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\fancyhead[L]{\large\itshape ECON 5021 Final Data Analysis --- \practicelabel}
\fancyhead[R]{\large \thepage}

\setlength{\parindent}{0pt}
\setlength{\parskip}{3.5pt}
\widowpenalty=10000
\clubpenalty=10000
\newenvironment{opts}{\begin{samepage}\begin{enumerate}[label=\alph*.,leftmargin=2.2em,itemsep=1pt,topsep=3pt]}{\end{enumerate}\end{samepage}}
\newcommand{\multipart}[2]{\textbf{\textit{This is the start of a multipart question. The information below pertains to question #1 to question #2.}}\par}
\newcommand{\partheader}[2]{\par\vspace{2pt}\noindent{\large\bfseries #1}\hfill{\small\itshape #2}\par\vspace{3pt}\hrule\vspace{8pt}}
\newcommand{\code}[1]{\texttt{#1}}

\lstset{basicstyle=\ttfamily\footnotesize,columns=fullflexible,keepspaces=true,showstringspaces=false,
  commentstyle=\color{black!55},language=R,breaklines=true,frame=single,
  rulecolor=\color{black!30},xleftmargin=4pt,xrightmargin=4pt}
"""
    (TEX / "examstyle.tex").write_text(content, encoding="utf-8")


def main():
    write_examstyle()

    for var, tex_slug, pdf_slug, label in VARIANTS:
        # 1. Practice MCQ & FRQ R scripts
        for kind, kind_label in [("mcq", "multiple choice"), ("frq", "free response")]:
            e3_lines = (E3 / f"practice_exam3_{kind}_{var}.r").read_text(encoding="utf-8").splitlines(keepends=True)
            e4_lines = (E4 / f"practice_exam4_{kind}_{var}.r").read_text(encoding="utf-8").splitlines(keepends=True)

            part_a = strip_exam3_practice_header(e3_lines).rstrip() + "\n"
            part_c = shift_partc_r_questions(strip_exam4_practice_header(e4_lines)).rstrip() + "\n"

            header = (
                "# FRED setup so the fredr calls in this file run\n"
                "library(fredr)\n"
                "fredr_set_key(\"296957903c04db2287e557c017c3ad45\")\n\n"
                f"# ECON 5021 Final Data Analysis (Consolidated Part A + Part C): {label} ({kind_label})\n"
                "# 35 questions total: Part A (Q1-15, Unit 3 Time Series) + Part C (Q16-35, Unit 4 Maximum Likelihood).\n"
                "# Type each commented code block on the blank lines under it, then write code for each question.\n"
                f"# Note: In Part C (Q16-20), load library(dplyr) BEFORE calling lag(returns) — stats::lag does not shift numeric vectors.\n"
                f"# Key: practice_final_da_solutions_{var}.r\n\n"
                "# ============================================================================\n"
                "# PART A (Unit 3): Time Series & LRM Extensions  --  Questions 1-15\n"
                "# ============================================================================\n\n"
            )
            mid = (
                "\n\n# ============================================================================\n"
                "# PART C (Unit 4): Maximum Likelihood Estimation  --  Questions 16-35\n"
                "# ============================================================================\n\n"
            )
            (OUT / f"practice_final_da_{kind}_{var}.r").write_text(header + part_a + mid + part_c, encoding="utf-8")

        # 2. Combined R solutions script
        e3_sol_lines = (E3 / f"practice_solutions_{var}.r").read_text(encoding="utf-8").splitlines(keepends=True)
        e4_sol_lines = (E4 / f"practice_solutions_{var}.r").read_text(encoding="utf-8").splitlines(keepends=True)
        mcq_a = parse_mcq_key_line(e3_sol_lines, shift=0)
        mcq_c = parse_mcq_key_line(e4_sol_lines, shift=15)
        concl_fn, e3_syn, e4_syn, e3_body, e4_body = extract_solution_sections(e3_sol_lines, e4_sol_lines)

        sol_text = (
            f"# ECON 5021 Final Data Analysis (Consolidated Part A + Part C): {label} - solution key\n"
            f"# Covers practice_final_da_mcq_{var}.r and practice_final_da_frq_{var}.r (same 35 questions).\n"
            f"# MCQ Part A (Q1-15):  {mcq_a}\n"
            f"# MCQ Part C (Q16-35): {mcq_c}\n"
            "# The number printed is the answer; the letter in the comment is the MCQ choice.\n"
            "# Key by the assistant, not the instructor: no official key was posted for the samples.\n"
            "# Needs internet access to FRED (Q8-15) and Yahoo Finance (Q16-20, Q30-35).\n\n"
            "# Syntax to memorize (Part A: Q1-15)\n"
            + "".join(e3_syn)
            + "# Syntax to memorize (Part C: Q16-35)\n"
            + "".join(e4_syn)
            + "\n"
            "suppressMessages({\n"
            "  library(wooldridge)\n"
            "  library(sandwich)\n"
            "  library(fixest)\n"
            "  library(fredr)\n"
            "  library(dplyr)\n"
            "  library(quantmod)\n"
            "})\n"
            "fredr_set_key(\"296957903c04db2287e557c017c3ad45\")\n"
            "options(digits = 7)\n\n"
            + concl_fn
            + "\n"
            "# ============================================================================\n"
            "# PART A: UNIT 3 (Q1-15)\n"
            "# ============================================================================\n\n"
            + e3_body.rstrip()
            + "\n\n"
            "# ============================================================================\n"
            "# PART C: UNIT 4 (Q16-35)\n"
            "# ============================================================================\n\n"
            + e4_body.rstrip()
            + "\n"
        )
        (OUT / f"practice_final_da_solutions_{var}.r").write_text(sol_text, encoding="utf-8")

        # 3. LaTeX body files + wrapper files
        e3_tex_src = "original_body.tex" if var == "original" else f"{tex_slug}_body.tex"
        e4_tex_src = "original_body.tex" if var == "original" else f"{tex_slug}_body.tex"

        e3_body_tex = (E3 / "tex" / e3_tex_src).read_text(encoding="utf-8")
        (TEX / f"partA_{var}_body.tex").write_text(polish_tex_body(e3_body_tex), encoding="utf-8")
        e4_body_tex = (E4 / "tex" / e4_tex_src).read_text(encoding="utf-8")
        (TEX / f"partC_{var}_body.tex").write_text(polish_tex_body(shift_partc_tex_body(e4_body_tex)), encoding="utf-8")

        for is_key in (False, True):
            hi = "\\def\\HIGHLIGHT{1}\n" if is_key else ""
            suffix = "_Key" if is_key else ""
            wrapper = (
                f"{hi}"
                "\\input{examstyle}\n\n"
                f"\\def\\practicelabel{{{label}}}\n"
                "\\begin{document}\n"
                "\\partheader{Part A: Unit 3 --- Time Series \\& LRM Extensions}{Questions 1--15 (30 minutes)}\n"
                "\\begin{enumerate}[label=\\arabic*.,leftmargin=*,itemsep=7.5pt]\n"
                f"\\input{{partA_{var}_body}}\n"
                "\\end{enumerate}\n"
                "\\clearpage\n"
                "\\partheader{Part C: Unit 4 --- Maximum Likelihood Estimation}{Questions 16--35 (75 minutes)}\n"
                "\\begin{enumerate}[label=\\arabic*.,leftmargin=*,itemsep=7.5pt,resume]\n"
                f"\\input{{partC_{var}_body}}\n"
                "\\end{enumerate}\n"
                "\\end{document}\n"
            )
            (TEX / f"ECON5021_Final_DA_{pdf_slug}{suffix}.tex").write_text(wrapper, encoding="utf-8")

    print("Generated consolidated Data_Analysis files cleanly.")


if __name__ == "__main__":
    main()
