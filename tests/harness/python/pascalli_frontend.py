#!/usr/bin/env python3

import pathlib
import re
import sys

from harness_common import (
    LANGUAGES_DIR,
    ROOT,
    find_bucle,
    norm_text,
    read_text_file,
    run_cmd,
    strip_ansi,
    unified_diff,
    write_text_file,
)


LOC_RE = re.compile(r":(?P<line>\d+):(?P<col>\d+):\s*error:")
GOT_LEX_RE = re.compile(r"got token:\s*id=\d+,\s*lexeme='([^']*)'")
GOT_INLINE_RE = re.compile(r"Expected [^,]+, got '([^']+)'")
TOKEN_ID_RE = re.compile(r"\bid=\d+\b")

LANG = "pascalli"
GRAMMAR = (ROOT / "languages" / LANG / "grammar" / f"{LANG}.bgsyn").resolve()
GRAMMAR_INC = GRAMMAR.parent
CASES_ROOT = ROOT / "tests" / LANG / "cases"
BUCLE = find_bucle()


def extract_loc(diag: str):
    match = LOC_RE.search(diag)
    if not match:
        return None
    return f"{match.group('line')}:{match.group('col')}"


def extract_got_lexeme(diag: str):
    match = GOT_LEX_RE.search(diag) or GOT_INLINE_RE.search(diag)
    if not match:
        return None
    return match.group(1).rstrip()


def normalize_reference_paths(text: str) -> str:
    if not text:
        return text
    normalized = text.replace("\\", "/")
    normalized = re.sub(
        r"[A-Za-z]:/[^:\r\n]*?/languages/pascalli/tests/cases",
        "tests/pascalli/cases",
        normalized,
    )
    normalized = re.sub(
        r"[A-Za-z]:/[^:\r\n]*?/tests/pascalli/cases",
        "tests/pascalli/cases",
        normalized,
    )
    return normalized


def norm_frontend(text: str | None) -> str:
    if text is None:
        return ""
    normalized = strip_ansi(text).replace("\r\n", "\n")
    normalized = normalize_reference_paths(normalized)
    normalized = TOKEN_ID_RE.sub("id=<id>", normalized)
    return normalized.rstrip() + ("\n" if text else "")


def canon_atom(text: str | None) -> str:
    if text is None:
        return ""
    return text.replace("\r\n", "\n").strip()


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
            "--reference-output",
            "--print-ast",
            src_text,
        ]
        return lex, parse

    raise ValueError(f"Unknown mode: {mode}")


def run_frontend_cmd(args: list[str], cwd: pathlib.Path):
    return run_cmd(args, cwd=cwd, normalize=norm_frontend)


def discover_cases(base: pathlib.Path, pattern: str | None):
    for path in base.rglob("main.pas"):
        if any(parent.name.startswith("_") for parent in path.parents):
            continue
        if pattern and pattern not in str(path.parent):
            continue
        yield path.parent


def mismatch_dir(case_dir: pathlib.Path) -> pathlib.Path:
    return case_dir / "_mismatch"


def dump_if_mismatch(tag: str, dynamic_text: str, hardcoded_text: str, case_dir: pathlib.Path) -> bool:
    dynamic = norm_text(dynamic_text)
    hardcoded = norm_text(hardcoded_text)
    if dynamic == hardcoded:
        return False

    out_dir = mismatch_dir(case_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    write_text_file(out_dir / f"{tag}.dynamic.txt", dynamic)
    write_text_file(out_dir / f"{tag}.hardcoded.txt", hardcoded)
    diff = unified_diff(f"{tag}", dynamic, hardcoded)
    write_text_file(out_dir / f"{tag}.diff.txt", diff or "")

    print(f"[DIFF] {case_dir.name}/{tag} dynamic != hardcoded")
    if diff:
        preview = 2000
        print(diff[:preview] + ("\n... (diff truncated)\n" if len(diff) > preview else ""))
    return True


def write_snapshot(path: pathlib.Path, content: str):
    write_text_file(path, content)
    print(f"wrote  {path}")


def maybe_write(path: pathlib.Path, content: str, write_missing: bool, force: bool):
    if path.exists() and not force:
        print(f"keep  {path} (exists; use --force to overwrite)")
        return
    if (not path.exists()) and (not write_missing) and (not force):
        print(f"skip  {path} (missing; use --write-missing or --force)")
        return
    write_snapshot(path, content)


def run_case(case_dir: pathlib.Path) -> bool:
    src = case_dir / "main.pas"
    if not src.exists():
        return True

    ok = True
    expect_error = (case_dir / "expect.error").exists()
    exp_tokens_path = case_dir / "expected.tokens.txt"
    exp_ast_path = case_dir / "expected.ast.txt"

    for mode in ["dynamic", "hardcoded"]:
        lex_cmd, parse_cmd = bucle_cmds_for(mode, src)
        rc_tok, out_tok, err_tok = run_frontend_cmd(lex_cmd, case_dir)
        rc_ast, out_ast, err_ast = run_frontend_cmd(parse_cmd, case_dir)
        rc = rc_tok or rc_ast

        if expect_error:
            if rc == 0:
                print(f"[FAIL] {case_dir} [{mode}] expected error, got success")
                ok = False
                continue

            got_diag = err_tok + ("\n" if err_tok and err_ast else "") + err_ast
            got_lex = extract_got_lexeme(got_diag)
            got_loc = extract_loc(got_diag)
            want_got_path = case_dir / "expected.got.txt"
            want_loc_path = case_dir / "expected.loc.txt"

            if want_got_path.exists():
                want_lex = canon_atom(read_text_file(want_got_path))
                if canon_atom(got_lex) != want_lex:
                    print(f"[FAIL] {case_dir} [{mode}] unexpected offending lexeme")
                    print(f"  expected: {want_lex!r}")
                    print(f"  got     : {canon_atom(got_lex)!r}")
                    ok = False

            if want_loc_path.exists():
                want_loc = read_text_file(want_loc_path).strip()
                if got_loc != want_loc:
                    print(f"[FAIL] {case_dir} [{mode}] unexpected error location")
                    print(f"  expected: {want_loc}")
                    print(f"  got     : {got_loc}")
                    ok = False

            # SYNERR-T: assert the full diagnostic text for BOTH modes against the
            # same golden. Comparing each mode to one golden makes hardcoded ==
            # dynamic == golden a hard assertion, so a regression in the localized
            # "While matching rule: …" attribution or the "expected one of { … }"
            # set is caught (loc + offending lexeme alone do not cover those).
            want_diag_path = case_dir / "expected.diagnostics.txt"
            if want_diag_path.exists():
                want_diag = norm_text(read_text_file(want_diag_path))
                if norm_text(got_diag) != want_diag:
                    print(f"[FAIL] {case_dir} [{mode}] diagnostic differs from golden")
                    print(unified_diff(f"{case_dir.name}/{mode}/diagnostics",
                                       want_diag, norm_text(got_diag)))
                    ok = False
            continue

        if rc != 0:
            print(f"[FAIL] {case_dir} [{mode}] expected success, got error")
            if err_tok or err_ast:
                print((err_tok + "\n" + err_ast).strip())
            ok = False

        for tag, exp_path, got in [
            ("tokens", exp_tokens_path, out_tok),
            ("ast", exp_ast_path, out_ast),
        ]:
            if exp_path.exists():
                expected = norm_frontend(read_text_file(exp_path))
                diff = unified_diff(f"{case_dir.name}/{mode}/{tag}", expected, got)
                if diff:
                    print(diff)
                    ok = False
            else:
                print(f"[SKIP] {case_dir} [{mode}] no {exp_path.name}; run update_golden.py to create it.")

    return ok


def update_case(case_dir: pathlib.Path, write_missing: bool = False, force: bool = False) -> bool:
    src = case_dir / "main.pas"
    if not src.exists():
        return True

    exp_tokens = case_dir / "expected.tokens.txt"
    exp_ast = case_dir / "expected.ast.txt"
    exp_diag = case_dir / "expected.diagnostics.txt"
    expecting_error = (case_dir / "expect.error").exists()

    lex_dyn, parse_dyn = bucle_cmds_for("dynamic", src)
    rc_tok, out_tok_dyn, err_tok_dyn = run_frontend_cmd(lex_dyn, case_dir)
    rc_ast, out_ast_dyn, err_ast_dyn = run_frontend_cmd(parse_dyn, case_dir)
    rc_dyn = rc_tok or rc_ast

    if expecting_error:
        diag = (err_tok_dyn + ("\n" if err_tok_dyn and err_ast_dyn else "") + err_ast_dyn).strip() + "\n"
        write_snapshot(exp_diag, diag)

        got = extract_got_lexeme(diag)
        got_path = case_dir / "expected.got.txt"
        if got:
            write_snapshot(got_path, got + "\n")
        elif force and got_path.exists():
            got_path.unlink()
            print(f"removed {got_path}")

        loc = extract_loc(diag)
        loc_path = case_dir / "expected.loc.txt"
        if loc:
            write_snapshot(loc_path, loc + "\n")
        elif force and loc_path.exists():
            loc_path.unlink()
            print(f"removed {loc_path}")

        return True

    if rc_dyn != 0:
        print(f"[FAIL] {case_dir} dynamic failed; cannot snapshot. See stderr:")
        print(err_tok_dyn + err_ast_dyn)
        return False

    lex_h, parse_h = bucle_cmds_for("hardcoded", src)
    rc_tok_h, out_tok_h, _ = run_frontend_cmd(lex_h, case_dir)
    rc_ast_h, out_ast_h, _ = run_frontend_cmd(parse_h, case_dir)
    if rc_tok_h or rc_ast_h or out_tok_h != out_tok_dyn or out_ast_h != out_ast_dyn:
        print(f"[WARN] {case_dir} hardcoded != dynamic (or exit codes differ). Snapshots will follow dynamic.")
        dump_if_mismatch("tokens", out_tok_dyn, out_tok_h, case_dir)
        dump_if_mismatch("ast", out_ast_dyn, out_ast_h, case_dir)

    maybe_write(exp_tokens, out_tok_dyn, write_missing, force)
    maybe_write(exp_ast, out_ast_dyn, write_missing, force)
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
    cases = [base] if (base / "main.pas").exists() else sorted(discover_cases(base, None))
    if not cases:
        print("No cases found.")
        return 0

    ok = True
    for case_dir in cases:
        ok &= update_case(case_dir, write_missing=write_missing, force=force)
    print("DONE" if ok else "FAILED")
    return 0 if ok else 1
