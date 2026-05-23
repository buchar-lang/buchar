#!/usr/bin/env python3

import pathlib
import re
import sys

from harness_common import (
    LANGUAGES_DIR,
    ROOT,
    find_bucle,
    read_text_file,
    run_cmd,
    strip_ansi,
    unified_diff,
    write_text_file,
)


HEADER_RE = re.compile(r"^--\s+(lexing reference output:.*|parsing:.*|Full AST|Flattened AST)\s*--\s*$")
TOKEN_ID_RE = re.compile(r"\bid=\d+\b")

LANG = "bubas"
GRAMMAR = (ROOT / "languages" / LANG / "grammar" / f"{LANG}.bgsyn").resolve()
GRAMMAR_INC = GRAMMAR.parent / "modules"
CASES_ROOT = ROOT / "tests" / LANG / "cases"
BUCLE = find_bucle()


def normalize_frontend(text: str | None) -> str:
    if text is None:
        return ""
    cleaned = strip_ansi(text).replace("\r\n", "\n")
    cleaned = cleaned.replace("\\", "/")
    cleaned = re.sub(
        r"[A-Za-z]:/[^:\r\n]*?/tests/bubas/(programs|cases/smoke/[^/\r\n]+)",
        "tests/bubas/cases",
        cleaned,
    )
    cleaned = TOKEN_ID_RE.sub("id=<id>", cleaned)
    lines = [line for line in cleaned.splitlines() if not HEADER_RE.match(line.rstrip())]
    return "\n".join(lines).strip() + ("\n" if text else "")


def bucle_cmds_for(mode: str, src: pathlib.Path):
    src_text = str(src)
    if mode == "dynamic":
        lex = [
            BUCLE,
            "lex",
            "--mode",
            "dynamic",
            "--language",
            LANG,
            "--syntax",
            str(GRAMMAR),
            "--include",
            str(GRAMMAR_INC),
            "--languages-dir",
            str(LANGUAGES_DIR),
            "--reference-output",
            src_text,
        ]
        parse = [
            BUCLE,
            "parse",
            "--mode",
            "dynamic",
            "--language",
            LANG,
            "--syntax",
            str(GRAMMAR),
            "--include",
            str(GRAMMAR_INC),
            "--languages-dir",
            str(LANGUAGES_DIR),
            "--print-ast",
            "--reference-output",
            src_text,
        ]
        return lex, parse

    if mode == "hardcoded":
        lex = [
            BUCLE,
            "lex",
            "--mode",
            "hardcoded",
            "--language",
            LANG,
            "--languages-dir",
            str(LANGUAGES_DIR),
            "--reference-output",
            src_text,
        ]
        parse = [
            BUCLE,
            "parse",
            "--mode",
            "hardcoded",
            "--language",
            LANG,
            "--languages-dir",
            str(LANGUAGES_DIR),
            "--print-ast",
            "--reference-output",
            src_text,
        ]
        return lex, parse

    raise ValueError(f"Unknown mode: {mode}")


def run_frontend_cmd(args: list[str], cwd: pathlib.Path):
    return run_cmd(args, cwd=cwd, normalize=normalize_frontend)


def discover_cases(base: pathlib.Path, pattern: str | None):
    for path in base.rglob("main.bas"):
        if any(parent.name.startswith("_") for parent in path.parents):
            continue
        if pattern and pattern not in str(path.parent):
            continue
        yield path.parent


def run_case(case_dir: pathlib.Path) -> bool:
    src = case_dir / "main.bas"
    if not src.exists():
        return True

    ok = True
    exp_tokens_path = case_dir / "expected.tokens.txt"
    exp_ast_path = case_dir / "expected.ast.txt"

    for mode in ["dynamic", "hardcoded"]:
        lex_cmd, parse_cmd = bucle_cmds_for(mode, src)
        rc_tok, out_tok, err_tok = run_frontend_cmd(lex_cmd, case_dir)
        rc_ast, out_ast, err_ast = run_frontend_cmd(parse_cmd, case_dir)
        rc = rc_tok or rc_ast

        if rc != 0:
            print(f"[FAIL] {case_dir} [{mode}] expected success, got error")
            print((err_tok + "\n" + err_ast).strip())
            ok = False
            continue

        for tag, exp_path, got in [
            ("tokens", exp_tokens_path, out_tok),
            ("ast", exp_ast_path, out_ast),
        ]:
            if not exp_path.exists():
                print(f"[SKIP] {case_dir} [{mode}] no {exp_path.name}; update goldens first.")
                continue
            expected = normalize_frontend(read_text_file(exp_path))
            diff = unified_diff(f"{case_dir.name}/{mode}/{tag}", expected, got)
            if diff:
                print(diff)
                ok = False

    return ok


def maybe_write(path: pathlib.Path, content: str, write_missing: bool, force: bool):
    if path.exists() and not force:
        print(f"keep  {path} (exists; use --force to overwrite)")
        return
    if (not path.exists()) and (not write_missing) and (not force):
        print(f"skip  {path} (missing; use --write-missing or --force)")
        return
    write_text_file(path, content)
    print(f"wrote {path}")


def update_case(case_dir: pathlib.Path, write_missing: bool, force: bool) -> bool:
    src = case_dir / "main.bas"
    if not src.exists():
        return True

    lex_dyn, parse_dyn = bucle_cmds_for("dynamic", src)
    rc_tok, out_tok_dyn, err_tok_dyn = run_frontend_cmd(lex_dyn, case_dir)
    rc_ast, out_ast_dyn, err_ast_dyn = run_frontend_cmd(parse_dyn, case_dir)
    if rc_tok or rc_ast:
        print(f"[FAIL] {case_dir} dynamic failed; cannot snapshot.")
        print((err_tok_dyn + "\n" + err_ast_dyn).strip())
        return False

    lex_h, parse_h = bucle_cmds_for("hardcoded", src)
    rc_tok_h, out_tok_h, _ = run_frontend_cmd(lex_h, case_dir)
    rc_ast_h, out_ast_h, _ = run_frontend_cmd(parse_h, case_dir)
    if rc_tok_h or rc_ast_h or out_tok_h != out_tok_dyn or out_ast_h != out_ast_dyn:
        print(f"[WARN] {case_dir} hardcoded != dynamic. Snapshots follow dynamic.")

    maybe_write(case_dir / "expected.tokens.txt", out_tok_dyn, write_missing, force)
    maybe_write(case_dir / "expected.ast.txt", out_ast_dyn, write_missing, force)
    return True


def run_main(pattern: str | None = None) -> int:
    if not CASES_ROOT.exists():
        print(f"No cases found at {CASES_ROOT}.", file=sys.stderr)
        return 0

    ok_all = True
    for case_dir in sorted(discover_cases(CASES_ROOT, pattern)):
        ok_all &= run_case(case_dir)
    print("OK" if ok_all else "FAIL")
    return 0 if ok_all else 1


def update_main(path: str | None, write_missing: bool, force: bool) -> int:
    base = pathlib.Path(path).resolve() if path else CASES_ROOT
    cases = [base] if (base / "main.bas").exists() else sorted(discover_cases(base, None))
    if not cases:
        print("No cases found.")
        return 0

    ok = True
    for case_dir in cases:
        ok &= update_case(case_dir, write_missing=write_missing, force=force)
    print("DONE" if ok else "FAILED")
    return 0 if ok else 1
