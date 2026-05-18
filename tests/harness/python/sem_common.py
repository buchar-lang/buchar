#!/usr/bin/env python3

import difflib
import os
import pathlib
import re
import shutil
import subprocess
import sys

ANSI_RE = re.compile(r"\x1b\[[0-9;]*m")
WRITE_LINE_RE = re.compile(r"wrote [^\r\n]*\r?\n")

# Marker files that modify harness behaviour for a case directory.
# Place an empty file with this name inside a case dir to activate.
SKIP_MARKER = "harness.skip"           # exclude from discovery entirely
HARDCODED_ONLY_MARKER = "harness.hardcoded-only"  # run hardcoded mode only, skip exe/stdout


def strip_ansi(text: str) -> str:
    return ANSI_RE.sub("", text)


def norm_text(text: str | None) -> str:
    if text is None:
        return ""
    return strip_ansi(text).replace("\r\n", "\n").rstrip() + ("\n" if text else "")


def find_repo_root(start: pathlib.Path) -> pathlib.Path:
    path = start.resolve()
    for cand in [path] + list(path.parents):
        if (cand / "CMakeLists.txt").exists() or (cand / "languages").exists():
            return cand
    return path.parents[3] if len(path.parents) >= 3 else path


HERE = pathlib.Path(__file__).resolve()
ROOT = find_repo_root(HERE)
IS_WIN = sys.platform.startswith("win")
PATH_SEP = ";" if IS_WIN else ":"
LANG = "pascalli"
GRAMMAR = (ROOT / "languages" / LANG / "grammar" / f"{LANG}.bgsyn").resolve()
LANGUAGES_DIR = (ROOT / "languages").resolve()
CASES_ROOT = ROOT / "tests" / LANG / "sem"
TMP_ROOT = ROOT / "local" / "tmp" / "sem_harness"


def find_bucle() -> str:
    env = (
        os.environ.get("BUCLE")
        or os.environ.get("BUCLE_EXE")
        or os.environ.get("BUCHARDK")
        or os.environ.get("BUCHARDK_EXE")
    )
    if env:
        return env

    exe_names = ["bucle.exe"] if IS_WIN else ["bucle"]
    candidates = []
    for exe in exe_names:
        candidates += [
            ROOT / "out" / "build" / "clang-release-win" / "bin" / "Release" / exe,
            ROOT / "out" / "build" / "clang-debug-win" / "bin" / "Debug" / exe,
            ROOT / "build" / "Release" / exe,
            ROOT / "build" / "Debug" / exe,
            ROOT / "build" / exe,
        ]
    for cand in candidates:
        if cand.exists():
            return str(cand)

    print(
        "Error: bucle executable not found. Build to out/build/... or set BUCLE env var.",
        file=sys.stderr,
    )
    sys.exit(2)


BUCLE = find_bucle()


def sem_expected_paths(case_dir: pathlib.Path) -> dict[str, pathlib.Path]:
    return {
        "sem": case_dir / "expected.sem.txt",
        "bir": case_dir / "expected.bir",
        "ll": case_dir / "expected.ll",
        "stdout": case_dir / "expected.stdout.txt",
    }


def mismatch_dir(case_dir: pathlib.Path) -> pathlib.Path:
    return case_dir / "_mismatch_sem"


def case_temp_dir(case_dir: pathlib.Path, mode: str) -> pathlib.Path:
    rel = case_dir.resolve().relative_to(CASES_ROOT.resolve())
    return TMP_ROOT / mode / rel


def discover_cases(base: pathlib.Path, pattern: str | None):
    for path in base.rglob("main.pas"):
        if any(parent.name.startswith("_") for parent in path.parents):
            continue
        case_dir = path.parent
        if (case_dir / SKIP_MARKER).exists():
            continue
        if pattern and pattern not in str(case_dir):
            continue
        yield case_dir


def run_cmd(args, cwd: pathlib.Path, stdin_input: str | None = None):
    env = os.environ.copy()
    lang_path = str(LANGUAGES_DIR)
    if "BUCHAR_LANG_PATH" in env:
        if lang_path not in env["BUCHAR_LANG_PATH"]:
            env["BUCHAR_LANG_PATH"] = env["BUCHAR_LANG_PATH"] + PATH_SEP + lang_path
    else:
        env["BUCHAR_LANG_PATH"] = lang_path

    proc = subprocess.run(
        args,
        cwd=cwd,
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        input=stdin_input,
        text=True,
    )
    return proc.returncode, norm_text(proc.stdout), norm_text(proc.stderr)


def compile_cmd(mode: str,
                src: pathlib.Path,
                output_dir: pathlib.Path,
                emit: str,
                print_sem: bool = False) -> list[str]:
    cmd = [
        BUCLE,
        "compile",
        "--mode",
        mode,
        "--language",
        LANG,
        "--emit",
        emit,
        "--output-dir",
        str(output_dir.resolve()),
    ]
    if mode == "dynamic":
        cmd += ["--syntax", str(GRAMMAR)]
    if print_sem:
        cmd.append("--print-sem")
    cmd.append(str(src.resolve()))
    return cmd


def sanitize_sem_stdout(text: str) -> str:
    cleaned = strip_ansi(text).replace("\r\n", "\n")
    idx = cleaned.find("-- SEM --")
    if idx < 0:
        return ""
    cleaned = cleaned[idx:]
    cleaned = WRITE_LINE_RE.sub("", cleaned)
    return cleaned.rstrip() + ("\n" if cleaned else "")


def read_text_file(path: pathlib.Path) -> str:
    return path.read_text(encoding="utf-8").replace("\r\n", "\n").rstrip() + "\n"


def write_text_file(path: pathlib.Path, content: str):
    path.parent.mkdir(parents=True, exist_ok=True)
    normalized = content.replace("\r\n", "\n").rstrip() + ("\n" if content else "")
    path.write_text(normalized, encoding="utf-8")


def unified_diff(tag: str, expected: str, actual: str):
    if expected == actual:
        return None
    return "\n".join(
        difflib.unified_diff(
            expected.splitlines(),
            actual.splitlines(),
            fromfile=f"{tag} (expected)",
            tofile=f"{tag} (got)",
            lineterm="",
        )
    )


def dump_mismatch(case_dir: pathlib.Path,
                  tag: str,
                  dynamic_text: str,
                  hardcoded_text: str) -> bool:
    if dynamic_text == hardcoded_text:
        return False

    out_dir = mismatch_dir(case_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    write_text_file(out_dir / f"{tag}.dynamic.txt", dynamic_text)
    write_text_file(out_dir / f"{tag}.hardcoded.txt", hardcoded_text)

    diff = "\n".join(
        difflib.unified_diff(
            dynamic_text.splitlines(),
            hardcoded_text.splitlines(),
            fromfile=f"{tag} (dynamic)",
            tofile=f"{tag} (hardcoded)",
            lineterm="",
        )
    )
    write_text_file(out_dir / f"{tag}.diff.txt", diff)
    return True


def collect_case_outputs(case_dir: pathlib.Path, mode: str):
    src = case_dir / "main.pas"
    out_dir = case_temp_dir(case_dir, mode)
    if out_dir.exists():
        shutil.rmtree(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    outputs = {}
    errors = {}

    rc_sem, out_sem, err_sem = run_cmd(
        compile_cmd(mode, src, out_dir, "ll", print_sem=True),
        cwd=ROOT,
    )
    outputs["sem"] = sanitize_sem_stdout(out_sem)
    errors["sem"] = err_sem
    if rc_sem != 0:
        return False, outputs, errors, out_dir

    ll_path = out_dir / f"{src.stem}.ll"
    outputs["ll"] = read_text_file(ll_path) if ll_path.exists() else ""

    rc_bir, out_bir, err_bir = run_cmd(
        compile_cmd(mode, src, out_dir, "bir", print_sem=False),
        cwd=ROOT,
    )
    errors["bir"] = err_bir
    if rc_bir != 0:
        return False, outputs, errors, out_dir

    bir_path = out_dir / f"{src.stem}.bir"
    outputs["bir"] = read_text_file(bir_path) if bir_path.exists() else ""

    rc_exe, out_exe, err_exe = run_cmd(
        compile_cmd(mode, src, out_dir, "exe", print_sem=False),
        cwd=ROOT,
    )
    errors["compile_exe"] = err_exe
    if rc_exe != 0:
        return False, outputs, errors, out_dir

    exe_path = out_dir / f"{src.stem}.exe"
    stdin_path = case_dir / "stdin.txt"
    stdin_text = stdin_path.read_text(encoding="utf-8") if stdin_path.exists() else None
    rc_run, exe_stdout, exe_stderr = run_cmd([str(exe_path)], cwd=ROOT, stdin_input=stdin_text)
    errors["run_exe"] = exe_stderr
    if rc_run != 0:
        return False, outputs, errors, out_dir

    outputs["stdout"] = exe_stdout
    return True, outputs, errors, out_dir


def collect_case_outputs_hconly(case_dir: pathlib.Path):
    """Hardcoded mode only, no exe step. Captures sem/bir/ll; stdout is always empty.

    Used for test cases marked with HARDCODED_ONLY_MARKER — typically unit-file
    tests where dynamic mode lacks ModuleResolutionPass and exe linking would fail
    due to unresolved external unit symbols.
    """
    src = case_dir / "main.pas"
    out_dir = case_temp_dir(case_dir, "hardcoded")
    if out_dir.exists():
        shutil.rmtree(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    outputs = {"sem": "", "bir": "", "ll": "", "stdout": ""}
    errors: dict = {}

    rc_sem, out_sem, err_sem = run_cmd(
        compile_cmd("hardcoded", src, out_dir, "ll", print_sem=True),
        cwd=ROOT,
    )
    outputs["sem"] = sanitize_sem_stdout(out_sem)
    errors["sem"] = err_sem
    if rc_sem != 0:
        return False, outputs, errors, out_dir

    ll_path = out_dir / f"{src.stem}.ll"
    outputs["ll"] = read_text_file(ll_path) if ll_path.exists() else ""

    rc_bir, out_bir, err_bir = run_cmd(
        compile_cmd("hardcoded", src, out_dir, "bir"),
        cwd=ROOT,
    )
    errors["bir"] = err_bir
    if rc_bir != 0:
        return False, outputs, errors, out_dir

    bir_path = out_dir / f"{src.stem}.bir"
    outputs["bir"] = read_text_file(bir_path) if bir_path.exists() else ""

    return True, outputs, errors, out_dir
