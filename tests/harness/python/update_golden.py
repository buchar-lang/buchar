#!/usr/bin/env python3
import sys, pathlib, os, subprocess, re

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
    m = GOT_LEX_RE.search(diag)
    if m:
        return m.group(1)
    m = GOT_INLINE_RE.search(diag)
    if m:
        return m.group(1)
    return None

def strip_ansi(s: str) -> str: return ANSI_RE.sub("", s)

def norm(s: str) -> str: return strip_ansi(s).replace("\r\n","\n").rstrip()+"\n" if s else s

def canon_atom(s: str | None) -> str:
    """Stable comparison for tiny ‘atom’ strings (lexemes, short labels)."""
    if s is None:
        return ""
    return s.replace("\r\n", "\n").strip()

# --- begin mismatch dumping helper ---
import difflib, re, pathlib

def _norm_text(s: str) -> str:
    if s is None:
        return ""
    s = ANSI_RE.sub("", s).replace("\r\n", "\n")
    return s.rstrip() + ("\n" if s else "")

def dump_if_mismatch(tag: str, dyn_text: str, hard_text: str, case_dir: pathlib.Path) -> bool:
    """
    If outputs differ, dump:
      _mismatch/<tag>.dynamic.txt
      _mismatch/<tag>.hardcoded.txt
      _mismatch/<tag>.diff.txt
    and print a unified diff. Returns True if a mismatch was dumped.
    """
    a = _norm_text(dyn_text)
    b = _norm_text(hard_text)
    if a == b:
        return False

    outdir = case_dir / "_mismatch"
    outdir.mkdir(parents=True, exist_ok=True)
    (outdir / f"{tag}.dynamic.txt").write_text(a, encoding="utf-8")
    (outdir / f"{tag}.hardcoded.txt").write_text(b, encoding="utf-8")

    diff = "\n".join(difflib.unified_diff(
        a.splitlines(), b.splitlines(),
        fromfile=f"{tag} (dynamic)", tofile=f"{tag} (hardcoded)", lineterm=""
    ))
    (outdir / f"{tag}.diff.txt").write_text(diff + ("\n" if diff else ""), encoding="utf-8")

    print(f"[DIFF] {case_dir.name}/{tag} dynamic != hardcoded")
    # Print a shortened diff preview (optional)
    preview = 2000
    print(diff[:preview] + ("\n... (diff truncated)\n" if len(diff) > preview else ""))
    return True
# --- end mismatch dumping helper ---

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
    env = (os.environ.get("BUCLE")
           or os.environ.get("BUCLE_EXE")
           or os.environ.get("BUCHARDK")
           or os.environ.get("BUCHARDK_EXE"))
    if env:
        return env

    exe_names = ["bucle.exe"] if IS_WIN else ["bucle"]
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
            print(f"Found bucle executable: {c}")
            return str(c)

    print("Error: bucle executable not found. "
          "Build to out/build/... or set BUCLE env var to the full path.",
          file=sys.stderr)
    sys.exit(2)

BUCHARDK = find_bucle()

LANG = "pascalli"
GRAMMAR = (ROOT / "languages" / LANG / "grammar" / f"{LANG}.bgsyn").resolve()
GRAMMAR_INC = GRAMMAR.parent
LANGUAGES_DIR = (ROOT / "languages").resolve()

def bucle_cmds_for(mode: str, src: pathlib.Path):
    src = str(src)
    if mode == "dynamic":
        lex = [BUCHARDK, "lex",
                "--mode", "dynamic",
                "--language", LANG,
                "--syntax", str(GRAMMAR),
                "--include", str(GRAMMAR_INC),
                "--languages-dir", str(LANGUAGES_DIR),
                "--reference-output",
               src]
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
        lex = [BUCHARDK, "lex",
                "--mode", "hardcoded",
                "--language", LANG,
                "--languages-dir", str(LANGUAGES_DIR),
                "--reference-output",
                src]
        parse = [BUCHARDK, "parse",
                 "--mode", "hardcoded",
                 "--language", LANG,
                 "--languages-dir", str(LANGUAGES_DIR),
                 "--reference-output",
                 "--print-ast", 
                 src]
    else:
        raise ValueError(f"Unknown mode: {mode}")
    return lex, parse

def run_cmd(args, cwd):
    env = os.environ.copy()
    lang_path = str(LANGUAGES_DIR)
    if "BUCHAR_LANG_PATH" in env:
        if lang_path not in env["BUCHAR_LANG_PATH"]:
            env["BUCHAR_LANG_PATH"] = env["BUCHAR_LANG_PATH"] + PATH_SEP + lang_path
    else:
        env["BUCHAR_LANG_PATH"] = lang_path
    p = subprocess.run(args, cwd=cwd, env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    out = strip_ansi(p.stdout).replace("\r\n","\n")
    err = strip_ansi(p.stderr).replace("\r\n","\n")
    return p.returncode, out, err

def write(path: pathlib.Path, content: str):
    path.parent.mkdir(parents=True, exist_ok=True)
    content = content.rstrip() + ("\n" if content else "")
    path.write_text(content, encoding="utf-8")
    print(f"wrote  {path}")

def update_case(case_dir: pathlib.Path, write_missing=False, force=False) -> bool:
    src = case_dir/"main.pas"
    if not src.exists(): return True

    exp_tokens = case_dir/"expected.tokens.txt"
    exp_ast    = case_dir/"expected.ast.txt"
    expecting_error = (case_dir/"expect.error").exists()
    exp_diag   = case_dir/"expected.diagnostics.txt"

    # Use dynamic as canonical snapshot
    lex_dyn, parse_dyn = bucle_cmds_for("dynamic", src)
    rc_tok, out_tok_dyn, err_tok_dyn = run_cmd(lex_dyn, case_dir)
    rc_ast, out_ast_dyn, err_ast_dyn = run_cmd(parse_dyn, case_dir)
    rc_dyn = rc_tok or rc_ast

    if expecting_error:
        # snapshot the *minimal stable* pieces
        diag = (err_tok_dyn + ("\n" if err_tok_dyn and err_ast_dyn else "") + err_ast_dyn).strip()+"\n"
        write(exp_diag, diag)  # keep full diag for humans if you want

        got = extract_got_lexeme(diag)
        if got:
            write(case_dir / "expected.got.txt", got + "\n")

        loc = extract_loc(diag)
        if loc:
            write(case_dir / "expected.loc.txt", loc + "\n")

        return True

    if rc_dyn != 0:
        print(f"[FAIL] {case_dir} dynamic failed; cannot snapshot. See stderr:")
        print(err_tok_dyn + err_ast_dyn)
        return False

    # Optionally verify hardcoded parity (non-blocking)
    lex_h, parse_h = bucle_cmds_for("hardcoded", src)
    rc_tok_h, out_tok_h, _ = run_cmd(lex_h, case_dir)
    rc_ast_h, out_ast_h, _ = run_cmd(parse_h, case_dir)
    if rc_tok_h or rc_ast_h or out_tok_h != out_tok_dyn or out_ast_h != out_ast_dyn:
        print(f"[WARN] {case_dir} hardcoded != dynamic (or exit codes differ). Snapshots will follow dynamic.")
        # Dump mismatches: tokens
        dump_if_mismatch("tokens", out_tok_dyn, out_tok_h, case_dir)
        # Dump mismatches: AST
        dump_if_mismatch("ast", out_ast_dyn, out_ast_h, case_dir)

    def maybe_write(p: pathlib.Path, content: str):
        if p.exists() and not force:
            print(f"keep  {p} (exists; use --force to overwrite)")
        elif (not p.exists()) and (not write_missing) and (not force):
            print(f"skip  {p} (missing; use --write-missing or --force)")
        else:
            write(p, content)

    maybe_write(exp_tokens, out_tok_dyn)
    maybe_write(exp_ast,    out_ast_dyn)
    return True

def main():
    import argparse
    ap = argparse.ArgumentParser(description="Update or bootstrap Pascalli golden snapshots.")
    ap.add_argument("path", nargs="?", default=str(ROOT / "languages" / "pascalli" / "tests" / "cases"),
                    help="case dir or parent (default: languages/pascalli/tests/cases)")
    ap.add_argument("--write-missing", action="store_true", help="write snapshots only if missing")
    ap.add_argument("--force", action="store_true", help="overwrite existing snapshots")
    args = ap.parse_args()

    base = pathlib.Path(args.path).resolve()
    cases = [base] if (base/"main.pas").exists() else sorted(p.parent for p in base.rglob("main.pas"))
    if not cases:
        print("No cases found.")
        return 0

    ok = True
    for c in cases:
        ok &= update_case(c, write_missing=args.write_missing, force=args.force)
    print("DONE" if ok else "FAILED")
    sys.exit(0 if ok else 1)

if __name__ == "__main__":
    main()
