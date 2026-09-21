#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""GR-1 exact generated-output inventory regression check.

Runs two full manifest-enabled generations for each language and verifies:
  - byte-identical generated_files.json output across runs;
  - required schema and record fields;
  - unique sources and destinations;
  - every indexed source exists below the language generated root;
  - bootstrap scaffold paths are excluded;
  - a stale file left under a submit artifact directory is not indexed.
"""

import json
import pathlib
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve()
sys.path.insert(0, str(HERE.parent))

from harness_common import ROOT, find_bucle


BUCLE = find_bucle()
LANGUAGES = ("pascalli", "bubas", "buchar")
EXPECTED_ARTIFACTS = {
    "pascalli": {
        "ast", "cmake", "fmt", "lexer", "lowering",
        "parser", "sem", "tools",
    },
    "bubas": {
        "ast", "cmake", "fmt", "lexer", "lowering",
        "parser", "sem", "tools",
    },
    "buchar": {
        "ast", "cmake", "lexer", "lowering",
        "parser", "sem", "tools",
    },
}


def run(args: list[str]) -> tuple[int, str, str]:
    completed = subprocess.run(
        args,
        cwd=ROOT,
        capture_output=True,
        text=True,
    )
    return completed.returncode, completed.stdout, completed.stderr


def index_path(lang: str) -> pathlib.Path:
    return ROOT / "out" / "generated" / "languages" / lang / "generated_files.json"


def stale_path(lang: str) -> pathlib.Path:
    return (
        ROOT / "out" / "generated" / "languages" / lang
        / "tools" / lang / "gr1_stale_marker.cpp"
    )


def relative_to_root(path: pathlib.Path, root: pathlib.Path) -> bool:
    try:
        path.resolve().relative_to(root.resolve())
        return True
    except ValueError:
        return False


def validate_index(lang: str, stale: pathlib.Path) -> list[str]:
    path = index_path(lang)
    if not path.exists():
        return ["generated_files.json is missing"]

    index = json.loads(path.read_text(encoding="utf-8"))
    errors: list[str] = []
    if index.get("schemaVersion") != 1:
        errors.append(f"unexpected schemaVersion: {index.get('schemaVersion')!r}")
    if index.get("language") != lang:
        errors.append(f"unexpected language: {index.get('language')!r}")

    entries = index.get("generated")
    if not isinstance(entries, list):
        return errors + ["generated is not an array"]

    generated_root = ROOT / "out" / "generated" / "languages" / lang
    seen_sources: set[str] = set()
    seen_destinations: set[str] = set()
    artifacts: set[str] = set()
    stale_rel = stale.resolve().relative_to(ROOT.resolve()).as_posix()

    for number, entry in enumerate(entries):
        if not isinstance(entry, dict):
            errors.append(f"entry {number}: not an object")
            continue
        if set(entry) != {"artifact", "src", "dst"}:
            errors.append(f"entry {number}: unexpected fields {sorted(entry)}")
            continue
        if not all(isinstance(entry[key], str) for key in ("artifact", "src", "dst")):
            errors.append(f"entry {number}: fields must be strings")
            continue

        artifact = entry["artifact"]
        source = entry["src"]
        destination = entry["dst"]
        artifacts.add(artifact)

        if source in seen_sources:
            errors.append(f"duplicate source: {source}")
        seen_sources.add(source)
        if destination in seen_destinations:
            errors.append(f"duplicate destination: {destination}")
        seen_destinations.add(destination)

        source_path = ROOT / source
        if not source_path.is_file():
            errors.append(f"missing indexed source: {source}")
        elif not relative_to_root(source_path, generated_root):
            errors.append(f"indexed source escaped generated root: {source}")

        source_posix = pathlib.PurePosixPath(source.replace("\\", "/")).as_posix()
        if "/scaffold/" in f"/{source_posix}/":
            errors.append(f"bootstrap scaffold indexed: {source}")
        if source_posix == stale_rel:
            errors.append(f"stale file indexed: {source}")

    if artifacts != EXPECTED_ARTIFACTS[lang]:
        errors.append(
            f"artifact set mismatch: got {sorted(artifacts)}, "
            f"expected {sorted(EXPECTED_ARTIFACTS[lang])}"
        )
    return errors


def main() -> int:
    overall_ok = True
    print("--- GR-1 exact generated-output inventory ---")

    for lang in LANGUAGES:
        stale = stale_path(lang)
        stale.parent.mkdir(parents=True, exist_ok=True)
        stale.write_text("// stale file: must never be indexed\n", encoding="utf-8")
        try:
            rc, _out, err = run([BUCLE, "gen", "--language", lang])
            if rc != 0:
                print(f"  [FAIL] {lang}: first generation failed\n{err.rstrip()}")
                overall_ok = False
                continue
            first = index_path(lang).read_bytes()
            first_errors = validate_index(lang, stale)

            rc, _out, err = run([BUCLE, "gen", "--language", lang])
            if rc != 0:
                print(f"  [FAIL] {lang}: second generation failed\n{err.rstrip()}")
                overall_ok = False
                continue
            second = index_path(lang).read_bytes()
            second_errors = validate_index(lang, stale)

            errors = first_errors + second_errors
            if first != second:
                errors.append("generated_files.json changed between identical runs")

            if errors:
                print(f"  [FAIL] {lang}:")
                for error in errors:
                    print(f"    {error}")
                overall_ok = False
            else:
                count = len(json.loads(second.decode("utf-8"))["generated"])
                print(f"  [OK]   {lang}: {count} exact records, deterministic")
        finally:
            if stale.exists():
                stale.unlink()

    print()
    if overall_ok:
        print("OK")
        return 0
    print("FAIL")
    return 1


if __name__ == "__main__":
    sys.exit(main())
