#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit every language's diagnostic-code registry against the sources.

BUCLE/DIAG-CODE-1 added this. A semantic diagnostic may carry a stable code,
printed as `error[B0001]:`. Core carries the field and prints it but knows no
prefix and no number (AGENTS.md LA1); every code belongs to a language and is
listed in that language's registry:

    languages/<lang>/diagnostics/<lang>_diagnostics.json

A code names a page, so it must never change meaning. Nothing in the compiler
reads the registry, which is why this script exists: it is the only thing that
keeps the list and the call sites equal.

WHAT IS CHECKED

1. Shape. `language` names the directory, `registryVersion` is 1, `prefix` is
   one capital letter no other language uses, and every entry has a code of
   that prefix and four digits, unique, a non-empty `title`, a `status` of
   `active` or `retired`, a boolean `documented`, and optionally a non-empty
   `core_key` unique in the registry.
2. A code a language's sources use is listed in its registry - a string literal
   such as "B0001" in a source file under languages/<lang>/.
3. A retired code is used nowhere. It stays listed so it is never reissued.
4. An active code is emitted: its literal appears in the language's sources,
   so an index never documents a message nothing can print.
5. No language uses another language's code, and core (src/, include/) uses
   none at all.
6. A `core_key` is a key core emits - a string literal under src/compiler/ -
   and the language registers that exact pair: one line of its sources calls
   registerDiagnosticKeyCode with the key and the code. A registration the
   registry does not list as that code's `core_key` is refused too
   (DG-DIAG-CODE-D: the neutral key a core message carries is mapped by each
   language to its own code).
7. A code is `documented` exactly when its page has a master,
   docs/languages/<lang>/authoring/errors/<code>_master.md, and every such
   master names a code of the registry (DOCS/WEB-13). The renderer proves what
   a page shows; this rule keeps the set of pages and the registry equal, so
   the error index the renderer builds from the registry lists every page.
8. Every string literal in the sources of a language with a registry is ASCII
   (BUCHAR/8-3). A message reaches its golden byte for byte, a non-ASCII byte
   arrives there as mojibake, and an error page refuses to quote it. A line
   that is wholly a comment is not read.

Run it directly, with --list to print every registry, or with --self-test to
run the negative controls against a temporary tree:

    python tests/diagnostics/check_diagnostic_codes.py
    python tests/diagnostics/check_diagnostic_codes.py --list
    python tests/diagnostics/check_diagnostic_codes.py --self-test

Exit status is 0 when every registry passes and 1 otherwise. The Python
standard library is the only dependency, as everywhere else in tests/.
"""

import argparse
import json
import os
import re
import sys
import tempfile

REGISTRY_VERSION = 1
STATUSES = ("active", "retired")
SOURCE_SUFFIXES = (".c", ".cpp", ".h", ".hpp", ".inc", ".tpl")
CODE_LITERAL = re.compile(r'"([A-Z][0-9]{4})"')
STRING_LITERAL = re.compile(r'"((?:[^"\\\n]|\\.)*)"')
REGISTER_CALL = "registerDiagnosticKeyCode"
ERROR_MASTERS = "docs/languages/{lang}/authoring/errors"
MASTER_SUFFIX = "_master.md"
COMMENT_STARTS = ("//", "/*", "*")


def repository_root():
    """The tree this file belongs to, found from this file rather than from cwd."""
    return os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def source_files(top):
    for directory, subdirs, files in os.walk(top):
        subdirs.sort()
        for name in sorted(files):
            if name.endswith(SOURCE_SUFFIXES):
                yield os.path.join(directory, name)


def read_lines(path):
    with open(path, encoding="utf-8", errors="replace") as handle:
        return handle.read().splitlines()


def load_registries(root, errors):
    """Every languages/<lang>/diagnostics/<lang>_diagnostics.json, by language."""
    registries = {}
    languages = os.path.join(root, "languages")
    for lang in sorted(os.listdir(languages)):
        path = os.path.join(languages, lang, "diagnostics", lang + "_diagnostics.json")
        if not os.path.isfile(path):
            continue
        rel = os.path.relpath(path, root)
        try:
            with open(path, encoding="utf-8") as handle:
                data = json.load(handle)
        except (OSError, ValueError) as exc:
            errors.append(f"{rel}: not readable JSON: {exc}")
            continue
        registries[lang] = (rel, data)
    return registries


def check_shape(lang, rel, data, errors):
    """Rule 1. Returns {code: entry} for the entries that passed."""
    if not isinstance(data, dict):
        errors.append(f"{rel}: the registry must be a JSON object")
        return {}
    if data.get("language") != lang:
        errors.append(f"{rel}: `language` must be {lang!r}")
    if data.get("registryVersion") != REGISTRY_VERSION:
        errors.append(f"{rel}: `registryVersion` must be {REGISTRY_VERSION}")
    prefix = data.get("prefix")
    if not isinstance(prefix, str) or not re.fullmatch(r"[A-Z]", prefix):
        errors.append(f"{rel}: `prefix` must be one capital letter")
        return {}
    entries = data.get("codes")
    if not isinstance(entries, list):
        errors.append(f"{rel}: `codes` must be a list")
        return {}
    pattern = re.compile(re.escape(prefix) + r"[0-9]{4}")
    codes = {}
    keys = set()
    for index, entry in enumerate(entries):
        where = f"{rel}: codes[{index}]"
        if not isinstance(entry, dict):
            errors.append(f"{where}: an entry must be an object")
            continue
        code = entry.get("code")
        if not isinstance(code, str) or not pattern.fullmatch(code):
            errors.append(f"{where}: `code` must be {prefix} and four digits")
            continue
        where = f"{rel}: {code}"
        if code in codes:
            errors.append(f"{where}: listed twice")
            continue
        title = entry.get("title")
        if not isinstance(title, str) or not title.strip():
            errors.append(f"{where}: `title` must be a non-empty string")
        if entry.get("status") not in STATUSES:
            errors.append(f"{where}: `status` must be one of {', '.join(STATUSES)}")
        if not isinstance(entry.get("documented"), bool):
            errors.append(f"{where}: `documented` must be true or false")
        if "core_key" in entry:
            key = entry["core_key"]
            if not isinstance(key, str) or not key.strip():
                errors.append(f"{where}: `core_key` must be a non-empty string")
            elif key in keys:
                errors.append(f"{where}: `core_key` {key!r} is mapped twice")
            else:
                keys.add(key)
        codes[code] = entry
    return codes


def code_uses(top, prefixes, root):
    """{code: [rel:line, ...]} for every code literal of a registered prefix."""
    uses = {}
    for path in source_files(top):
        for number, line in enumerate(read_lines(path), 1):
            for code in CODE_LITERAL.findall(line):
                if code[0] in prefixes:
                    uses.setdefault(code, []).append(
                        f"{os.path.relpath(path, root)}:{number}")
    return uses


def string_literals(top):
    found = set()
    for path in source_files(top):
        for line in read_lines(path):
            found.update(STRING_LITERAL.findall(line))
    return found


def non_ascii_literals(top, root):
    """[(rel:line, literal)] for each non-ASCII string literal (rule 8)."""
    found = []
    for path in source_files(top):
        for number, line in enumerate(read_lines(path), 1):
            if line.lstrip().startswith(COMMENT_STARTS):
                continue
            for text in STRING_LITERAL.findall(line):
                if not text.isascii():
                    found.append((f"{os.path.relpath(path, root)}:{number}", text))
    return found


def key_registrations(top, root):
    """[(rel:line, literals)] for each line that registers a key's code."""
    found = []
    for path in source_files(top):
        for number, line in enumerate(read_lines(path), 1):
            if REGISTER_CALL in line and "(" in line:
                found.append((f"{os.path.relpath(path, root)}:{number}",
                              STRING_LITERAL.findall(line)))
    return found


def audit(root):
    errors = []
    registries = load_registries(root, errors)

    owner = {}
    shapes = {}
    for lang, (rel, data) in registries.items():
        shapes[lang] = check_shape(lang, rel, data, errors)
        prefix = data.get("prefix") if isinstance(data, dict) else None
        if isinstance(prefix, str) and re.fullmatch(r"[A-Z]", prefix):
            if prefix in owner:
                errors.append(f"{rel}: prefix {prefix!r} is already {owner[prefix]}'s")
            else:
                owner[prefix] = lang

    prefixes = set(owner)
    core_literals = string_literals(os.path.join(root, "src", "compiler"))

    # Rule 5, core half: core knows no code.
    for sub in ("src", "include"):
        for code, sites in sorted(code_uses(os.path.join(root, sub), prefixes, root).items()):
            errors.append(f"{sites[0]}: core uses the language code {code}")

    languages = os.path.join(root, "languages")
    for lang in sorted(os.listdir(languages)):
        top = os.path.join(languages, lang)
        if not os.path.isdir(top):
            continue
        uses = code_uses(top, prefixes, root)
        codes = shapes.get(lang, {})
        for code, sites in sorted(uses.items()):
            if owner.get(code[0]) != lang:
                errors.append(f"{sites[0]}: {lang} uses {owner[code[0]]}'s code {code}")
            elif code not in codes:
                errors.append(f"{sites[0]}: {code} is not in {registries[lang][0]}")
            elif codes[code].get("status") == "retired":
                errors.append(f"{sites[0]}: {code} is retired and must not be emitted")
        if lang not in registries:
            continue
        rel = registries[lang][0]
        for code, entry in sorted(codes.items()):
            if entry.get("status") == "active" and code not in uses:
                errors.append(f"{rel}: {code} is active but nothing emits it")

        # Rule 6.
        mapped = {entry["core_key"]: code for code, entry in codes.items()
                  if isinstance(entry.get("core_key"), str)}
        registered = {}
        for site, literals in key_registrations(top, root):
            pair = [text for text in literals if text != lang]
            if len(pair) != 2:
                errors.append(f"{site}: {REGISTER_CALL} must name its key and code "
                              "as literals on one line")
                continue
            key, code = pair
            registered[key] = code
            if mapped.get(key) != code:
                errors.append(f"{site}: {rel} does not list {code} with "
                              f"core_key {key!r}")
        for key, code in sorted(mapped.items()):
            if key not in core_literals:
                errors.append(f"{rel}: {code}'s core_key {key!r} is emitted by no "
                              "core site under src/compiler/")
            if registered.get(key) != code:
                errors.append(f"{rel}: {code}'s core_key {key!r} is not registered "
                              f"by {REGISTER_CALL} in languages/{lang}/")

        # Rule 8.
        for site, text in non_ascii_literals(top, root):
            errors.append(f"{site}: string literal {text!r} is not ASCII")

        # Rule 7.
        pages = error_page_masters(root, lang)
        for code, entry in sorted(codes.items()):
            if entry.get("documented") is True and code not in pages:
                errors.append(f"{rel}: {code} is documented but has no "
                              f"{ERROR_MASTERS.format(lang=lang)}/{code}_master.md")
            if entry.get("documented") is False and code in pages:
                errors.append(f"{pages[code]}: {code} has a page but {rel} does "
                              "not mark it documented")
        for code, page in sorted(pages.items()):
            if code not in codes:
                errors.append(f"{page}: {code} is not in {rel}")
    return registries, errors


def error_page_masters(root, lang):
    """{code: rel} for each error page master of a language (rule 7)."""
    top = os.path.join(root, *ERROR_MASTERS.format(lang=lang).split("/"))
    if not os.path.isdir(top):
        return {}
    return {name[:-len(MASTER_SUFFIX)]: os.path.relpath(os.path.join(top, name), root)
            for name in sorted(os.listdir(top)) if name.endswith(MASTER_SUFFIX)}


def list_registries(registries):
    for lang, (rel, data) in registries.items():
        print(f"{rel}  prefix {data.get('prefix')}")
        for entry in data.get("codes", []):
            key = f"  core_key {entry['core_key']}" if "core_key" in entry else ""
            print(f"  {entry.get('code')}  {entry.get('status'):<7}  "
                  f"{entry.get('title')}{key}")


def self_test():
    """Each rule must fire on a tree built to break it."""

    def tree(base, registry, lang_source="", core_source="", pages=()):
        os.makedirs(os.path.join(base, "languages", "demo", "diagnostics"))
        os.makedirs(os.path.join(base, "languages", "demo", "sem"))
        os.makedirs(os.path.join(base, "src", "compiler"))
        os.makedirs(os.path.join(base, "include"))
        with open(os.path.join(base, "languages", "demo", "diagnostics",
                               "demo_diagnostics.json"), "w", encoding="utf-8") as h:
            json.dump(registry, h)
        with open(os.path.join(base, "languages", "demo", "sem", "hooks.cpp"),
                  "w", encoding="utf-8") as h:
            h.write(lang_source)
        with open(os.path.join(base, "src", "compiler", "ops.cpp"),
                  "w", encoding="utf-8") as h:
            h.write(core_source)
        for code in pages:
            top = os.path.join(base, *ERROR_MASTERS.format(lang="demo").split("/"))
            os.makedirs(top, exist_ok=True)
            open(os.path.join(top, code + MASTER_SUFFIX), "w").close()

    def registry(*entries):
        return {"language": "demo", "registryVersion": 1, "prefix": "D",
                "codes": list(entries)}

    def entry(code, status="active", documented=False, **extra):
        return dict(code=code, title="t", status=status, documented=documented,
                    **extra)

    cases = [
        ("a passing tree", registry(entry("D0001")), 'emit("D0001");', "", None),
        ("an unlisted code", registry(), 'emit("D0007");', "", "is not in"),
        ("a retired code in use", registry(entry("D0001", "retired")),
         'emit("D0001");', "", "is retired"),
        ("an active code nothing emits", registry(entry("D0001")), "", "",
         "nothing emits it"),
        ("a malformed code", registry(entry("X1")), "", "", "four digits"),
        ("core using a code", registry(entry("D0001")), 'emit("D0001");',
         'emit("D0001");', "core uses"),
        ("a key core never emits",
         registry(entry("D0001", core_key="k.gone")),
         'registerDiagnosticKeyCode("demo", "k.gone", "D0001");', "",
         "emitted by no core site"),
        ("a key the language never registers",
         registry(entry("D0001", core_key="k.live")), 'emit("D0001");',
         'addKeyedDiagnostic(s, n, "k.live", "m");', "is not registered"),
        ("a registration the registry does not list",
         registry(entry("D0001")),
         'registerDiagnosticKeyCode("demo", "k.live", "D0001");',
         'addKeyedDiagnostic(s, n, "k.live", "m");', "does not list"),
        ("a passing core key",
         registry(entry("D0001", core_key="k.live")),
         'registerDiagnosticKeyCode("demo", "k.live", "D0001");',
         'addKeyedDiagnostic(s, n, "k.live", "m");', None),
        ("a documented code with no page",
         registry(entry("D0001", documented=True)), 'emit("D0001");', "",
         "is documented but has no"),
        ("a page for a code not marked documented",
         registry(entry("D0001")), 'emit("D0001");', "", "has a page but",
         ("D0001",)),
        ("a page for a code the registry lacks",
         registry(entry("D0001")), 'emit("D0001");', "", "D0002 is not in",
         ("D0002",)),
        ("a non-ASCII message",
         registry(entry("D0001")), 'emit("D0001", "a — b");', "",
         "is not ASCII"),
        ("a non-ASCII comment",
         registry(entry("D0001")), 'emit("D0001");\n// "a — b"\n', "",
         None),
        ("a passing documented code",
         registry(entry("D0001", documented=True)), 'emit("D0001");', "",
         None, ("D0001",)),
    ]
    failed = 0
    for name, reg, lang_source, core_source, expected, *pages in cases:
        with tempfile.TemporaryDirectory() as base:
            tree(base, reg, lang_source, core_source, pages[0] if pages else ())
            _, errors = audit(base)
        if expected is None:
            ok = not errors
        else:
            ok = any(expected in error for error in errors)
        print(f"  [{'OK' if ok else 'FAIL'}] {name}")
        if not ok:
            failed += 1
            for error in errors:
                print(f"         {error}")
    return failed


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--list", action="store_true",
                        help="print every registry's codes")
    parser.add_argument("--self-test", action="store_true",
                        help="run the negative controls against a temporary tree")
    args = parser.parse_args()

    if args.self_test:
        failed = self_test()
        print("OK: every rule fires" if not failed else f"FAIL: {failed} control(s)")
        return 1 if failed else 0

    registries, errors = audit(repository_root())
    if args.list:
        list_registries(registries)
    for error in errors:
        print(f"ERROR: {error}")
    if errors:
        return 1
    count = sum(len(data.get("codes", [])) for _, data in registries.values())
    print(f"OK: {len(registries)} registr{'y' if len(registries) == 1 else 'ies'}, "
          f"{count} code(s)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
