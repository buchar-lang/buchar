# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The install image, as data (BUCHAR/INSTALL-2 S2, DG-INSTALL-2-A).

What a BUCHAR installation contains, where each piece comes from, where it
lands, and why it is there. This module is canonical input: CMake derives its
`install()` rules from it at configure time, and
`tests/packaging/check_install_image.py` audits a staged image against it.

**Why an authored inventory rather than `install()` rules alone.** Before this
phase the image's contents were stated in five places - two literal lists in
`CMakeLists.txt`, one Python module, one PowerShell script, and, for the
standard library, nowhere at all. The consequence was measured rather than
feared: `DG-INSTALL-1-H` recorded 18 standard-library modules, the tree holds
22, and the four that joined - `io/plot/canvas.bu`, `film.bu`, `pdf.bu` and
`serve.bu`, the last of which opens a loopback listener - would have reached a
release under an `install(DIRECTORY)` rule with nobody having decided. The
inventory exists so that adding a file to the image is a line somebody writes.

**What an entry here decides, and what it does not.** This module decides
membership only where no other authority already holds it, and it says which
authority holds each component in `Component.authority`:

* `inventory` - enumerated here, module by module, with a reason each. Only
  the standard library, which had no statement anywhere before.
* `cmake` - `_MG_SYSROOT_FILES` and `_BUCLE_LICENCE_FILES` in `CMakeLists.txt`.
  Both are already literal lists and both are already audited by
  `tests/runtime/check_license_notices.py`; restating them here would be the
  second copy `DG-HELP-1-J` exists to remove.
* `shipped_docs` - `tests/docs/shipped_docs.py`, `DG-INSTALL-1-H`'s executable
  form, imported below rather than restated.
* `target` / `script` - a single artefact named by the build or by
  `build_vsix.ps1`.

**Two products, one inventory (CLI/BUCLE-LAB-5, DG-BUCLE-LAB-5-A).** Each
component names the product whose image carries it: `buchar`, the compiler, or
`bglab`, the grammar lab. One build installs both, and the generated rules mark
every `bglab` component `EXCLUDE_FROM_ALL`, so a plain `cmake --install` stages
exactly the BUCHAR image, as it did before the second product existed. The
`bglab` image is staged with one `--component` per member of
`BGLAB_IMAGE_COMPONENTS`, which is what `release.py` does.

Delegating membership does not cost the overview anything, because the audit
walks the staged image and compares it to `tests/packaging/image_baseline_buchar.txt`
- a sorted path list, no hashes, so it churns when the image gains a file and
not when a page's prose changes. Every component's growth is a reviewable diff
there whatever its authority.

**One trap this module exists not to repeat.** `shipped_docs.example_sources()
` returns `*.bu` only, which is right for its four consumers - they resolve
documentation links - and wrong for an install rule. The `pde` examples read a
`configs/*.txt` per run and `basic/02_read_and_answer` reads `stdin.txt`, so a
`docs`-shaped rule over that function would have shipped eleven examples that
cannot run. The `examples` component installs whole bundle directories for
that reason; `examples/buchar/README.md` sits above them and is excluded by
construction, which is what `DG-INSTALL-1-H` asks for.

Run:

    python tests/packaging/install_set.py                    # the overview
    python tests/packaging/install_set.py --inventory        # per-file detail
    python tests/packaging/install_set.py --list             # image paths
    python tests/packaging/install_set.py --product bglab    # the bglab image
    python tests/packaging/install_set.py --cmake <file>     # the install rules
"""

from __future__ import annotations

from dataclasses import dataclass, field
from pathlib import Path
import argparse
import json
import sys


ROOT = Path(__file__).resolve().parents[2]

# `shipped_docs` is DG-INSTALL-1-H's executable form and the authority for two
# of the components below. It is imported, never mirrored.
sys.path.insert(0, str(ROOT / "tests" / "docs"))
import shipped_docs  # noqa: E402


# --- Source roots -----------------------------------------------------------
#
# A component's members are relative to one of four roots, and the root is what
# decides whether a missing input is a defect in this tree, an unbuilt target,
# or an unrun release step. The CMake spelling is what the generated rules use.

ROOTS = {
    "repo":   ("${CMAKE_SOURCE_DIR}", ROOT),
    "stage":  ("${BUCHAR_IMAGE_STAGE_DIR}", None),
    "out":    ("${CMAKE_SOURCE_DIR}/out", ROOT / "out"),
    "target": ("", None),
    # The build tree's own root, for an artefact a custom command writes
    # outside bin/. Only the provider adapters are there.
    "build":  ("${CMAKE_BINARY_DIR}", None),
}


@dataclass(frozen=True)
class Member:
    """One file the image carries, and why.

    `root` overrides the component's own, for the case where one group of
    files has two origins. The `editors` component is that case: four
    adapters are copied from the repository and Pulsar's is assembled by a
    build script, and they belong in one component because a reader looking
    for editor support should find one place rather than two.
    """

    path: str      # relative to <root>/<component source>
    reason: str
    root: str = ""  # a key of ROOTS; empty means the component's own


@dataclass(frozen=True)
class Component:
    """One installable group. The name is the CMake/CPack component name."""

    name: str
    title: str              # the installer's one-line label
    destination: str        # relative to the image root; "." is beside the exe
    reason: str             # why a release carries this at all
    authority: str          # inventory | cmake | shipped_docs | target | script
    root: str               # a key of ROOTS
    kind: str               # files | directory | directories | target
    source: str = ""        # the directory or target the members are under
    members: tuple[Member, ...] = ()
    subdirs: tuple[str, ...] = ()    # for kind == "directories"
    required: bool = True            # may the image be staged without it?
    installer_optional: bool = False  # may the user clear it at install time?
    produced_by: str = ""            # the command that makes a missing source
    # The one input whose absence the install-time guard tests, when that is
    # not the component's whole source directory. Repository-relative.
    guard: str = ""
    # A CMake target that must exist for this component to install anything.
    # An opt-in external adapter is built only when its SDK root is named, and
    # a release built without one is a smaller image rather than a broken one,
    # so the rules skip the component instead of failing.
    target_guard: str = ""
    # True when the component may legitimately be absent from an image. The
    # audit then reports its absence as a skip and leaves its paths out of the
    # baseline comparison, rather than reading an SDK nobody installed as a
    # defect in the release.
    conditional: bool = False
    # The product whose image carries it, a key of PRODUCTS.
    product: str = "buchar"


# --- The standard library ---------------------------------------------------
#
# Enumerated, one line per module, because this is the component that had no
# statement anywhere and grew by four modules between the gate and this phase.
# A module joins the release by joining this tuple.

STDLIB = (
    Member("math/linalg.bu",
           "dense vector and matrix helpers; reference/linear_algebra.md"),
    Member("math/sparse.bu",
           "iterative solvers for sparse systems; reference/linear_algebra.md"),
    Member("pde/fdm.bu",
           "finite-difference solvers; reference/finite_differences.md"),
    Member("pde/fve.bu",
           "finite-volume-element solvers; "
           "reference/finite_volume_elements.md"),
    Member("io/plot/canvas.bu",
           "the device-space display list both writers share"),
    Member("io/plot/svg.bu",
           "the SVG writer over the shared display list"),
    Member("io/plot/pdf.bu",
           "the PDF writer over the shared display list"),
    Member("io/plot/listplot.bu",
           "a customised 1-D plot of computed data, in SVG or PDF"),
    Member("io/plot/film.bu",
           "a run of frames as one self-contained page"),
    Member("io/plot/serve.bu",
           "a running solve answers a browser over loopback. It ships because "
           "examples/buchar/pde/11 demonstrates it and the module is "
           "read-only GET over the loopback interface behind a per-run token"),
    Member("io/text/format.bu",
           "numbers in a fixed shape and text padded to a column; the PDE "
           "examples print their tables through it"),
    Member("physics/units/si_units.bu",
           "the SI base and derived units; the unit system the guide uses"),
    Member("physics/units/si_prefixes.bu",
           "the SI prefixes, separated so a program can take units without"),
    Member("physics/units/cgs_units.bu", "the CGS unit system"),
    Member("physics/units/gaussian_cgs_units.bu",
           "the Gaussian-CGS electromagnetic unit system"),
    Member("physics/units/abs_fps_units.bu",
           "the absolute foot-pound-second unit system"),
    Member("physics/units/grav_fps_units.bu",
           "the gravitational foot-pound-second unit system"),
    Member("physics/units/conv/cgs_si_conv.bu", "CGS to SI conversions"),
    Member("physics/units/conv/gaussian_cgs_si_conv.bu",
           "Gaussian-CGS to SI conversions"),
    Member("physics/units/conv/abs_fps_si_conv.bu",
           "absolute FPS to SI conversions"),
    Member("physics/units/conv/grav_fps_si_conv.bu",
           "gravitational FPS to SI conversions"),
    Member("physics/units/conv/cgs_abs_fps_conv.bu",
           "CGS to absolute FPS conversions"),
    Member("physics/units/conv/cgs_grav_fps_conv.bu",
           "CGS to gravitational FPS conversions"),
    Member("physics/units/conv/abs_fps_grav_fps_conv.bu",
           "absolute FPS to gravitational FPS conversions"),
)


# --- The editor adapters ----------------------------------------------------
#
# DG-EDITORS-A resolved to hand-author one native adapter per editor and check
# them all against the shared fixtures in `editors/buchar/fixtures/`. Five of
# them landed between 2026-09-21 and -24, and `DG-INSTALL-1-J` - written on
# -24 and refined on -25 - describes a tree in which they do not exist: "the
# other editor packages serve grammar authors ... `editors/notepadpp` [
# highlights] `.bg` grammar files". That directory holds two files and one
# of them is a BUCHAR adapter. The gate was amended on 2026-09-27; this is
# what the amendment ships.
#
# Not here, and deliberately: `editors/vscode/bucle-grammar-bg` and
# `editors/notepadpp/bg-notepadpp-udl.xml` highlight `.bg`, which a
# programmer-physicist never opens, and `editors/buchar/fixtures/` is the test
# corpus the adapters are checked against rather than anything a reader
# installs.

EDITORS = (
    Member("LICENSE",
           "the MIT grant for this directory; NOTICE names it by this path"),

    Member("vim/buchar/syntax/buchar.vim", "Vim and Neovim highlighting"),
    Member("vim/buchar/indent/buchar.vim", "indentation for ':' / '::' blocks"),
    Member("vim/buchar/ftdetect/buchar.vim", "'.bu' and '.buex' detection"),
    Member("vim/buchar/ftplugin/buchar.vim", "per-buffer comment and fold setup"),
    Member("vim/buchar/compiler/buchar.vim",
           "':make' over the shipped CLI, with the diagnostic errorformat"),
    Member("vim/buchar/README.md", "where the runtime tree goes"),
    Member("vim/buchar/LICENSE", "MIT, per file, as the package carries it"),

    Member("emacs/buchar-mode.el",
           "Font Lock, indentation and Compilation-mode diagnostics. The "
           "source is shipped rather than the byte-compiled form: its own "
           "README calls compilation optional, and a .elc is tied to the "
           "Emacs that produced it"),
    Member("emacs/README.md", "how to put it on load-path"),

    Member("ksyntaxhighlighting/buchar.xml",
           "Kate, KWrite and Qt Creator share one KSyntaxHighlighting file"),

    Member("notepadpp/buchar-notepadpp-udl.xml",
           "the Notepad++ user-defined language. Its sibling in that "
           "directory is the BG one and does not ship"),

    # Assembled rather than copied: package.json carries a
    # `bucharGrammarSource` pointing at the VS Code TextMate grammar, and
    # build_package.ps1 copies it into grammars/ so the two consumers cannot
    # diverge. The repository tree alone has no grammar at all, so shipping it
    # would ship a package that highlights nothing.
    Member("pulsar/language-buchar/package.json",
           "the Pulsar package manifest", root="out"),
    Member("pulsar/language-buchar/grammars/buchar.json",
           "the TextMate grammar, copied from the VS Code package at build",
           root="out"),
    Member("pulsar/language-buchar/README.md",
           "'pulsar -p link' from the package directory", root="out"),
    Member("pulsar/language-buchar/LICENSE", "MIT", root="out"),
)


# --- The components ---------------------------------------------------------
#
# Order is the order a reader meets them, which is also the order the overview
# and the installer's component page use.

COMPONENTS = (
    Component(
        name="compiler",
        title="BUCHAR compiler",
        destination=".",
        reason="DG-INSTALL-1-A: the cut CLI alone. A programmer-physicist has "
               "no use for bucle.exe's generation, submission and "
               "dynamic-pipeline surface",
        authority="target",
        root="target",
        kind="target",
        source="buchar",
        required=True,
    ),
    Component(
        name="sysroot",
        title="Target sysroot (required to emit executables)",
        destination="lib",
        reason="DG-TC-C: pipeline.cpp locates it at <exe dir>/lib/targets/ "
               "through GetModuleFileNameW. Without it '--emit exe' fails",
        authority="cmake",
        root="stage",
        kind="directory",
        source="lib",
        required=True,
        produced_by="cmake --build --preset build-llvm-mingw-release-dev "
                    "(target bucle_target_sysroot)",
    ),
    Component(
        name="stdlib",
        title="BUCHAR standard library",
        destination="languages/buchar/stdlib",
        reason="BUCLE/MODPATH-1: module search includes <exe dir>/languages "
               "as a LanguagesBase, which module_resolution_pass.cpp maps to "
               "<root>/buchar/stdlib. Installing here activates it with no "
               "code change - measured at S0",
        authority="inventory",
        root="repo",
        kind="files",
        source="languages/buchar/stdlib",
        members=STDLIB,
        required=True,
    ),
    Component(
        name="docs",
        title="Documentation",
        destination="docs",
        reason="DG-INSTALL-1-I2: the image carries HTML rendered once per "
               "release, plus the canonical Markdown verbatim and the for-ai "
               "bundle (DG-HELP-1-G3)",
        authority="shipped_docs",
        root="out",
        kind="directory",
        source="docs/html-buchar",
        required=True,
        produced_by="out/venv-docs/Scripts/python.exe "
                    "tests/docs/render_html_docs.py",
    ),
    Component(
        name="examples",
        title="Example programs",
        # examples/buchar, not examples/: a shipped page links an example with
        # the same relative steps that reached it in the repository, and
        # DG-INSTALL-1-I forbids a packaging step that rewrites prose. So the
        # image takes the repository's shape here rather than the page taking
        # the image's. check_rendered_image.py's --stage mode already models
        # it this way, which is how the disagreement was found at all.
        destination="examples/buchar",
        reason="DG-INSTALL-1-H: the six bundles as a reading copy. Whole "
               "directories, not *.bu - the pde examples read configs/*.txt "
               "and basic/02 reads stdin.txt",
        authority="shipped_docs",
        root="repo",
        kind="directories",
        source="examples/buchar",
        subdirs=shipped_docs.EXAMPLE_BUNDLES,
        required=False,
        installer_optional=True,
    ),
    Component(
        name="vscode",
        title="Visual Studio Code extension",
        destination="editors",
        reason="DG-INSTALL-1-J1: packaged at release and installed through "
               "'code --install-extension', so VS Code's own registry owns "
               "update and removal. Built from the same commit as buchar.exe",
        authority="script",
        root="out",
        kind="files",
        source="editors/vscode",
        required=False,
        installer_optional=True,
        produced_by="powershell -File "
                    "src/scripts/windows/editors/vscode/build_vsix.ps1 "
                    "-Extension buchar",
    ),
    Component(
        name="editors",
        title="Editor support for Vim, Emacs, Kate, Notepad++ and Pulsar",
        destination="editors",
        reason="DG-INSTALL-1-J as amended 2026-09-27: DG-EDITORS-A's five "
               "native adapters reach the reader too. Each is copied into "
               "the editor's own configuration, so unlike the VSIX there is "
               "no registry to install into and docs/editors/buchar.md is "
               "what makes them reachable",
        authority="inventory",
        root="repo",
        kind="files",
        source="editors",
        members=EDITORS,
        required=False,
        installer_optional=True,
        produced_by="powershell -File "
                    "src/scripts/windows/editors/pulsar/build_package.ps1",
        guard="out/editors/pulsar/language-buchar/grammars/buchar.json",
    ),
    # --- The external direct-solver adapters -------------------------------
    #
    # DG-INSTALL-1-E as amended 2026-09-28. That gate resolved "not shipped"
    # and said in the same breath that it should be asked again: "if the
    # audience will not build one, the capability is documented and
    # unreachable for them".
    #
    # The two are shipped differently because they are different problems.
    #
    # SUPERLU ships WHOLE and works out of the box. It is BSD-3, it has no
    # usable Windows binary distribution, and `build_superlu_provider.ps1`
    # already produces a complete pack - adapter, libsuperlu.dll,
    # provider.json with per-file hashes, the two notices, and the
    # direct_v1.index that makes the adapter a candidate. Shipping the
    # adapter alone would have left a capability nobody can reach, which is
    # the objection DG-INSTALL-1-E raised about the how-to, one level down.
    #
    # ONEMKL ships as the ADAPTER ALONE, and that is not caution - it is the
    # only form that is ours to ship. The adapter is Apache-2.0 and contains
    # no Intel code, so it needs no third-party licence review, which was the
    # whole of the original gate's objection. The Intel runtime beside it is
    # copied from the user's OWN installation, by BUCHAR/INSTALL-3's installer
    # or by the reader following docs/howto/enable_external_direct_solvers.md.
    # Nothing in this repository redistributes Intel's code.
    #
    # Neither component makes a provider reachable on its own, and that is not
    # an oversight in the packaging. Discovery inspects
    # `BUCHAR_DIRECT_PROVIDER` and `<directory of the running executable>/
    # providers/direct_v1.index`, and "not the compiler installation" is one
    # of the things it says in as many words. The image carries the adapter so
    # that the installer, or the reader, has one to place; placing it is a
    # separate act. The index file is written when the pack is assembled,
    # because only then is it known which libraries are actually present.
    #
    # Both are conditional. The adapters are opt-in at configure time, both
    # release presets must build with every SDK root absent, and a build
    # without one is a smaller image rather than a broken one.
    Component(
        name="provider_superlu",
        title="SuperLU direct solver (a complete, working pack)",
        destination="providers",
        reason="DG-INSTALL-1-E as amended 2026-09-28: the WHOLE pack, not the "
               "adapter alone. SuperLU has no usable Windows binary "
               "distribution, so an adapter with nothing to load is a "
               "capability nobody can reach - the objection DG-INSTALL-1-E "
               "raised against the how-to, one level down. It is BSD-3, the "
               "notices are authored and audited, and the pack is the "
               "artefact build_superlu_provider.ps1 already produces with a "
               "manifest and per-file hashes",
        authority="script",
        root="out",
        kind="directory",
        source="package/buchar-release/providers",
        required=False,
        installer_optional=True,
        produced_by="powershell -File "
                    "src/scripts/windows/providers/build_superlu_provider.ps1 "
                    "-Build <dev|stable> -Application buchar-release",
        guard="out/package/buchar-release/providers/direct_v1.index",
    ),
    Component(
        name="provider_onemkl",
        title="Intel oneMKL PARDISO adapter (add your own oneMKL)",
        destination="providers/onemkl",
        reason="DG-INSTALL-1-E as amended: the adapter alone, which is ours "
               "and carries no Intel code. It imports mkl_rt.3.dll, and the "
               "loader resolves that from the adapter's own directory - never "
               "from PATH - so an oneMKL on PATH is not enough; the Intel "
               "runtime is copied beside it from the user's own installation. "
               "It is NOT named in direct_v1.index for that reason: an "
               "adapter that cannot resolve its imports should not be a "
               "candidate, and whoever stages the runtime adds the line",
        authority="inventory",
        root="build",
        kind="files",
        source="providers/onemkl",
        members=(
            Member("buchar_direct_onemkl_v1.dll",
                   "the PARDISO adapter, built against the release machine's "
                   "oneMKL headers and mkl_rt import library"),
        ),
        required=False,
        installer_optional=True,
        conditional=True,
        target_guard="buchar_direct_onemkl",
    ),
    Component(
        name="licenses",
        title="Licences and notices",
        destination="licenses",
        reason="OTHER/LICENCE-5: the twelve files NOTICE promises a "
               "distribution carries. 'buchar licence' resolves them "
               "exe-relative and prints a presence table",
        authority="cmake",
        root="stage",
        kind="directory",
        source="licenses",
        required=True,
        produced_by="cmake --build --preset build-llvm-mingw-release-dev "
                    "(target bucle_licence_set)",
    ),

    # --- The bglab product -------------------------------------------------
    #
    # DG-BUCLE-LAB-2-A as amended 2026-11-01: the grammar workbench is a
    # product of its own and no longer rides in the BUCHAR image. A teacher
    # downloads the tool, its guide, its starters and its notices.
    Component(
        name="bglab",
        title="bglab, the grammar lab: draw the syntax tree a grammar builds",
        destination=".",
        reason="DG-BUCLE-LAB-2-A as amended: the grammar workbench, a product "
               "of its own. It links no LLVM and no language and imports only "
               "KERNEL32 and the Universal C Runtime, so it is the whole tool",
        authority="target",
        root="target",
        kind="target",
        source="bglab",
        required=True,
        product="bglab",
    ),
    Component(
        name="bglab_docs",
        title="Documentation",
        destination="docs",
        reason="DG-BUCLE-LAB-5-A and DG-BGLAB-1-A: the bglab documentation "
               "set - getting started, the guide, the patterns, a page per "
               "starter, the references and the command reference - rendered "
               "with its own index and navigation, and the canonical Markdown "
               "beside it",
        authority="shipped_docs",
        root="out",
        kind="directory",
        source="docs/html-bglab",
        required=True,
        produced_by="out/venv-docs/Scripts/python.exe "
                    "tests/docs/render_html_docs.py --product bglab",
        product="bglab",
    ),
    Component(
        name="bglab_starters",
        title="bglab starter grammars",
        # examples/bglab beside docs/, as in the repository: the guide names
        # the folder the repository uses, and DG-INSTALL-1-I forbids a
        # packaging step that rewrites prose.
        destination="examples/bglab",
        reason="DG-BUCLE-LAB-2-B and DG-BGLAB-1-D: ten grammars a teacher "
               "can hand out, each with its program and what bglab draws from "
               "them. Whole directories, results included",
        authority="shipped_docs",
        root="repo",
        kind="directories",
        source="examples/bglab",
        subdirs=shipped_docs.BGLAB_STARTERS,
        required=False,
        installer_optional=True,
        product="bglab",
    ),
    Component(
        name="bglab_vscode",
        title="Visual Studio Code extension for .bg grammars",
        destination="editors",
        reason="DG-BGLAB-1-C: the .bg extension the guide describes - "
               "highlighting and a live parse tree from bglab - packaged at "
               "release and handed to 'code --install-extension', as BUCHAR's "
               "is. Built from the same commit as bglab.exe",
        authority="script",
        root="out",
        kind="files",
        source="editors/vscode",
        required=False,
        installer_optional=True,
        produced_by="powershell -File "
                    "src/scripts/windows/editors/vscode/build_vsix.ps1 "
                    "-Extension bg",
        product="bglab",
    ),
    Component(
        name="bglab_licenses",
        title="Licences and notices",
        destination="licenses",
        reason="DG-BUCLE-LAB-5-A: every file 'bglab licence' names, in one "
               "directory. The image has no target sysroot, so the LLVM "
               "Project and mingw-w64 runtime texts NOTICE places with it sit "
               "here, as LLVM-LICENSE.TXT and COPYING.MinGW-w64-runtime.txt",
        authority="cmake",
        root="build",
        kind="directory",
        source="gen/bglab_licenses",
        required=True,
        produced_by="cmake --preset llvm-mingw-release-dev "
                    "(configure stages gen/bglab_licenses)",
        product="bglab",
    ),
)

# The products, each with the CMake variable prefix its generated lists use.
PRODUCTS = {"buchar": "BUCHAR", "bglab": "BGLAB"}


def baseline_name(product: str) -> str:
    """The image baseline's file name under tests/packaging/."""
    return f"image_baseline_{product}.txt"


# --- Derived views ----------------------------------------------------------


# Each component that installs a VS Code extension, and the extension under
# editors/vscode/ it packages. BUCHAR's is `vscode`; bglab's is DG-BGLAB-1-C's.
VSIX_PACKAGES = {"vscode": "buchar-language-bu",
                 "bglab_vscode": "bucle-grammar-bg"}


def is_vsix(entry: Component) -> bool:
    """True for a component whose one member is a packaged .vsix."""
    return entry.name in VSIX_PACKAGES


def extension_version(package: str = "buchar-language-bu") -> str:
    """A VS Code extension's own version, which names its .vsix.

    DG-INSTALL-1-J ties the package to the compiler's commit, not to the
    project version, and `build_vsix.ps1` takes the file name from the
    extension's `package.json`. Reading the same file is what keeps this
    module from becoming a second place the version is written down.
    """
    manifest = (ROOT / "editors" / "vscode" / package / "extension"
                / "package.json")
    return json.loads(manifest.read_text(encoding="utf-8"))["version"]


def vsix_name(component: str = "vscode") -> str:
    """The .vsix file a VS Code component installs."""
    package = VSIX_PACKAGES[component]
    return f"{package}-{extension_version(package)}.vsix"


def component(name: str) -> Component:
    for entry in COMPONENTS:
        if entry.name == name:
            return entry
    raise KeyError(name)


def components(product: str) -> list[Component]:
    """The components one product's image carries, in inventory order."""
    if product not in PRODUCTS:
        raise KeyError(product)
    return [entry for entry in COMPONENTS if entry.product == product]


def source_root(entry: Component) -> Path | None:
    """The component's source root on disk, or None when it is a target."""
    base = ROOTS[entry.root][1]
    return None if base is None else base


def source_dir(entry: Component) -> Path | None:
    """Where this component's members live on disk, when that is knowable.

    A `stage` component lives in the build tree, whose location depends on the
    preset, so it is not knowable from this module alone and the audit is
    given the image instead.
    """
    base = source_root(entry)
    if base is None:
        return None
    return base / entry.source if entry.source else base


def member_source(entry: Component, member: Member) -> Path | None:
    """Where one member lives on disk, honouring its root override."""
    base = ROOTS[member.root or entry.root][1]
    if base is None:
        return None
    return (base / entry.source / member.path if entry.source
            else base / member.path)


def member_cmake_source(entry: Component, member: Member) -> str:
    """The same path, spelled for the generated CMake."""
    root = ROOTS[member.root or entry.root][0]
    return f"{root}/{entry.source}/{member.path}" if entry.source \
        else f"{root}/{member.path}"


def image_paths(entry: Component) -> list[str]:
    """Every path this component contributes, relative to the image root.

    Empty for a component whose file set is only knowable from a build tree
    (`stage`) or from a link step (`target`); the audit reads those from the
    staged image and the baseline records them.
    """
    prefix = "" if entry.destination == "." else entry.destination + "/"

    if entry.kind == "files" and entry.members:
        return sorted(prefix + m.path for m in entry.members)

    if is_vsix(entry):
        return [prefix + vsix_name(entry.name)]

    directory = source_dir(entry)
    if directory is None or not directory.is_dir():
        return []

    if entry.kind == "directories":
        found: list[str] = []
        for sub in entry.subdirs:
            base = directory / sub
            found += [prefix + p.relative_to(directory).as_posix()
                      for p in base.rglob("*") if p.is_file()]
        return sorted(found)

    if entry.kind == "directory":
        return sorted(prefix + p.relative_to(directory).as_posix()
                      for p in directory.rglob("*") if p.is_file())

    return []


def missing_inputs(product: str = "buchar") -> list[tuple[Component, Path]]:
    """Components whose source is absent, with the path that is absent.

    `stage` and `target` components are not reported: their inputs are build
    outputs and CMake already refuses an install of a target it did not build.
    """
    absent: list[tuple[Component, Path]] = []
    for entry in components(product):
        if entry.root in ("stage", "target", "build"):
            continue
        if is_vsix(entry):
            path = source_dir(entry) / vsix_name(entry.name)
            if not path.is_file():
                absent.append((entry, path))
            continue
        directory = source_dir(entry)
        if directory is None or not directory.is_dir():
            absent.append((entry, directory))
            continue
        if entry.kind == "files":
            for member in entry.members:
                path = member_source(entry, member)
                if path is not None and not path.is_file():
                    absent.append((entry, path))
    return absent


# --- CMake emission ---------------------------------------------------------


_HEADER = """\
# Generated by tests/packaging/install_set.py - do not edit.
#
# BUCHAR/INSTALL-2 S2, DG-INSTALL-2-A. The install image's contents are stated
# in tests/packaging/install_set.py and these rules are derived from it, so a
# change to what ships is a diff in that module rather than in this build.
# Re-run configure after editing it; CMAKE_CONFIGURE_DEPENDS already forces
# that.

# One list per product (DG-BUCLE-LAB-5-A). CPack packages one of them, chosen
# by CPACK_BUCHAR_PRODUCT in cpack_project_config.cmake.
set(BUCHAR_IMAGE_COMPONENTS {components})
set(BGLAB_IMAGE_COMPONENTS {bglab_components})

# The .vsix file name, read from the extension's own package.json. The
# installer's optional VS Code step names the file it hands to
# `code --install-extension`, and taking the name from here is what stops it
# naming a version the image does not carry.
set(BUCHAR_VSIX_NAME "{vsix}")
set(BGLAB_VSIX_NAME "{bglab_vsix}")

# The components the installer ticks for a reader who changes nothing, as a
# comma-separated list for Inno Setup's WizardSelectComponents. It is exactly
# the `installer_optional` set, because that flag means "the user may clear
# it" and not "the user must find it".
#
# It has to be stated at all because CPack's Inno Setup generator writes a
# `Types` membership only for REQUIRED components, and Inno pre-selects
# nothing under its `iscustom` type but the ones flagged `fixed`. Measured:
# before this, a Next-Next-Next install landed the compiler, the sysroot, the
# standard library, the documentation and the notices, and no examples, no
# editor support, no VS Code extension and no SuperLU pack.
set(BUCHAR_INSTALLER_DEFAULT_COMPONENTS "{optional}")
set(BGLAB_INSTALLER_DEFAULT_COMPONENTS "{bglab_optional}")
"""


def _cmake_quote(text: str) -> str:
    return text.replace("\\", "\\\\").replace('"', '\\"')


def _guard(entry: Component, literal_source: str, exclude: str = "") -> str:
    """An install-time check that the component's input exists.

    A component whose source is produced by a release step rather than by the
    build fails here, at install, with the command that produces it - not with
    CMake's own "cannot find install file", which names a path and no remedy.
    """
    if not entry.produced_by:
        return ""
    message = (f"the '{entry.name}' component needs "
               f"{literal_source}, which is not there. Produce it with:"
               f"\\n\\n    {entry.produced_by}\\n")
    return (f'install(CODE "if(NOT EXISTS \\"{literal_source}\\")\\n'
            f'  message(FATAL_ERROR \\"install: {_cmake_quote(message)}\\")\\n'
            f'endif()" COMPONENT {entry.name}{exclude})\n')


def cmake_rules() -> str:
    """The generated `install()` rules, as CMake source."""
    def names(product: str) -> str:
        return ";".join(e.name for e in components(product))

    def optional(product: str) -> str:
        return ",".join(e.name for e in components(product)
                        if e.installer_optional)

    lines = [_HEADER.format(components=names("buchar"),
                            bglab_components=names("bglab"),
                            vsix=vsix_name(),
                            bglab_vsix=vsix_name("bglab_vscode"),
                            optional=optional("buchar"),
                            bglab_optional=optional("bglab"))]

    for entry in COMPONENTS:
        upper = entry.name.upper()
        default = "ON"
        cmake_root = ROOTS[entry.root][0]
        src = f"{cmake_root}/{entry.source}" if entry.source else cmake_root
        dest = entry.destination

        lines.append("")
        lines.append(f"# --- {entry.name}: {entry.title} ---")
        for chunk in entry.reason.split(". "):
            lines.append(f"# {chunk.rstrip('.')}.")

        if entry.required:
            lines.append(
                f'# Required: the image is not a '
                f'{"BUCHAR" if entry.product == "buchar" else entry.product} '
                f'installation without it. The option exists so a diagnostic '
                f'build can leave it out deliberately, never by accident.')
        # Another product's component stays out of a plain `cmake --install`,
        # which stages the BUCHAR image; it installs when named.
        exclude = ("" if entry.product == "buchar" else " EXCLUDE_FROM_ALL")
        if exclude:
            lines.append(
                f"# The {entry.product} image's: installed only when named "
                f"with --component.")
        lines.append(
            f'option(BUCHAR_INSTALL_{upper} '
            f'"Install the {entry.name} component" {default})')
        if entry.target_guard:
            lines.append(
                "# Skipped, not failed, when the adapter was not built: it "
                "is opt-in at")
            lines.append(
                "# configure time, and both release presets must build with "
                "every SDK absent.")
            lines.append(
                f"if(BUCHAR_INSTALL_{upper} AND TARGET {entry.target_guard})")
        else:
            lines.append(f"if(BUCHAR_INSTALL_{upper})")

        if entry.guard:
            guard_target = "${CMAKE_SOURCE_DIR}/" + entry.guard
        elif is_vsix(entry):
            guard_target = f"{src}/{vsix_name(entry.name)}"
        else:
            guard_target = src
        guard = _guard(entry, guard_target, exclude)
        if guard:
            lines.append("  " + guard.rstrip("\n").replace("\n", "\n  "))

        if entry.kind == "target":
            # BUCLE_BUILD_CUT_TOOLS=OFF (a cut CLI) or BUCLE_BUILD_TOOLS=OFF
            # (bglab) leaves the target undefined, and an install() naming a
            # target that does not exist is a configure error rather than a
            # smaller image.
            switch = ("BUCLE_BUILD_TOOLS" if entry.source == "bglab"
                      else "BUCLE_BUILD_CUT_TOOLS")
            lines.append(f'  if(NOT TARGET {entry.source})')
            lines.append(
                f'    message(FATAL_ERROR\n'
                f'      "BUCHAR_INSTALL_{upper} is ON but the '
                f'{entry.source} target does not exist. "\n'
                f'      "Set {switch}=ON, or turn the component '
                f'off deliberately.")')
            lines.append("  endif()")
            lines.append(
                f'  install(TARGETS {entry.source}\n'
                f'          RUNTIME DESTINATION "{dest}" '
                f'COMPONENT {entry.name}{exclude})')
        elif entry.kind == "directory":
            lines.append(
                f'  install(DIRECTORY "{src}/"\n'
                f'          DESTINATION "{dest}" COMPONENT {entry.name}{exclude})')
        elif entry.kind == "directories":
            for sub in entry.subdirs:
                lines.append(
                    f'  install(DIRECTORY "{src}/{sub}"\n'
                    f'          DESTINATION "{dest}" COMPONENT {entry.name}{exclude})')
        elif is_vsix(entry):
            lines.append(
                f'  install(FILES "{src}/{vsix_name(entry.name)}"\n'
                f'          DESTINATION "{dest}" COMPONENT {entry.name}{exclude})')
        elif entry.kind == "files":
            groups: dict[str, list[str]] = {}
            for member in entry.members:
                parent = str(Path(member.path).parent.as_posix())
                groups.setdefault(parent, []).append(
                    member_cmake_source(entry, member))
            for parent in sorted(groups):
                target = dest if parent == "." else f"{dest}/{parent}"
                files = "\n".join(f'      "{p}"'
                                  for p in sorted(groups[parent]))
                lines.append(
                    f'  install(FILES\n{files}\n'
                    f'      DESTINATION "{target}" COMPONENT {entry.name}{exclude})')

        lines.append("endif()")

    lines += ["", "", _cpack_macro()]
    return "\n".join(lines)


def _cpack_macro() -> str:
    """The CPack component descriptions, as a macro CMakeLists calls.

    `cpack_add_component` is only defined once `include(CPack)` has run, so
    this cannot be a plain sequence of calls in a file included beside the
    install rules. A macro lets the titles and descriptions stay in the
    inventory - which is where a reader looking for "what does the installer
    offer" will look - without dictating where CPack is set up.
    """
    lines = [
        "# --- The installer's component page ---",
        "#",
        "# Called from CMakeLists.txt after include(CPack). REQUIRED marks a",
        "# component the user cannot clear: a compiler without its sysroot,",
        "# its standard library or its notices is not an installation.",
        "macro(buchar_declare_cpack_components)",
    ]
    for entry in COMPONENTS:
        flags = "" if entry.installer_optional else " REQUIRED"
        description = entry.reason.replace('"', "'")
        lines += [
            f'  cpack_add_component({entry.name}{flags}',
            f'    DISPLAY_NAME "{entry.title}"',
            f'    DESCRIPTION "{description}")',
        ]
    lines += ["endmacro()", ""]
    return "\n".join(lines)


# --- Reports ----------------------------------------------------------------


def overview(product: str = "buchar") -> str:
    lines = [f"{PRODUCTS[product]} install image - the components a release "
             f"carries", ""]
    header = f"  {'component':<16} {'files':>6} {'size':>9}  destination"
    lines += [header, "  " + "-" * (len(header) - 2)]
    total_files = 0
    total_bytes = 0
    for entry in components(product):
        paths = image_paths(entry)
        size = 0
        directory = source_dir(entry)
        if entry.members:
            # A component with members may draw them from two roots, so the
            # only correct source for each is the member's own.
            for member in entry.members:
                path = member_source(entry, member)
                if path is not None and path.is_file():
                    size += path.stat().st_size
            total_files += len(paths)
            total_bytes += size
            shown = f"{size / 1024:,.0f}K" if size else "build"
            lines.append(f"  {entry.name:<16} {len(paths):>6} {shown:>9}  "
                         f"{entry.destination}")
            continue
        for rel in paths:
            trimmed = (rel if entry.destination == "."
                       else rel[len(entry.destination) + 1:])
            if directory is not None:
                candidate = (directory / trimmed if not is_vsix(entry)
                             else directory / vsix_name(entry.name))
                if candidate.is_file():
                    size += candidate.stat().st_size
        total_files += len(paths)
        total_bytes += size
        count = str(len(paths)) if paths else "build"
        shown = f"{size / 1024:,.0f}K" if size else "-"
        lines.append(f"  {entry.name:<16} {count:>6} {shown:>9}  "
                     f"{entry.destination}")
    lines += ["  " + "-" * (len(header) - 2),
              f"  {'total':<16} {total_files:>6} "
              f"{total_bytes / 1048576:>8,.1f}M",
              "",
              "  'build' means the file set comes from a build tree and is "
              "recorded in",
              f"  tests/packaging/{baseline_name(product)} rather than known "
              f"here.",
              ""]
    for entry in components(product):
        flags = []
        if not entry.required:
            flags.append("may be staged out")
        if entry.installer_optional:
            flags.append("user may decline")
        suffix = f"  [{', '.join(flags)}]" if flags else ""
        lines.append(f"  {entry.name} - membership decided by "
                     f"{entry.authority}{suffix}")
    return "\n".join(lines)


def inventory(product: str = "buchar") -> str:
    lines = []
    for entry in components(product):
        lines.append(f"# {entry.name} -> {entry.destination}")
        lines.append(f"#   {entry.reason}")
        lines.append(f"#   membership: {entry.authority}")
        if entry.members:
            for member in entry.members:
                lines.append(f"  {member.path}")
                lines.append(f"      {member.reason}")
        else:
            for rel in image_paths(entry):
                lines.append(f"  {rel}")
        lines.append("")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--list", action="store_true",
                        help="print every image path, one per line")
    parser.add_argument("--inventory", action="store_true",
                        help="print each component with its members")
    parser.add_argument("--cmake", type=Path,
                        help="write the generated install() rules here")
    parser.add_argument("--component", help="restrict --list to one component")
    parser.add_argument("--product", choices=sorted(PRODUCTS),
                        default="buchar",
                        help="which image the report describes "
                             "(default buchar)")
    args = parser.parse_args()

    if args.cmake:
        text = cmake_rules()
        existing = (args.cmake.read_text(encoding="utf-8")
                    if args.cmake.is_file() else None)
        if existing != text:
            args.cmake.parent.mkdir(parents=True, exist_ok=True)
            args.cmake.write_text(text, encoding="utf-8", newline="\n")
        return 0

    if args.list:
        chosen = ([component(args.component)] if args.component
                  else components(args.product))
        for entry in chosen:
            for rel in image_paths(entry):
                print(rel)
        return 0

    if args.inventory:
        print(inventory(args.product))
        return 0

    print(overview(args.product))
    absent = missing_inputs(args.product)
    if absent:
        print()
        for entry, path in absent:
            rel = path.relative_to(ROOT) if path else "(no source directory)"
            print(f"  missing: {entry.name} needs {rel}")
            if entry.produced_by:
                print(f"           produce it with: {entry.produced_by}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
