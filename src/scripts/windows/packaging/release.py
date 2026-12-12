# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Cut one BUCHAR release from a finished build (BUCHAR/INSTALL-4 S7).

**Two products (CLI/BUCLE-LAB-5, DG-BUCLE-LAB-2-A as amended 2026-11-01).**
One build yields BUCHAR and bglab, each with its own image, archive, installer,
checksums and release record. Each runs the steps below in turn - BUCHAR's
image at `out/install/<version>-buchar/`, bglab's at
`out/install/<version>-bglab/` - and `--product` cuts one alone. The winget
manifest is BUCHAR's; bglab's record says it has none. Each product lists its
editor downloads: BUCHAR one per adapter, bglab its `.vsix` (DG-BGLAB-1-C).

The release sequence is six steps with an ordering that has already been got
wrong once, so it is one command rather than a comment describing one:

    stage    cmake --install <build> --prefix <image>, or one
             --component per bglab component (install_set.py)
    audit    tests/packaging/check_install_image.py --image <image>
             --product <product>
    package  cpack -D CPACK_BUCHAR_PRODUCT=<product>, which signs each
             payload in its own staging directory
             (cpack_sign_payload.cmake, DG-INSTALL-4-D) and Inno Setup signs
             the installer and its uninstaller
    verify   tests/packaging/check_signatures.py over the files that ship -
             the extracted archive and the installer's staged payload - and
             the installer itself
    editors  one download per editor adapter, from the image's editors/
             (editor_packages.py, DG-WEB-7-A)
    record   <name>-SHA256SUMS.txt and <name>-release.json, listing the
             archive, the installer and every editor download
    channel  the winget manifest, when --installer-url is given

**The checksums name what a reader downloads (DG-IP-5-B).** A GitHub release
carries both products' files flat, with both checksum files and both records,
so `<name>-SHA256SUMS.txt` names each file by its base name and
`sha256sum -c` passes in the folder the release is downloaded into. The record
keeps each editor download's folder, because files are found beside it by that
path. The installer's URL, which `--installer-url` gives the winget manifest,
follows the rule `web_export.py` states (DG-IP-5-C).

**The verify step checks what shipped, not what was staged.** CPack packages
its own re-install of the build tree, not `<image>`, and `OTHER/SIGN-1B`'s
sequence signed `<image>` and produced a signed installer over an unsigned
`buchar.exe`. Its gate passed, because it was pointed at `<image>`. Here the
signature check reads the archive's own contents and the directory ISCC
compiled from.

**The record says which tree the release came from (DG-INSTALL-4-C).** Both
release presets install to the same default prefix, so an image does not say
which one staged it, and a release cut from the wrong tree would not announce
itself. `--build` is therefore mandatory, like the harness's, and the release
record carries the preset, the commit, whether the worktree was clean, and the
trust level the signatures were checked at. A Dev release is allowed and is
labelled; nothing here decides that Stable is the only honest source.

**Publishable is a computed fact, never a flag (DG-SIGN-1-F).** The record is
publishable only when the signatures verified at `--trust release`, every step
passed, and the commit was clean. A development-signed release is a complete,
checked artefact set that says of itself, in the record and in the winget
directory's name, that it must not be published.

What this does not check: the uninstaller Inno generates exists only after an
install, so its signature is checked over an installed copy - the host lane of
`tests/packaging/check_sandbox_install.py --keep`, then `check_signatures.py`
over the prefix it leaves - and the record says so.

Run:

    python src/scripts/windows/packaging/release.py --build stable \\
        --trust development --subject "BUCHAR Development"
    python src/scripts/windows/packaging/release.py --build stable --trust none
    python src/scripts/windows/packaging/release.py --build stable \\
        --trust none --product bglab
    python src/scripts/windows/packaging/release.py --build stable \\
        --print-version

**`--print-version` is how a recipe learns the version (DG-INSTALL-9-B).**
The version names every folder and file this script, `web_export.py` and the
site import write, and since BUCHAR/INSTALL-9 its patch is the release number,
so it moves on its own. The flag prints what `CPackConfig.cmake` in the named
tree holds - the value every cut reads - and nothing else, so a recipe takes
`$v` from it before the cut rather than copying it from a printed header.
"""

from __future__ import annotations

from pathlib import Path, PurePosixPath
import argparse
import hashlib
import json
import re
import shutil
import subprocess
import sys
import time
import zipfile

sys.path.insert(0, str(Path(__file__).resolve().parent))
import editor_packages  # noqa: E402
import winget_manifest  # noqa: E402


ROOT = Path(__file__).resolve().parents[4]
# The inventory names each product's components (DG-BUCLE-LAB-5-A).
sys.path.insert(0, str(ROOT / "tests" / "packaging"))
import install_set  # noqa: E402
PRESETS = {
    "dev": "llvm-mingw-release-dev",
    "stable": "llvm-mingw-release-stable",
}


class Report:
    def __init__(self) -> None:
        self.checks = 0
        self.failures: list[str] = []
        self.skips: list[str] = []

    def ok(self, message: str) -> None:
        self.checks += 1
        print(f"[ok]   {message}")

    def fail(self, message: str) -> None:
        self.checks += 1
        self.failures.append(message)
        print(f"[FAIL] {message}")

    def skip(self, message: str) -> None:
        self.checks += 1
        self.skips.append(message)
        print(f"[skip] {message}")


def shown(path: Path) -> str:
    try:
        return str(path.relative_to(ROOT))
    except ValueError:
        return str(path)


def cpack_config(build: Path) -> dict[str, str]:
    """The `set(NAME "value")` lines of CPackConfig.cmake, as written."""
    config: dict[str, str] = {}
    text = (build / "CPackConfig.cmake").read_text(encoding="utf-8")
    for match in re.finditer(r'^set\((CPACK_\w+) "(.*)"\)$', text, re.M):
        config[match.group(1)] = match.group(2)
    return config


def git(*args: str) -> str:
    done = subprocess.run(["git", *args], cwd=ROOT, capture_output=True,
                          text=True, encoding="utf-8")
    if done.returncode != 0:
        raise RuntimeError(f"git {' '.join(args)}: {done.stderr.strip()}")
    return done.stdout.strip()


def snapshot_name(version: str, label: str) -> str:
    """`<version>-<yyyy>-<mm>-<dd>-<label>`, a kept copy beside `<version>`.

    The unlabelled name stays the default and the only one the checkers and
    the site import read (DG-INSTALL-4-C, DG-WEB-1-J). A snapshot is one the
    maintainer chose to keep, so it is named, never defaulted. An image folder
    puts its product after the version (`image_folder`).
    """
    if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]*", label):
        raise ValueError(f"--label {label!r}: use letters, digits, '.', '_' "
                         f"and '-', starting with a letter or digit")
    return f"{version}-{time.strftime('%Y-%m-%d')}-{label}"


def run(report: Report, label: str, command: list[str],
        cwd: Path = ROOT) -> bool:
    print(f"\n--- {label}: {' '.join(command)}", flush=True)
    done = subprocess.run(command, cwd=cwd)
    if done.returncode != 0:
        report.fail(f"{label}: exit {done.returncode}")
        return False
    report.ok(label)
    return True


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1 << 20), b""):
            digest.update(block)
    return digest.hexdigest()


def checksums(artefacts: list[dict]) -> str:
    """The text of `<name>-SHA256SUMS.txt`: one `sha256sum` line per artefact,
    each named by its base name (DG-IP-5-B).

    A GitHub release is flat, so an editor download listed as
    `editors/<file>` would fail `sha256sum -c` in the folder a reader
    downloads the release into. The record keeps the folder, because the
    record is what locates a file beside it.
    """
    return "".join(f"{a['sha256']}  {PurePosixPath(a['file']).name}\n"
                   for a in artefacts)


def verify(report: Report, label: str, trust: str, subject: str | None,
           thumbprint: str, manifest: Path, image: Path,
           installer: Path | None = None) -> None:
    command = [sys.executable,
               str(ROOT / "tests/packaging/check_signatures.py"),
               "--image", str(image), "--trust", trust,
               "--thumbprint", thumbprint,
               "--manifest", str(manifest)]
    if installer is not None:
        command += ["--installer", str(installer)]
    if subject:
        command += ["--subject", subject]
    run(report, label, command)


PRODUCT_NAMES = ("buchar", "bglab")


def image_folder(product: str, version: str, label: str | None) -> str:
    """`<version>-<product>`, or `<version>-<product>-<yyyy>-<mm>-<dd>-<label>`
    for a kept snapshot.

    Every product's image carries its name, so `out/install/` lists the two
    images of one version side by side (DG-BUCLE-LAB-5-A).
    """
    folder = f"{version}-{product}"
    return snapshot_name(folder, label) if label else folder


def package_name(product: str, config: dict[str, str]) -> str:
    """The archive's base name, as cpack_project_config.cmake derives it."""
    if product == "buchar":
        return config["CPACK_PACKAGE_FILE_NAME"]
    return f"{product}-{config['CPACK_PACKAGE_VERSION']}-win-x64"


def app_id(product: str, config: dict[str, str]) -> str:
    key = ("CPACK_INNOSETUP_DEFINE_BucharAppId" if product == "buchar"
           else "CPACK_BGLAB_APP_GUID")
    return config.get(key, "")


def prepare_image(image: Path, replace: bool) -> str | None:
    """Clear the way for `cmake --install`; an error message, or None."""
    if not (image.exists() and any(image.iterdir())):
        return None
    inside = any(root in image.parents
                 for root in (ROOT / "out", ROOT / "local"))
    if not replace:
        return (f"{shown(image)} already holds an image, and `cmake --install` "
                f"would leave its stale files in place; pass --replace-image "
                f"or choose another --prefix")
    if not inside:
        return (f"--replace-image removes directories under out/ or local/ "
                f"only, not {image}")
    shutil.rmtree(image)
    return None


def stage(report: Report, product: str, cmake: str, build: Path,
          image: Path) -> bool:
    """`cmake --install`: the whole default set, or bglab's components.

    The bglab components install EXCLUDE_FROM_ALL (install_set.py), so a plain
    install stages BUCHAR's image only and bglab's is named component by
    component. `cmake --install` takes one --component per run.
    """
    if product == "buchar":
        return run(report, "stage", [cmake, "--install", str(build),
                                     "--prefix", str(image)])
    names = install_set.components(product)
    for entry in names:
        if not run(report, f"stage {entry.name}",
                   [cmake, "--install", str(build), "--prefix", str(image),
                    "--component", entry.name]):
            return False
    return True


def cut(product: str, args: argparse.Namespace, config: dict[str, str],
        build: Path, image: Path, cmake: str, cpack: str, commit: str,
        dirty: bool, preset: str) -> int:
    """Stage, audit, package, verify and record one product."""
    version = config["CPACK_PACKAGE_VERSION"]
    name = package_name(product, config)
    package_dir = Path(config["CPACK_PACKAGE_DIRECTORY"])
    signed = bool(config.get("CPACK_BUCHAR_SIGN_THUMBPRINT"))
    started = time.time()

    print(f"\n=== {product}: {name}")
    print(f"image:    {shown(image)}")
    report = Report()

    if not stage(report, product, cmake, build, image):
        return 1
    if not run(report, "audit", [
            sys.executable, str(ROOT / "tests/packaging/check_install_image.py"),
            "--image", str(image), "--product", product]):
        return 1
    archive = package_dir / f"{name}.zip"
    installer = package_dir / f"{name}-setup.exe"
    # CPack copies a finished package into place only when it differs, and
    # ISCC's output is byte-identical across cuts of one commit, so a previous
    # cut's installer would keep its old mtime. Removing both first makes the
    # check below read what this run wrote.
    for artefact in (archive, installer):
        artefact.unlink(missing_ok=True)
    # DG-BUCLE-LAB-2-A as amended: one CPackConfig.cmake, the product chosen
    # here; cpack_project_config.cmake applies it to both generators.
    if not run(report, "package", [cpack, "--config",
                                   str(build / "CPackConfig.cmake"),
                                   "-D", f"CPACK_BUCHAR_PRODUCT={product}"],
               cwd=build):
        return 1

    for artefact in (archive, installer):
        if not artefact.is_file() or artefact.stat().st_mtime < started:
            report.fail(f"package: {shown(artefact)} was not produced by "
                        f"this run")
    if report.failures:
        return 1

    signature_records: list[str] = []
    if signed:
        extracted = package_dir / "_verify" / name
        if extracted.exists():
            shutil.rmtree(extracted)
        with zipfile.ZipFile(archive) as bundle:
            bundle.extractall(extracted.parent)
        inno_payload = (package_dir / "_CPack_Packages" / "win64"
                        / "INNOSETUP" / f"{name}-setup")
        zip_record = package_dir / f"{name}-signatures-zip.json"
        setup_record = package_dir / f"{name}-signatures-setup.json"
        thumbprint = config["CPACK_BUCHAR_SIGN_THUMBPRINT"]
        verify(report, "verify archive payload", args.trust, args.subject,
               thumbprint, zip_record, extracted)
        verify(report, "verify installer and its payload", args.trust,
               args.subject, thumbprint, setup_record, inno_payload,
               installer)
        signature_records = [zip_record.name, setup_record.name]
    else:
        report.skip("verify: the build is unsigned by configuration "
                    "(--trust none), so there is no signature to check - "
                    "and nothing produced here is publishable")

    # DG-WEB-7-A: the editor downloads sit with the record, so the one place
    # the website may take download data from lists them. They are made from
    # the image, which is what the installer ships, and compared with
    # editors/, because the .vsix and the Pulsar package are release inputs
    # that nothing rebuilds on its own. bglab's is its .vsix alone, in a
    # folder of its own (DG-BGLAB-1-C).
    editor_dir = package_dir / editor_packages.folder(product)
    print(f"\n--- editors: {shown(image / 'editors')} -> "
          f"{shown(editor_dir)}", flush=True)
    if editor_dir.exists():
        if not any(root in editor_dir.parents
                   for root in (ROOT / "out", ROOT / "local")):
            report.fail(f"editors: {shown(editor_dir)} exists outside "
                        f"out/ and local/, and is not removed here")
            return 1
        shutil.rmtree(editor_dir)
    try:
        editors = (editor_packages.build(image / "editors", editor_dir, version)
                   if product == "buchar" else
                   editor_packages.build_bglab(image / "editors", editor_dir))
    except editor_packages.PackageError as error:
        report.fail(f"editors: {error}")
        return 1
    stale = [difference for editor, path in editors
             for difference in editor_packages.differences(
                 path, version, editor, product)]
    if stale:
        report.fail(f"editors: {len(stale)} difference(s) from editors/, "
                    f"so a release input is stale; rebuild it "
                    f"(installer_from_scratch.md step 5): "
                    f"{'; '.join(stale[:5])}")
    else:
        report.ok(f"editors: {len(editors)} downloads, equal to editors/")

    artefacts = [
        {"kind": kind, "file": path.name, "bytes": path.stat().st_size,
         "sha256": sha256(path)}
        for kind, path in (("archive", archive), ("installer", installer))
    ]
    artefacts += [
        {"kind": editor_packages.KIND, "editor": editor,
         "file": f"{editor_packages.folder(product)}/{path.name}",
         "bytes": path.stat().st_size, "sha256": sha256(path)}
        for editor, path in editors
    ]
    unpublishable: list[str] = []
    if args.trust != "release":
        unpublishable.append(f"signatures checked at trust '{args.trust}', "
                             f"not 'release'")
    if dirty:
        unpublishable.append("the worktree was dirty, so the commit does not "
                             "identify the source")
    if report.failures:
        unpublishable.append(f"{len(report.failures)} step(s) failed")

    sums = package_dir / f"{name}-SHA256SUMS.txt"
    sums.write_text(checksums(artefacts), encoding="utf-8", newline="\n")
    record_path = package_dir / f"{name}-release.json"
    record = {
        "product": product,
        "version": version,
        "commit": commit,
        "worktree_dirty": dirty,
        "build": args.build,
        "preset": preset,
        "trust": args.trust,
        "expected_subject": args.subject,
        "publishable": not unpublishable,
        "unpublishable_because": unpublishable,
        "innosetup_app_id": app_id(product, config),
        "artefacts": artefacts,
        "signature_records": signature_records,
        "not_checked_here": [
            "the generated uninstaller, which exists only after an install: "
            "check_signatures.py over the prefix check_sandbox_install.py "
            "--host-lane --keep leaves",
        ],
    }
    record_path.write_text(json.dumps(record, indent=2) + "\n",
                           encoding="utf-8", newline="\n")
    report.ok(f"record: {shown(sums)}, {shown(record_path)}")

    if product != "buchar":
        report.skip(f"winget manifest: BUCHAR's only; {product} has no "
                    f"winget package")
    elif args.installer_url and not record["publishable"] \
            and not args.allow_unpublishable:
        report.skip("winget manifest: refused, because the record is not "
                    "publishable and a manifest carries no trust level; "
                    "--allow-unpublishable writes one under "
                    "winget-unpublishable/")
    elif args.installer_url:
        try:
            target = winget_manifest.write(
                record_path, args.installer_url,
                allow_unpublishable=args.allow_unpublishable)
        except winget_manifest.RefusedError as error:
            report.fail(f"winget manifest: {error}")
        else:
            report.ok(f"winget manifest: {shown(target)}")
            client = shutil.which("winget")
            if client is None:
                report.skip("winget validate: no winget client on this host")
            else:
                run(report, "winget validate",
                    [client, "validate", "--manifest", str(target)])
    else:
        report.skip("winget manifest: no --installer-url, so no manifest; "
                    "the URL follows web_export.py's rule (DG-IP-5-C)")

    print()
    print(checksums(artefacts), end="")
    print()
    verdict = "publishable" if record["publishable"] else \
        "NOT publishable: " + "; ".join(unpublishable)
    print(f"{product}: {report.checks} checks, {len(report.failures)} failed, "
          f"{len(report.skips)} skipped - {verdict}")
    return 1 if report.failures else 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--build", choices=sorted(PRESETS), required=True,
                        help="which release tree to cut from; recorded")
    parser.add_argument("--trust", choices=("release", "development", "none"),
                        help="the signature trust level to verify at; "
                             "'none' for a build configured without "
                             "BUCHAR_SIGN_THUMBPRINT (required to cut)")
    parser.add_argument("--print-version", action="store_true",
                        help="print the version the --build tree names its "
                             "images, packages and export with, and exit; "
                             "cuts nothing")
    parser.add_argument("--subject",
                        help="text every signer's subject must contain")
    parser.add_argument("--product", choices=PRODUCT_NAMES + ("all",),
                        default="all",
                        help="which product to cut (default all: BUCHAR, "
                             "then bglab)")
    parser.add_argument("--prefix", type=Path,
                        help="where to stage the image, with one --product "
                             "(default out/install/<version>-buchar, or "
                             "out/install/<version>-bglab for bglab)")
    parser.add_argument("--label",
                        help="stage a kept snapshot at out/install/"
                             "<version>-<product>-<yyyy>-<mm>-<dd>-<label> "
                             "instead")
    parser.add_argument("--replace-image", action="store_true",
                        help="remove an existing image at --prefix first; "
                             "refused outside out/ and local/")
    parser.add_argument("--installer-url",
                        help="the https:// URL the BUCHAR installer will be "
                             "published at, by web_export.py's DOWNLOAD_URL "
                             "rule; writes the winget manifest")
    parser.add_argument("--allow-unpublishable", action="store_true",
                        help="write the winget manifest even when the record "
                             "is not publishable, under winget-unpublishable/")
    args = parser.parse_args()

    preset = PRESETS[args.build]
    build = ROOT / "out" / "build" / f"{preset}-win"
    if not (build / "CPackConfig.cmake").is_file():
        print(f"error: {shown(build)} has no CPackConfig.cmake; configure "
              f"and build the {preset} preset first", file=sys.stderr)
        return 2
    config = cpack_config(build)
    version = config["CPACK_PACKAGE_VERSION"]
    if args.print_version:
        print(version)
        return 0
    if args.trust is None:
        parser.error("the following arguments are required to cut: --trust")
    package_dir = Path(config["CPACK_PACKAGE_DIRECTORY"])
    signed = bool(config.get("CPACK_BUCHAR_SIGN_THUMBPRINT"))
    products = (PRODUCT_NAMES if args.product == "all"
                else (args.product,))

    if signed and args.trust == "none":
        print(f"error: {preset} is configured to sign "
              f"(BUCHAR_SIGN_THUMBPRINT={config['CPACK_BUCHAR_SIGN_THUMBPRINT']});"
              f" name the trust level to verify at", file=sys.stderr)
        return 2
    if not signed and args.trust != "none":
        print(f"error: {preset} is configured without BUCHAR_SIGN_THUMBPRINT, "
              f"so nothing it packages is signed; reconfigure with one, or "
              f"pass --trust none for an unsigned release", file=sys.stderr)
        return 2

    if args.label and args.prefix:
        print("error: --label names the folder under out/install/; it cannot "
              "be combined with --prefix", file=sys.stderr)
        return 2
    if args.prefix and len(products) > 1:
        print("error: --prefix names one image; pass --product buchar or "
              "--product bglab with it", file=sys.stderr)
        return 2
    try:
        folders = {product: image_folder(product, version, args.label)
                   for product in products}
    except ValueError as error:
        print(f"error: {error}", file=sys.stderr)
        return 2
    images = {product: (args.prefix
                        or ROOT / "out" / "install"
                        / folders[product]).resolve()
              for product in products}
    for image in images.values():
        error = prepare_image(image, args.replace_image)
        if error:
            print(f"error: {error}", file=sys.stderr)
            return 2

    commit = git("rev-parse", "HEAD")
    dirty = bool(git("status", "--porcelain"))

    print(f"build:    {preset} ({shown(build)})")
    print(f"version:  {version}")
    print(f"commit:   {commit}{' (worktree dirty)' if dirty else ''}")
    print(f"trust:    {args.trust}")
    print(f"products: {', '.join(products)}")
    print(f"packages: {shown(package_dir)}")

    cmake = shutil.which("cmake") or "cmake"
    cpack = str(Path(cmake).with_name("cpack.exe")) \
        if Path(cmake).with_name("cpack.exe").is_file() else "cpack"

    failed = [product for product in products
              if cut(product, args, config, build, images[product], cmake,
                     cpack, commit, dirty, preset) != 0]
    print()
    if failed:
        print(f"FAIL: {', '.join(failed)}")
        return 1
    print(f"OK: {', '.join(products)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
