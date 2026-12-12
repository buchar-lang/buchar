# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit a staged BUCHAR install image (BUCHAR/INSTALL-2 S3).

`cmake --install` produces the image; this decides whether it is one. Every
check here asks a question about the *image*, not about a build tree, because
the two differ in exactly the ways a release fails on: the image carries the
rendered documentation and the standard library, it is relocatable, and it
lands wherever the user's account name puts it.

What it asserts, and why each is separate:

1. **The image equals its declared set.** Every path
   `tests/packaging/install_set.py` names is present, and every path in the
   image is in `image_baseline_buchar.txt`. The baseline records paths and not
   hashes, so it moves when the release gains a file and stays still when a
   page's prose changes - which is what makes a diff in it worth reading.
2. **It relocates.** Copied elsewhere, with `PATH` cut to the two Windows
   system directories, it compiles and runs a standard-library-importing
   program. This is the claim `DG-INSTALL-1-B` rests on.
3. **It works from a non-ASCII install directory.** `DG-INSTALL-1-F`'s
   replacement obligation. The gate's premise was false and the property is
   now load-bearing for a release, and nothing asserted it *at the install
   layer*: `check_clean_machine.py` covers non-ASCII source and output paths
   and never covered the directory the compiler is installed in, which is how
   a false claim about it survived two phases that both read that file.
4. **It works read-only.** S0 proved the compiler "writes nothing beside
   itself" by comparing 47 files before and after. "Did not write" and
   "cannot write" are different statements, and a per-machine install would
   rest on the second. A directory whose ACL denies writes is that test.
5. **Its documentation resolves inside the image.** `check_rendered_image.py`
   against the staged `docs/`, where `docs/` and `examples/` are finally
   siblings - the layout the renderer's own `--stage` mode had to simulate.
6. **Its notices are complete**, its binaries **state no build path**, and it
   has a **hash manifest** for the download page.
7. **`buchar explain` prints every error page the image carries**
   (DOCS/WEB-13), run from the non-ASCII copy, so each page is found through
   the directory the executable sits in, wherever that is; and it refuses a
   code that has no page.
8. **`buchar examples` copies the examples the image carries**
   (BUCHAR/INSTALL-6), from the non-ASCII copy into a non-ASCII folder: the
   list is the image's, the copy is byte for byte and writable even where the
   source was read-only, a second copy refuses before writing and leaves the
   reader's edit, `--only` copies one example, and a folder inside the
   installed examples is refused.

**The bglab image (CLI/BUCLE-LAB-5, DG-BUCLE-LAB-5-A)** is audited the same
way with `--product bglab`: its own components and baseline, its probe the
image's own first starter grammar parsed to the tree its `results/` records,
its documentation set, and its notices. Points 7 and 8 are BUCHAR's alone.

This is not a second `check_clean_machine.py`. That gate answers for the fused
`bucle` CLI and drives it with `--language buchar --mode hardcoded`, a
spelling the shipped cut CLI does not have and must never have. Its scrubbing
rules are imported here rather than restated.

Run:

    python tests/packaging/check_install_image.py --image out/install/$v-buchar
    python tests/packaging/check_install_image.py --product bglab \
        --image out/install/$v-bglab
    ... --write-baseline    record the current path set as the baseline
    ... --keep              leave the relocated copies for inspection
"""

from pathlib import Path
import argparse
import hashlib
import os
import shutil
import stat
import subprocess
import sys
import tempfile


ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tests" / "packaging"))
sys.path.insert(0, str(ROOT / "tests" / "runtime"))
sys.path.insert(0, str(ROOT / "tests" / "docs"))

import install_set  # noqa: E402
import check_clean_machine as clean  # noqa: E402

OUT_ROOT = ROOT / "local" / "tmp" / "install_image"

# The product being audited, set once by main(): a key of install_set.PRODUCTS.
PRODUCT = "buchar"
PRODUCT_EXE = {"buchar": "buchar.exe", "bglab": "bglab.exe"}


def baseline() -> Path:
    return ROOT / "tests" / "packaging" / install_set.baseline_name(PRODUCT)

# The relocation targets. The first carries a space, the second the diacritics
# DG-INSTALL-1-F's replacement obligation names; they are separate directories
# for the reason check_clean_machine.py records - one defect should cost one
# failure, not nine.
RELOCATED = "installed image"
NON_ASCII = "Bučhár ěščř"
READ_ONLY = "read only image"

# A program that imports the standard library, so the check exercises the
# `<exe dir>/languages` lookup the image activates rather than only the
# compiler. Written into the work directory: an example under `examples/` is
# a reading copy and `check_examples.py` already runs those.
PROBE = """\
import physics.units.si_units;

using SI:

    let d: length = 3.0 in meter;
    let t: time = 1.5 in second;
    print("v =", d / t);
::
"""
PROBE_EXPECT = "v = 2 [meter*second^-1]"

# The bglab probe: a starter the image itself carries, parsed from its own
# directory, against the tree tests/bglab/check_starters.py keeps current in
# its results/. Taken from the copy, so it proves the image's starters and
# executable agree wherever the image lands.
BGLAB_STARTER = "examples/bglab/01_arithmetic"
BGLAB_GRAMMAR = "arithmetic.bg"
BGLAB_SOURCE = "input.txt"
BGLAB_EXPECT = "results/arithmetic.parse.txt"

# What a passing probe proved, for the report.
PROBE_PROVES = {
    "buchar": "compiles and runs a stdlib-importing program",
    "bglab": "parses its first starter grammar to the recorded tree",
}


class Report:
    def __init__(self) -> None:
        self.checks = 0
        self.failures: list[str] = []
        self.skips: list[str] = []

    def ok(self, message: str) -> None:
        self.checks += 1
        print(f"[ok] {message}")

    def fail(self, message: str) -> None:
        self.checks += 1
        self.failures.append(message)
        print(f"[FAIL] {message}")

    def skip(self, message: str) -> None:
        self.skips.append(message)
        print(f"[skip] {message}")


def image_files(image: Path) -> list[str]:
    """Every file in the image, as sorted POSIX paths relative to its root."""
    return sorted(p.relative_to(image).as_posix()
                  for p in image.rglob("*") if p.is_file())


def product_components() -> list:
    return install_set.components(PRODUCT)


# --- 1. The image equals its declared set -----------------------------------


def absent_conditionals(image: Path) -> list[install_set.Component]:
    """Conditional components the image carries nothing of.

    An external-solver adapter is opt-in at configure time, so an image built
    on a machine with no vendor SDK is a smaller release rather than a broken
    one. Absent *entirely* is that case; absent in part is not, and stays a
    failure.
    """
    present = set(image_files(image))
    return [entry for entry in product_components()
            if entry.conditional
            and not any(p in present for p in install_set.image_paths(entry))]


def check_declared_set(report: Report, image: Path,
                       skipped: list) -> None:
    present = set(image_files(image))
    skipped_names = {entry.name for entry in skipped}

    for entry in product_components():
        declared = install_set.image_paths(entry)
        if not declared:
            continue
        if entry.name in skipped_names:
            report.skip(
                f"{entry.name}: not in this image. The adapter is opt-in at "
                f"configure time, so a build with no vendor SDK named simply "
                f"does not carry it")
            continue
        absent = [p for p in declared if p not in present]
        if absent:
            report.fail(
                f"the '{entry.name}' component declares {len(absent)} "
                f"path(s) the image does not carry, first: {absent[0]}")
        else:
            report.ok(f"{entry.name}: all {len(declared)} declared paths "
                      f"are in the image")


def check_baseline(report: Report, image: Path, write: bool,
                   skipped: list) -> None:
    present = image_files(image)

    # A conditional component the image does not carry is not a difference
    # from the baseline - the baseline records the maximal release and this
    # build simply named no SDK. Its paths leave both sides of the comparison
    # so the rest of the image is still checked exactly.
    excused: set[str] = set()
    for entry in skipped:
        excused.update(install_set.image_paths(entry))

    path = baseline()
    if write:
        path.write_bytes(("\n".join(
            ["# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry",
             "# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception",
             "#",
             f"# The {'BUCHAR' if PRODUCT == 'buchar' else PRODUCT} install "
             f"image's path set "
             f"(BUCHAR/INSTALL-2 S3).",
             "#",
             "# Paths only, never hashes: this file moves when the release",
             "# gains or loses a file and stays still when a page's prose",
             "# changes, which is what makes a diff here worth reading. A",
             "# new line is a file joining the release, and it joins three",
             "# checks with it - a licence component group, a header",
             "# classification, and the manifest below.",
             "#",
             "# Rewrite with:",
             "#   python tests/packaging/check_install_image.py \\",
             f"#       --image <image> --write-baseline"
             f"{'' if PRODUCT == 'buchar' else ' --product ' + PRODUCT}",
             ""] + present) + "\n").encode("utf-8"))
        report.ok(f"baseline rewritten: {len(present)} paths")
        return

    if not path.is_file():
        report.fail(f"no baseline at {path.relative_to(ROOT)}; record one "
                    f"with --write-baseline after reviewing the image")
        return

    recorded = [line for line in
                path.read_text(encoding="utf-8").splitlines()
                if line and not line.startswith("#")]
    added = sorted(set(present) - set(recorded) - excused)
    removed = sorted(set(recorded) - set(present) - excused)
    if added or removed:
        detail = []
        for path in added[:10]:
            detail.append(f"    + {path}")
        for path in removed[:10]:
            detail.append(f"    - {path}")
        extra = len(added) + len(removed) - len(detail)
        if extra > 0:
            detail.append(f"    ... and {extra} more")
        report.fail(
            f"the image's path set differs from the baseline "
            f"({len(added)} added, {len(removed)} removed):\n"
            + "\n".join(detail)
            + "\n    Review the change, then re-record with "
              "--write-baseline.")
    else:
        report.ok(f"path set matches the baseline: {len(present)} files")


# --- 2-4. The image runs, relocated, non-ASCII, and read-only ---------------


def stage_copy(image: Path, name: str) -> Path:
    target = OUT_ROOT / name
    if target.exists():
        _force_writable(target)
        shutil.rmtree(target)
    shutil.copytree(image, target)
    return target


def _force_writable(path: Path) -> None:
    """Undo a previous run's read-only attributes so the copy can be removed."""
    for entry in path.rglob("*"):
        try:
            entry.chmod(0o700)
        except OSError:
            pass


def compile_and_run(exe: Path, work: Path, label: str) -> list[str]:
    """Compile the standard-library probe with `exe` and run what it emits."""
    work.mkdir(parents=True, exist_ok=True)
    source = work / "probe.bu"
    source.write_bytes(PROBE.encode("utf-8"))
    out_dir = work / "emit"

    env = clean.scrubbed_environment()
    try:
        code, out, err = clean.run(
            [exe, "compile", "--emit", "exe", "--output-dir", out_dir, source],
            env)
    except OSError as exc:
        # A denied ACE can stop CreateProcess itself, which is a result about
        # the ACL rather than about the compiler. It is reported, not raised:
        # one failing check should not end the audit.
        return [f"{label}: the compiler could not be started: {exc}"]
    if code != 0:
        return [f"{label}: 'buchar compile --emit exe' exited {code}: "
                f"{(err or out).strip()[:400]}"]

    program = out_dir / "probe.exe"
    if not program.is_file():
        return [f"{label}: --emit exe produced no probe.exe in {out_dir}"]

    code, out, err = clean.run([program], env, cwd=out_dir)
    if code != 0:
        return [f"{label}: the emitted program exited {code}: "
                f"{(err or out).strip()[:400]}"]
    if PROBE_EXPECT not in out:
        return [f"{label}: the emitted program printed {out.strip()!r}, "
                f"expected it to contain {PROBE_EXPECT!r}"]
    return []


def parse_starter(copy: Path, label: str) -> list[str]:
    """Parse the image's first starter with the image's bglab."""
    exe = copy / "bglab.exe"
    starter = copy / BGLAB_STARTER
    expected = starter / BGLAB_EXPECT
    if not expected.is_file():
        return [f"{label}: the image carries no {BGLAB_STARTER}/"
                f"{BGLAB_EXPECT} to compare with"]
    env = clean.scrubbed_environment()
    try:
        code, out, err = clean.run([exe, "parse", BGLAB_GRAMMAR, BGLAB_SOURCE],
                                   env, cwd=starter)
    except OSError as exc:
        return [f"{label}: bglab could not be started: {exc}"]
    if code != 0:
        return [f"{label}: 'bglab parse' exited {code}: "
                f"{(err or out).strip()[:400]}"]
    want = expected.read_text(encoding="utf-8").replace("\r\n", "\n")
    if out.replace("\r\n", "\n").rstrip() != want.rstrip():
        return [f"{label}: 'bglab parse {BGLAB_GRAMMAR} {BGLAB_SOURCE}' "
                f"printed a tree other than {BGLAB_EXPECT}"]
    return []


def probe(copy: Path, work: Path, label: str) -> list[str]:
    """The product's own use of a copied image."""
    if PRODUCT == "bglab":
        return parse_starter(copy, label)
    return compile_and_run(copy / "buchar.exe", work, label)


def check_relocated(report: Report, image: Path) -> Path:
    copy = stage_copy(image, RELOCATED)
    failures = probe(copy, OUT_ROOT / (RELOCATED + " work"),
                     "relocated image")
    for failure in failures:
        report.fail(failure)
    if not failures:
        report.ok(f"relocated: the image {PROBE_PROVES[PRODUCT]} from "
                  f"{RELOCATED!r} with PATH cut to the system directories")
    return copy


def check_non_ascii_install_dir(report: Report, image: Path) -> Path:
    """DG-INSTALL-1-F's replacement obligation."""
    copy = stage_copy(image, NON_ASCII)
    failures = probe(copy, OUT_ROOT / (NON_ASCII + " work"),
                     "non-ASCII install directory")
    for failure in failures:
        report.fail(failure)
    if not failures:
        report.ok(f"non-ASCII install directory: the image "
                  f"{PROBE_PROVES[PRODUCT]} from {NON_ASCII!r}")
    return copy


def page_body(text: str) -> str:
    """An error page as `explain` prints it: without its leading comments."""
    lines = text.replace("\r\n", "\n").split("\n")
    while lines and (not lines[0] or (lines[0].startswith("<!--")
                                      and lines[0].endswith("-->"))):
        lines.pop(0)
    return "\n".join(lines)


def check_explain(report: Report, copy: Path) -> None:
    """Every installed error page, printed by the command a message points to."""
    pages = sorted((copy / "docs" / "markdown" / "languages" / "buchar"
                    / "errors").glob("*.md"))
    if not pages:
        report.skip("buchar explain: the image carries no error pages "
                    "(BUCHAR_INSTALL_DOCS=OFF)")
        return
    env = clean.scrubbed_environment()
    exe = copy / "buchar.exe"
    failures = []
    for page in pages:
        # Lower case, as a reader may type it: the command takes either.
        code, out, err = clean.run([exe, "explain", page.stem.lower()], env)
        if (code != 0 or out.replace("\r\n", "\n")
                != page_body(page.read_text(encoding="utf-8"))):
            failures.append(f"'buchar explain {page.stem.lower()}' exited "
                            f"{code} and did not print {page.name}: "
                            f"{(err or out).strip()[:200]}")
    code, out, err = clean.run([exe, "explain", "Z9999"], env)
    if code != 1 or pages[0].stem not in err:
        failures.append(f"'buchar explain Z9999' exited {code} without naming "
                        f"the pages it has: {(err or out).strip()[:200]}")
    for failure in failures:
        report.fail(failure)
    if not failures:
        report.ok(f"buchar explain: prints each of {len(pages)} error pages "
                  f"from {NON_ASCII!r}, and refuses a code with none")


def tree_bytes(root: Path) -> dict[str, bytes]:
    return {path.relative_to(root).as_posix(): path.read_bytes()
            for path in sorted(root.rglob("*")) if path.is_file()}


def check_examples_command(report: Report, copy: Path) -> None:
    """`buchar examples` copies what the image carries, and nothing else
    (BUCHAR/INSTALL-6, DG-INSTALL-6-A)."""
    root = copy / "examples" / "buchar"
    if not root.is_dir():
        report.skip("buchar examples: the image carries no examples/buchar/")
        return
    bundles = sorted(f"{area.name}/{bundle.name}"
                     for area in root.iterdir() if area.is_dir()
                     for bundle in area.iterdir() if bundle.is_dir())
    env = clean.scrubbed_environment()
    exe = copy / "buchar.exe"
    work = OUT_ROOT / (NON_ASCII + " examples")
    work.mkdir(parents=True, exist_ok=True)
    failures = []

    code, out, err = clean.run([exe, "examples", "--list"], env)
    if code != 0 or out.split() != bundles:
        failures.append(f"'buchar examples --list' exited {code} and did not "
                        f"list the image's {len(bundles)} examples: "
                        f"{(err or out).strip()[:200]}")

    # An installed file may be read-only; its copy must not be.
    marked = next(path for path in sorted((root / bundles[0]).rglob("*"))
                  if path.is_file())
    os.chmod(marked, stat.S_IREAD)
    code, out, err = clean.run([exe, "examples"], env, cwd=work)
    target = work / "buchar-examples"
    if code != 0 or str(target) not in out:
        failures.append(f"'buchar examples' exited {code} without naming "
                        f"{target}: {(err or out).strip()[:200]}")
    elif tree_bytes(target) != tree_bytes(root):
        failures.append("'buchar examples' did not copy examples/buchar/ "
                        "byte for byte")
    elif not all(os.access(path, os.W_OK)
                 for path in target.rglob("*") if path.is_file()):
        failures.append("'buchar examples' left a read-only file in its copy")
    else:
        # A second run must refuse, and leave the reader's edit where it is.
        edited = target / marked.relative_to(root)
        edited.write_bytes(edited.read_bytes() + b"\n# edited\n")
        before = tree_bytes(target)
        code, out, err = clean.run([exe, "examples"], env, cwd=work)
        if code != 1 or bundles[0] not in err or tree_bytes(target) != before:
            failures.append(f"'buchar examples' over its own copy exited "
                            f"{code} or changed it: {(err or out).strip()[:200]}")
    os.chmod(marked, stat.S_IREAD | stat.S_IWRITE)

    one = work / "one example"
    code, out, err = clean.run([exe, "examples", one, "--only", bundles[-1]],
                               env)
    copied = sorted(f"{a.name}/{b.name}" for a in one.iterdir()
                    for b in a.iterdir()) if one.is_dir() else []
    if code != 0 or copied != [bundles[-1]]:
        failures.append(f"'buchar examples --only {bundles[-1]}' exited "
                        f"{code} and copied {copied}: "
                        f"{(err or out).strip()[:200]}")
    code, out, err = clean.run([exe, "examples", work / "none", "--only",
                                "no_such_area"], env)
    if code != 1 or (work / "none").exists():
        failures.append(f"'buchar examples --only no_such_area' exited {code}"
                        f" or wrote a folder")
    code, out, err = clean.run([exe, "examples"], env, cwd=root)
    if code != 1 or (root / "buchar-examples").exists():
        failures.append(f"'buchar examples' inside the installed examples "
                        f"exited {code} or wrote into them")

    for failure in failures:
        report.fail(failure)
    if not failures:
        report.ok(f"buchar examples: lists and copies the {len(bundles)} "
                  f"examples from {NON_ASCII!r}, writable, refuses to touch "
                  f"an existing one, copies one with --only")


def check_read_only(report: Report, image: Path) -> None:
    """S0 proved 'writes nothing beside itself'; this proves 'cannot write'."""
    copy = stage_copy(image, READ_ONLY)

    # icacls denies write to the current user for the whole tree. An ACL is
    # the only form of this test that means anything on Windows: the read-only
    # file attribute is advisory and a process that clears it still writes.
    #
    # The rights are named one by one rather than as icacls's `(W)`, and the
    # difference is not cosmetic. `W` is FILE_GENERIC_WRITE, whose mapping
    # includes SYNCHRONIZE - and a deny on SYNCHRONIZE stops CreateProcess
    # opening the executable at all, so the check failed with "access denied"
    # before the compiler ran and would have read as a defect in the image.
    # WD/AD are the two that matter here: no new file, no new directory.
    account = os.environ.get("USERNAME") or os.environ.get("USER") or ""
    if not account:
        report.skip("read-only image: no USERNAME in the environment to deny")
        return
    denied = subprocess.run(
        ["icacls", str(copy), "/deny", f"{account}:(OI)(CI)(WD,AD,WEA,WA)",
         "/T", "/C"],
        capture_output=True)
    if denied.returncode != 0:
        report.skip("read-only image: icacls could not deny writes "
                    f"({denied.stderr.decode('utf-8', 'replace').strip()[:200]})")
        _release_deny(copy, account)
        return

    try:
        witness = copy / "write_probe.tmp"
        try:
            witness.write_bytes(b"x")
            witness.unlink()
            report.skip("read-only image: the deny ACE did not take effect "
                        "(an administrator account ignores it)")
            return
        except OSError:
            pass

        failures = probe(copy, OUT_ROOT / (READ_ONLY + " work"),
                         "read-only image")
        for failure in failures:
            report.fail(failure)
        if not failures:
            report.ok(f"read-only image: the image {PROBE_PROVES[PRODUCT]} "
                      f"with its own directory denied for writing")
    finally:
        _release_deny(copy, account)


def _release_deny(path: Path, account: str) -> None:
    subprocess.run(["icacls", str(path), "/remove:d", account, "/T", "/C"],
                   capture_output=True)


# --- 5-6. The corpus, the notices, the build paths, the manifest ------------


def run_gate(report: Report, label: str, command: list) -> None:
    done = subprocess.run([str(c) for c in command], capture_output=True,
                          cwd=str(ROOT))
    text = (done.stdout + done.stderr).decode("utf-8", errors="replace")
    if done.returncode != 0:
        tail = "\n".join(text.strip().splitlines()[-12:])
        report.fail(f"{label} failed (exit {done.returncode}):\n{tail}")
    else:
        last = [line for line in text.strip().splitlines() if line.strip()]
        report.ok(f"{label}: {last[-1] if last else 'passed'}")


def check_documentation(report: Report, image: Path) -> None:
    docs = image / "docs"
    if not docs.is_dir():
        report.skip("documentation closure: the image carries no docs/ "
                    "(BUCHAR_INSTALL_DOCS=OFF)")
        return
    run_gate(report, "documentation link closure",
             [sys.executable, ROOT / "tests" / "docs" / "check_rendered_image.py",
              "--root", docs, "--product", PRODUCT])


def check_notices(report: Report, image: Path) -> None:
    run_gate(report, "licence notices",
             [sys.executable,
              ROOT / "tests" / "runtime" / "check_license_notices.py",
              "--image", image, "--product", PRODUCT])


def check_build_paths(report: Report, image: Path) -> None:
    run_gate(report, "no build path in a shipped binary",
             [sys.executable,
              ROOT / "tests" / "runtime" / "check_reproducible_paths.py",
              "--image", image])


def write_manifest(report: Report, image: Path, manifest: Path) -> None:
    lines = []
    for rel in image_files(image):
        digest = hashlib.sha256((image / rel).read_bytes()).hexdigest()
        lines.append(f"{digest}  {rel}")
    manifest.parent.mkdir(parents=True, exist_ok=True)
    manifest.write_bytes(("\n".join(lines) + "\n").encode("utf-8"))
    try:
        shown = manifest.relative_to(ROOT)
    except ValueError:
        shown = manifest
    report.ok(f"hash manifest: {len(lines)} files -> {shown}")


# --- Driver -----------------------------------------------------------------


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--image", type=Path, required=True,
                        help="the staged image, as cmake --install wrote it")
    parser.add_argument("--manifest", type=Path,
                        help="where to write the hash manifest")
    parser.add_argument("--write-baseline", action="store_true",
                        help="record the current path set as the baseline")
    parser.add_argument("--keep", action="store_true",
                        help="leave the relocated copies under local/tmp/")
    parser.add_argument("--product", choices=sorted(install_set.PRODUCTS),
                        default="buchar",
                        help="which product's image this is (default buchar)")
    args = parser.parse_args()

    global PRODUCT
    PRODUCT = args.product
    image = args.image.resolve()
    exe = PRODUCT_EXE[PRODUCT]
    if not (image / exe).is_file():
        print(f"error: {image} holds no {exe}; it is not a {PRODUCT} install "
              f"image", file=sys.stderr)
        return 2

    manifest = (args.manifest.resolve() if args.manifest
                else image.parent / f"{image.name}.manifest.sha256")

    # A previous --keep run's copies steer this one, and a stale read-only
    # tree cannot even be replaced, so the work root is cleared first.
    if OUT_ROOT.exists():
        _force_writable(OUT_ROOT)
        shutil.rmtree(OUT_ROOT, ignore_errors=True)
    OUT_ROOT.mkdir(parents=True, exist_ok=True)

    print(f"image:    {image}")
    print(f"product:  {PRODUCT}")
    print(f"files:    {len(image_files(image))}")
    print()

    report = Report()
    skipped = absent_conditionals(image)
    check_declared_set(report, image, skipped)
    check_baseline(report, image, args.write_baseline, skipped)
    check_relocated(report, image)
    non_ascii = check_non_ascii_install_dir(report, image)
    if PRODUCT == "buchar":
        check_explain(report, non_ascii)
        check_examples_command(report, non_ascii)
    check_read_only(report, image)
    check_documentation(report, image)
    check_notices(report, image)
    check_build_paths(report, image)
    write_manifest(report, image, manifest)

    if not args.keep:
        _force_writable(OUT_ROOT)
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    print()
    for skipped in report.skips:
        print(f"SKIP: {skipped}")
    if report.failures:
        print(f"\nFAIL: {len(report.failures)} of {report.checks} checks")
        for failure in report.failures:
            print("  - " + failure)
        return 1
    print(f"OK: {report.checks} checks over the installed image")
    return 0


if __name__ == "__main__":
    sys.exit(main())
