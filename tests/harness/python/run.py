#!/usr/bin/env python3
import sys, subprocess, difflib, pathlib, re, os

ANSI_RE = re.compile(r"\x1b\[[0-9;]*m")
LOC_RE = re.compile(r":(?P<line>\d+):(?P<col>\d+):\s*error:")
GOT_LEX_RE = re.compile(r"got token:\s*id=\d+,\s*lexeme='([^']*)'")
GOT_INLINE_RE = re.compile(r"Expected [^,]+, got '([^']+)'")

def extract_loc(diag: str):
    m = LOC_RE.search(diag)
    if not m:
        return None
    return f"{m.group('line')}:{m.group('col')}"

def extract_got_lexeme(diag: str):
    m = GOT_LEX_RE.search(diag) or GOT_INLINE_RE.search(diag)
    if not m:
        return None
    return m.group(1).rstrip()  # drop trailing spaces only

def strip_ansi(s: str) -> str:
    return ANSI_RE.sub("", s)

def norm(s: str) -> str:
    if s is None:
        return ""
    return strip_ansi(s).replace("\r\n","\n").rstrip() + ("\n" if s else "")

def canon_atom(s: str | None) -> str:
    """Stable comparison for tiny ‘atom’ strings (lexemes, short labels)."""
    if s is None:
        return ""
    return s.replace("\r\n", "\n").strip()

def find_repo_root(start: pathlib.Path) -> pathlib.Path:
    p = start.resolve()
    for cand in [p] + list(p.parents):
        if (cand / "CMakeLists.txt").exists() or (cand / "languages").exists():
            return cand
    return p.parents[3] if len(p.parents) >= 3 else p

HERE = pathlib.Path(__file__).resolve()
ROOT = find_repo_root(HERE)
IS_WIN = sys.platform.startswith("win")
PATH_SEP = ";" if IS_WIN else ":"

def find_bucle() -> str:
    # Support both new and legacy names & env vars
    env = (os.environ.get("BUCLE")
           or os.environ.get("BUCLE_EXE")
           or os.environ.get("BUCHARDK")
           or os.environ.get("BUCHARDK_EXE"))
    if env:
        return env

    exe_names = ["bucle.exe", "buchle.exe"] if IS_WIN else ["bucle", "buchle"]
    candidates = []
    for exe in exe_names:
        candidates += [
            ROOT / "out" / "build" / "clang-release-win" / "bin" / "Release" / exe,
            ROOT / "out" / "build" / "clang-debug-win"   / "bin" / "Debug"   / exe,
            ROOT / "build" / "Release" / exe,
            ROOT / "build" / "Debug" / exe,
            ROOT / "build" / exe,
        ]
    for c in candidates:
        if c.exists():
            return str(c)

    print("Error: bucle/buchle executable not found. "
          "Build to out/build/... or set BUCLE (or BUCHLE) env var to the full path.",
          file=sys.stderr)
    sys.exit(2)

BUCHARDK = find_bucle()  # keep var name stable for minimal changes elsewhere

LANG = "pascalli"
GRAMMAR = (ROOT / "languages" / LANG / "grammar" / f"{LANG}.bgsyn").resolve()
GRAMMAR_INC = GRAMMAR.parent
LANGUAGES_DIR = (ROOT / "languages").resolve()

def bucle_cmds_for(mode: str, src: pathlib.Path):
    src = str(src)
    if mode == "dynamic":
        # Tokens from lexer (dynamic) — also pass --languages-dir to resolve manifest presets
        lex = [BUCHARDK, "lex",
                "--mode", "dynamic",
                "--language", LANG,
                "--syntax", str(GRAMMAR),
                "--include", str(GRAMMAR_INC),
                "--languages-dir", str(LANGUAGES_DIR),
                "--reference-output",
                src]
        # AST from parser (dynamic)
        parse = [BUCHARDK, "parse",
                "--mode", "dynamic",
                "--language", LANG,
                "--syntax", str(GRAMMAR),
                "--include", str(GRAMMAR_INC),
                "--languages-dir", str(LANGUAGES_DIR),
                "--print-ast", 
                "--reference-output",
                src]
    elif mode == "hardcoded":
        # Tokens from lexer (hardcoded)
        lex = [BUCHARDK, "lex",
                "--mode", "hardcoded",
                "--language", LANG,
                "--languages-dir", str(LANGUAGES_DIR),
                "--reference-output",
                src]
        # AST from parser (hardcoded)
        parse = [BUCHARDK, "parse",
                "--mode", "hardcoded",
                "--language", LANG,
                "--languages-dir", str(LANGUAGES_DIR),
                "--print-ast",
                "--reference-output",
                src]
    else:
        raise ValueError(f"Unknown mode: {mode}")
    return lex, parse

def run_cmd(args, cwd):
    env = os.environ.copy()
    # Provide a stable fallback for manifest resolution
    lang_path = str(LANGUAGES_DIR)
    if "BUCHAR_LANG_PATH" in env:
        if lang_path not in env["BUCHAR_LANG_PATH"]:
            env["BUCHAR_LANG_PATH"] = env["BUCHAR_LANG_PATH"] + PATH_SEP + lang_path
    else:
        env["BUCHAR_LANG_PATH"] = lang_path
    p = subprocess.run(args, cwd=cwd, env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    return p.returncode, norm(p.stdout), norm(p.stderr)

def unified_diff(tag, exp, got):
    if exp == got: return None
    return "\n".join(difflib.unified_diff(
        exp.splitlines(), got.splitlines(),
        fromfile=f"{tag} (expected)", tofile=f"{tag} (got)", lineterm=""
    ))

def run_case(case_dir: pathlib.Path) -> bool:
    ok = True
    src = case_dir/"main.pas"
    if not src.exists():
        return True  # skip non-cases

    expect_error = (case_dir/"expect.error").exists()

    modes = ["dynamic","hardcoded"]
    exp_tokens_path = case_dir/"expected.tokens.txt"
    exp_ast_path    = case_dir/"expected.ast.txt"
    exp_diag_path   = case_dir/"expected.diagnostics.txt"

    for mode in modes:
        lex_cmd, parse_cmd = bucle_cmds_for(mode, src)

        rc_tok, out_tok, err_tok = run_cmd(lex_cmd, cwd=case_dir)
        rc_ast, out_ast, err_ast = run_cmd(parse_cmd, cwd=case_dir)

        rc = rc_tok or rc_ast

        if expect_error:
            if rc == 0:
                print(f"[FAIL] {case_dir} [{mode}] expected error, got success")
                ok = False
            else:
                # Soft, stable checks
                want_got_path = case_dir / "expected.got.txt"
                want_loc_path = case_dir / "expected.loc.txt"

                got_diag = (err_tok + ("\n" if err_tok and err_ast else "") + err_ast)
                got_lex = extract_got_lexeme(got_diag)
                got_loc = extract_loc(got_diag)

                if want_got_path.exists():
                    want_lex = canon_atom(want_got_path.read_text(encoding="utf-8"))
                    if canon_atom(got_lex) != want_lex:
                        print(f"[FAIL] {case_dir} [{mode}] unexpected offending lexeme")
                        print(f"  expected: {want_lex!r}")
                        print(f"  got     : {canon_atom(got_lex)!r}")
                        ok = False

                if want_loc_path.exists():
                    want_loc = want_loc_path.read_text(encoding="utf-8").strip()
                    if got_loc != want_loc:
                        print(f"[FAIL] {case_dir} [{mode}] unexpected error location")
                        print(f"  expected: {want_loc}")
                        print(f"  got     : {got_loc}")
                        ok = False

                # Optional: if you still keep exact diagnostics for *one* mode (e.g., dynamic), gate it:
                # if (case_dir / "expected.diagnostics.txt").exists() and mode == "dynamic":
                #     ... do an exact compare only for dynamic ...
        else:
            if rc != 0:
                print(f"[FAIL] {case_dir} [{mode}] expected success, got error")
                if err_tok or err_ast:
                    print((err_tok + "\n" + err_ast).strip())
                ok = False
            # Only compare snapshots if they exist (user can create them via update_golden.py)
            for tag, exp_path, got in [
                ("tokens", exp_tokens_path, out_tok),
                ("ast",    exp_ast_path,    out_ast),
            ]:
                if exp_path.exists():
                    exp = norm(exp_path.read_text(encoding="utf-8"))
                    d = unified_diff(f"{case_dir.name}/{mode}/{tag}", exp, got)
                    if d:
                        print(d); ok = False
                else:
                    print(f"[SKIP] {case_dir} [{mode}] no {exp_path.name}; run update_golden.py to create it.")

    return ok

def discover(base: pathlib.Path, pattern: str | None):
    for path in (base).rglob("main.pas"):
        if any(p.name.startswith("_") for p in path.parents):
            continue
        if pattern and pattern not in str(path.parent):
            continue
        yield path.parent

def main():
    cases_root = ROOT / "languages" / "pascalli" / "tests" / "cases"
    pat = sys.argv[1] if len(sys.argv) > 1 else None
    if not cases_root.exists():
        print(f"No cases found at {cases_root}.", file=sys.stderr)
        sys.exit(0)
    ok_all = True
    for case_dir in sorted(discover(cases_root, pat)):
        ok_all &= run_case(case_dir)
    print("OK" if ok_all else "FAIL")
    sys.exit(0 if ok_all else 1)

if __name__ == "__main__":
    main()
