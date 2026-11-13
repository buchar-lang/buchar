#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Validate the shared BUCHAR editor fixtures and every native adapter.

The adapters are intentionally hand-authored. This checker is their drift
control: it proves that both extensions are registered, source formats parse,
the shared fixtures remain valid BUCHAR, every adapter carries the lexical
families promised by OTHER/EDITORS-2, and the compiler diagnostic still
matches the editor contract introduced by MSVSC/TASKS-1.

Usage:
    python tests/editors/check_buchar_syntax.py --build dev
"""

import argparse
import json
import pathlib
import re
import subprocess
import sys
import xml.etree.ElementTree as ET


ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402


FIXTURES = ROOT / "editors" / "buchar" / "fixtures"
TEXTMATE = (ROOT / "editors" / "vscode" / "buchar-language-bu" /
            "extension" / "syntaxes" / "buchar.tmLanguage.json")
VSCODE_EXTENSION = TEXTMATE.parent.parent
VSCODE_MANIFEST = VSCODE_EXTENSION / "package.json"
# (compile case, the code its diagnostic carries or None). Since BUCHAR/8-2
# every semantic diagnostic a case reaches is coded, so the uncoded form is
# protected by a syntax error.
DIAGNOSTIC_CASES = (
    ("ai195_listings_listings_table_sum_product_part_length", None),
    ("guide_diag_extent_bad", "B0016"),
    ("t80_return_unexpected_value", "B0001"),
)
PACKAGE_AUTHOR = "Pavel Mokry"
VSCODE_PUBLISHER = "pavel-mokry"

ADAPTERS = {
    "TextMate (VS Code/VSCodium/Pulsar)": TEXTMATE,
    "Notepad++": ROOT / "editors" / "notepadpp" / "buchar-notepadpp-udl.xml",
    "KSyntaxHighlighting (Kate/Qt Creator)": (
        ROOT / "editors" / "ksyntaxhighlighting" / "buchar.xml"),
    "Vim/Neovim": ROOT / "editors" / "vim" / "buchar" / "syntax" / "buchar.vim",
    "GNU Emacs": ROOT / "editors" / "emacs" / "buchar-mode.el",
}

# Representative spellings, not a generated language inventory. Their purpose
# is to catch an adapter that silently drops an entire promised lexical family.
FAMILY_REPRESENTATIVES = {
    "declaration": "let",
    "runtime declaration": "def",
    "symbolic declaration": "expr",
    "type": "vector",
    "character type": "char",
    "arbitrary-precision type": "bigint",
    "builtin": "print",
    "character builtin": "chr",
    "recent builtin": "atan2",
    "extended builtin": "scale_into",
    "constant": "io_success",
}

FIXTURE_MARKERS = (
    "# BUCHAR editor conformance fixture",
    "/* Nested block comment. */",
    "import physics.units.si_units as si;",
    '"line\\nquote\\\""',
    "let letter: char = 'B';",
    "let quote: char = '\\'';",
    "chr(ord(letter) + 1)",
    "let enormous: bigint = 10000000000000000000000000000000000000000;",
    "(whole shl 2) >> 1",
    "whole xor (whole nand 7)",
    "def length_squared",
    "derive gradient",
    "expr symbolic_listing",
    "table.dimensions(0)",
    "@d[wrt = x]",
    "@generic_editor_operator",
    "{gx(x), gy(y)}",
    "><",
    "::",
)


def fail(message: str) -> None:
    print(f"ERROR: {message}", file=sys.stderr)
    raise SystemExit(1)


def read(path: pathlib.Path) -> str:
    if not path.is_file():
        fail(f"required file is missing: {path.relative_to(ROOT)}")
    return path.read_text(encoding="utf-8")


def validate_json_and_xml() -> None:
    grammar = json.loads(read(TEXTMATE))
    if grammar.get("scopeName") != "source.buchar":
        fail("TextMate scopeName is not source.buchar")
    if set(grammar.get("fileTypes", [])) != {"bu", "buex"}:
        fail("TextMate grammar must register both bu and buex")
    literal_scopes = {
        pattern.get("begin"): pattern.get("name")
        for pattern in grammar["repository"]["strings"]["patterns"]
    }
    if literal_scopes.get("\"") != "string.quoted.double.buchar":
        fail("TextMate grammar must classify double quotes as strings")
    if literal_scopes.get("'") != "constant.character.buchar":
        fail("TextMate grammar must classify single quotes as characters")

    manifest = json.loads(read(VSCODE_MANIFEST))
    extensions = manifest["contributes"]["languages"][0]["extensions"]
    if set(extensions) != {".bu", ".buex"}:
        fail("VS Code/VSCodium manifest must register .bu and .buex")
    if manifest.get("main") != "./extension.js":
        fail("BUCHAR VS Code package must load its plain extension.js adapter")
    if not (VSCODE_EXTENSION / "extension.js").is_file():
        fail("BUCHAR VS Code extension entry point is missing")

    package_icons = {
        "buchar": ROOT / "editors" / "vscode" / "buchar-language-bu" / "extension",
        "bucle": ROOT / "editors" / "vscode" / "bucle-grammar-bg" / "extension",
    }
    for name, extension_dir in package_icons.items():
        package_manifest = json.loads(read(extension_dir / "package.json"))
        if package_manifest.get("author") != PACKAGE_AUTHOR:
            fail(f"{name} VS Code package must name {PACKAGE_AUTHOR} as author")
        if package_manifest.get("publisher") != VSCODE_PUBLISHER:
            fail(f"{name} VS Code package must use the {VSCODE_PUBLISHER} publisher")
        icon = extension_dir / package_manifest.get("icon", "")
        canonical = ROOT / "graphics" / "web" / f"extension_icon_{name}_128.png"
        if not icon.is_file():
            fail(f"{name} VS Code package icon is missing")
        if icon.read_bytes() != canonical.read_bytes():
            fail(f"{name} VS Code package icon differs from the generated artwork")

    pulsar_manifest_path = ROOT / "editors" / "pulsar" / "language-buchar" / "package.json"
    pulsar_manifest = json.loads(read(pulsar_manifest_path))
    if pulsar_manifest.get("author") != PACKAGE_AUTHOR:
        fail(f"Pulsar package must name {PACKAGE_AUTHOR} as author")
    source = (pulsar_manifest_path.parent /
              pulsar_manifest["bucharGrammarSource"]).resolve()
    if source != TEXTMATE.resolve():
        fail("Pulsar manifest no longer names the shared TextMate grammar")

    notepad = ET.parse(ADAPTERS["Notepad++"]).getroot()
    user_lang = notepad.find("UserLang")
    if user_lang is None or set(user_lang.get("ext", "").split()) != {"bu", "buex"}:
        fail("Notepad++ UDL must register bu and buex")
    delimiters = user_lang.find("./KeywordLists/Keywords[@name='Delimiters']")
    expected_string_delimiters = ['00"', "01\\", '02"', "03'", "04\\", "05'"]
    if delimiters is None or (delimiters.text or "").split()[:6] != expected_string_delimiters:
        fail("Notepad++ string delimiters must use one backslash as their escape character")
    string_style = user_lang.find("./Styles/WordsStyle[@name='DELIMITERS1']")
    character_style = user_lang.find("./Styles/WordsStyle[@name='DELIMITERS2']")
    if (string_style is None or character_style is None or
            string_style.get("fgColor") == character_style.get("fgColor")):
        fail("Notepad++ must distinguish character literals from strings")

    ksyntax = ET.parse(ADAPTERS["KSyntaxHighlighting (Kate/Qt Creator)"]).getroot()
    if set(ksyntax.get("extensions", "").replace("*.", "").split(";")) != {"bu", "buex"}:
        fail("KSyntaxHighlighting definition must register *.bu and *.buex")
    if ksyntax.get("license") != "MIT":
        fail("new KSyntaxHighlighting definitions must declare the MIT license")
    if ksyntax.get("author") != PACKAGE_AUTHOR:
        fail(f"KSyntaxHighlighting definition must name {PACKAGE_AUTHOR} as author")
    if ksyntax.find(".//context[@name='Character']") is None:
        fail("KSyntaxHighlighting must define a character-literal context")


def validate_adapter_families() -> None:
    for adapter, path in ADAPTERS.items():
        source = read(path)
        for family, spelling in FAMILY_REPRESENTATIVES.items():
            if spelling not in source:
                fail(f"{adapter} omits the {family} representative {spelling!r}")
        if "@" not in source:
            fail(f"{adapter} omits the generic symbolic-operator sigil")

    ftdetect = read(ROOT / "editors" / "vim" / "buchar" / "ftdetect" / "buchar.vim")
    if "*.bu,*.buex" not in ftdetect:
        fail("Vim/Neovim file detection must register .bu and .buex")

    emacs = read(ADAPTERS["GNU Emacs"])
    if f";; Author: {PACKAGE_AUTHOR}" not in emacs:
        fail(f"GNU Emacs package must name {PACKAGE_AUTHOR} as author")
    for extension in (r"\\.bu\\'", r"\\.buex\\'"):
        if extension not in emacs:
            fail(f"GNU Emacs auto-mode-alist omits {extension}")


def validate_fixtures(bucle: str) -> None:
    fixture_text = "\n".join(read(path) for path in sorted(FIXTURES.glob("*")))
    for marker in FIXTURE_MARKERS:
        if marker not in fixture_text:
            fail(f"shared fixture corpus omits {marker!r}")

    fixtures = sorted(FIXTURES.glob("*.bu")) + sorted(FIXTURES.glob("*.buex"))
    if {path.suffix for path in fixtures} != {".bu", ".buex"}:
        fail("shared fixture corpus must contain both .bu and .buex")

    for fixture in fixtures:
        result = subprocess.run(
            [bucle, "parse", "--language", "buchar", "--mode", "hardcoded",
             "--print-ast=false", str(fixture)],
            cwd=ROOT,
            text=True,
            capture_output=True,
            check=False,
        )
        if result.returncode:
            fail(f"BUCHAR parser rejected {fixture.relative_to(ROOT)}:\n"
                 f"{result.stdout}{result.stderr}")


def validate_diagnostic_matcher(build: str) -> None:
    manifest = json.loads(read(VSCODE_MANIFEST))
    matchers = manifest.get("contributes", {}).get("problemMatchers", [])
    matcher = next((item for item in matchers
                    if item.get("name") == "buchar"), None)
    if matcher is None:
        fail("VS Code manifest does not contribute the $buchar problem matcher")
    pattern = matcher.get("pattern", {})
    captures = {
        "file": 1,
        "line": 2,
        "column": 3,
        "severity": 4,
        "code": 5,
        "message": 6,
    }
    for field, group in captures.items():
        if pattern.get(field) != group:
            fail(f"$buchar matcher must capture {field} in group {group}")
    try:
        diagnostic_re = re.compile(pattern["regexp"])
    except (KeyError, re.error) as exc:
        fail(f"$buchar matcher regexp is invalid: {exc}")

    executable_name = "buchar.exe" if sys.platform.startswith("win") else "buchar"
    compiler = bucle_locator.resolve_dir(build, ROOT) / executable_name
    if not compiler.is_file():
        fail(f"BUCHAR cut CLI is missing beside the selected bucle: {compiler}")

    # An uncoded diagnostic, and one carrying a stable code (BUCLE/DIAG-CODE-1).
    for case_name, code in DIAGNOSTIC_CASES:
        validate_diagnostic_case(compiler, diagnostic_re, captures,
                                 case_name, code)


def validate_diagnostic_case(compiler: pathlib.Path,
                             diagnostic_re: "re.Pattern[str]",
                             captures: dict, case_name: str,
                             code: "str | None") -> None:
    case = ROOT / "tests" / "buchar" / "cases" / "compile" / case_name
    source = (case / "main.bu").resolve()
    output_dir = ROOT / "out" / "tests" / "editors" / "diagnostic"
    result = subprocess.run(
        [str(compiler), "compile", "--emit", "ll", "-o", str(output_dir),
         str(source)],
        cwd=ROOT,
        text=True,
        capture_output=True,
        check=False,
    )
    if result.returncode == 0:
        fail(f"diagnostic fixture {case_name} unexpectedly compiled successfully")

    matches = [diagnostic_re.fullmatch(line)
               for line in (result.stdout + "\n" + result.stderr).splitlines()]
    matches = [match for match in matches if match]
    if len(matches) != 1:
        fail("$buchar matcher must capture exactly one compiler diagnostic; "
             f"captured {len(matches)}\n{result.stdout}{result.stderr}")
    actual = matches[0]

    golden_text = read(case / "expected.error.txt").replace("<repo>", str(ROOT))
    golden = next((diagnostic_re.fullmatch(line)
                   for line in golden_text.splitlines()
                   if diagnostic_re.fullmatch(line)), None)
    if golden is None:
        fail("$buchar matcher no longer captures the diagnostic golden")

    if pathlib.Path(actual.group(1)).resolve() != source:
        fail(f"$buchar captured the wrong file: {actual.group(1)!r}")
    for field in ("line", "column", "severity", "code", "message"):
        group = captures[field]
        if actual.group(group) != golden.group(group):
            fail(f"$buchar {field} capture differs from the golden: "
                 f"{actual.group(group)!r} != {golden.group(group)!r}")
    if actual.group(captures["code"]) != code:
        fail(f"$buchar captured code {actual.group(captures['code'])!r} "
             f"from {case_name}, expected {code!r}")
    if code is None:
        message = actual.group(captures["message"])
        if ":" not in message or not any(character.isdigit() for character in message):
            fail("diagnostic fixture must protect a message containing a colon and numbers")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--build", choices=bucle_locator.PRESETS, required=True)
    args = parser.parse_args()

    bucle = bucle_locator.resolve_or_exit(args.build, ROOT, announce=True)
    validate_json_and_xml()
    validate_adapter_families()
    validate_fixtures(bucle)
    validate_diagnostic_matcher(args.build)
    print("OK: BUCHAR editor adapters, fixtures, and diagnostic matcher")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
