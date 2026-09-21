#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""GR-3 dedicated bootstrap scaffold regression checks."""

import hashlib
import json
import pathlib
import shutil
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve()
sys.path.insert(0, str(HERE.parent))

from harness_common import ROOT, find_bucle


BUCLE = find_bucle()
LANGUAGES = ("pascalli", "bubas", "buchar")
FIXTURE_LANG = "__gr3_bootstrap_fixture"
FIXTURE_STABLE_ROOT = ROOT / "languages" / FIXTURE_LANG
FIXTURE_GENERATED_ROOT = ROOT / "out" / "generated" / "languages" / FIXTURE_LANG
EXPECTED_BOOTSTRAP_FILES = 12


def run(args: list[str]) -> tuple[int, str, str]:
    completed = subprocess.run(args, cwd=ROOT, capture_output=True, text=True)
    return completed.returncode, completed.stdout, completed.stderr


def checked_rmtree(path: pathlib.Path) -> None:
    resolved = path.resolve()
    root = ROOT.resolve()
    if resolved == root or root not in resolved.parents:
        raise RuntimeError(f"refusing to remove path outside workspace: {resolved}")
    if path.exists():
        shutil.rmtree(path)


def hash_file(path: pathlib.Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def handwritten_hashes(lang: str) -> dict[str, str]:
    manifest = json.loads(
        (ROOT / "languages" / lang / "manifest.json").read_text(encoding="utf-8")
    )
    integration = manifest.get("integration", {})
    ownership = manifest.get("ownership", {}).get("handwritten", {})
    declared = integration.get("handwrittenSources", [])
    if manifest.get("schemaVersion") == 2:
        declared = (
            ownership.get("sources", [])
            + ownership.get("headers", [])
            + ownership.get("resources", [])
        )
    result: dict[str, str] = {}
    for rel in declared:
        path = ROOT / "languages" / lang / rel
        result[rel] = hash_file(path)
    return result


def validate_bootstrap_inventory(lang: str) -> list[str]:
    root = ROOT / "out" / "generated" / "languages" / lang / "bootstrap"
    path = root / "bootstrap_files.json"
    if not path.exists():
        return ["bootstrap_files.json is missing"]
    index = json.loads(path.read_text(encoding="utf-8"))
    errors: list[str] = []
    if index.get("schemaVersion") != 1:
        errors.append(f"unexpected schemaVersion: {index.get('schemaVersion')!r}")
    if index.get("language") != lang:
        errors.append(f"unexpected language: {index.get('language')!r}")
    entries = index.get("generated")
    if not isinstance(entries, list):
        return errors + ["generated is not an array"]
    if len(entries) != EXPECTED_BOOTSTRAP_FILES:
        errors.append(f"expected {EXPECTED_BOOTSTRAP_FILES} records, got {len(entries)}")

    seen_sources: set[str] = set()
    seen_destinations: set[str] = set()
    for number, entry in enumerate(entries):
        if not isinstance(entry, dict) or set(entry) != {"artifact", "src", "dst"}:
            errors.append(f"entry {number}: malformed fields")
            continue
        if entry["artifact"] != "bootstrap":
            errors.append(f"entry {number}: unexpected artifact {entry['artifact']!r}")
        src = ROOT / entry["src"]
        dst = ROOT / entry["dst"]
        try:
            src.resolve().relative_to(root.resolve())
        except ValueError:
            errors.append(f"entry {number}: source escaped bootstrap root")
        try:
            dst.resolve().relative_to((ROOT / "languages" / lang).resolve())
        except ValueError:
            errors.append(f"entry {number}: destination escaped language root")
        if not src.is_file():
            errors.append(f"entry {number}: missing source {entry['src']}")
        if entry["src"] in seen_sources:
            errors.append(f"entry {number}: duplicate source")
        if entry["dst"] in seen_destinations:
            errors.append(f"entry {number}: duplicate destination")
        seen_sources.add(entry["src"])
        seen_destinations.add(entry["dst"])
    return errors


def check_real_languages() -> bool:
    ok = True
    print("--- Real language bootstrap dry-run isolation ---")
    for lang in LANGUAGES:
        before = handwritten_hashes(lang)
        rc, out, err = run([BUCLE, "bootstrap", "--language", lang, "--dry-run", "--force"])
        after = handwritten_hashes(lang)
        errors = validate_bootstrap_inventory(lang)
        regular_index = json.loads(
            (
                ROOT / "out" / "generated" / "languages" / lang
                / "generated_files.json"
            ).read_text(encoding="utf-8")
        )
        if any("/bootstrap/" in entry["src"].replace("\\", "/")
               or "/init/scaffold/" in entry["src"].replace("\\", "/")
               for entry in regular_index.get("generated", [])):
            errors.append("ordinary generated_files.json contains bootstrap source")
        manifest = json.loads(
            (ROOT / "languages" / lang / "manifest.json").read_text(encoding="utf-8")
        )
        if "init-scaffold" in manifest.get("submit", {}).get("artifacts", {}):
            errors.append("manifest still exposes init-scaffold submit artifact")
        if rc != 0:
            errors.append(f"bootstrap dry-run failed rc={rc}: {err.strip()}")
        if "Dry run. 12 file(s) planned" not in out:
            errors.append("dry-run did not report twelve planned files")
        if before != after:
            errors.append("dry-run modified handwritten files")
        if errors:
            print(f"  [FAIL] {lang}:")
            for error in errors:
                print(f"    {error}")
            ok = False
        else:
            print(f"  [OK]   {lang}: dedicated 12-file dry-run inventory")
    return ok


def reset_fixture() -> None:
    checked_rmtree(FIXTURE_STABLE_ROOT)
    checked_rmtree(FIXTURE_GENERATED_ROOT)
    FIXTURE_STABLE_ROOT.mkdir(parents=True)
    (FIXTURE_STABLE_ROOT / "manifest.json").write_text(
        json.dumps(
            {
                "language": FIXTURE_LANG,
                "acronym": "Disposable GR-3 bootstrap fixture",
                "generator": {
                    "lexer": {"func": "makeFixtureLexerSpec", "ns": "fixture::lexer"},
                    "parser": {"class": "FixtureParser", "ns": "fixture::parser"},
                },
                "init": {"passAliases": {}, "defaultPassPlan": []},
                "scaffold": {"enabled": True},
                "bootstrap": {
                    "enabled": True,
                    "root": "out/generated/languages/${language}/bootstrap",
                    "policy": "create-if-absent",
                },
            },
            indent=2,
        )
        + "\n",
        encoding="utf-8",
    )


def fixture_hashes() -> dict[str, str]:
    result: dict[str, str] = {}
    for path in FIXTURE_STABLE_ROOT.rglob("*"):
        if path.is_file() and path.name != "manifest.json":
            result[path.relative_to(FIXTURE_STABLE_ROOT).as_posix()] = hash_file(path)
    return result


def check_fixture() -> bool:
    print("\n--- Disposable bootstrap create-if-absent fixture ---")
    reset_fixture()
    try:
        first_rc, first_out, first_err = run([BUCLE, "bootstrap", "--language", FIXTURE_LANG])
        first_hashes = fixture_hashes()
        second_rc, second_out, second_err = run([BUCLE, "bootstrap", "--language", FIXTURE_LANG])
        second_hashes = fixture_hashes()
        dry_rc, dry_out, dry_err = run(
            [BUCLE, "bootstrap", "--language", FIXTURE_LANG, "--dry-run", "--force"]
        )
        dry_hashes = fixture_hashes()
        errors = validate_bootstrap_inventory(FIXTURE_LANG)
        if first_rc != 0 or "12 file(s) copied, 0 existing file(s) skipped" not in first_out:
            errors.append(f"initial copy failed: rc={first_rc} {first_err.strip()}")
        if len(first_hashes) != EXPECTED_BOOTSTRAP_FILES:
            errors.append(f"initial copy created {len(first_hashes)} files")
        if second_rc != 0 or "0 file(s) copied, 12 existing file(s) skipped" not in second_out:
            errors.append(f"create-if-absent skip failed: rc={second_rc} {second_err.strip()}")
        if first_hashes != second_hashes:
            errors.append("second default bootstrap modified fixture files")
        if dry_rc != 0 or "Dry run. 12 file(s) planned" not in dry_out:
            errors.append(f"forced dry-run failed: rc={dry_rc} {dry_err.strip()}")
        if second_hashes != dry_hashes:
            errors.append("forced dry-run modified fixture files")
        if errors:
            for error in errors:
                print(f"  [FAIL] {error}")
            return False
        print("  [OK]   first copy, create-if-absent skip, and forced dry-run")
        return True
    finally:
        checked_rmtree(FIXTURE_STABLE_ROOT)
        checked_rmtree(FIXTURE_GENERATED_ROOT)


def main() -> int:
    ok = check_real_languages()
    ok = check_fixture() and ok
    print()
    if ok:
        print("OK")
        return 0
    print("FAIL")
    return 1


if __name__ == "__main__":
    sys.exit(main())
