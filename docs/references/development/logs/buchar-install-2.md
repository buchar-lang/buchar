<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/INSTALL-2 - the install image, and the component nobody was deciding

**Commit:** `a4037f9e` (2026-09-28)

Stages S1-S4 of the `BUCHAR/INSTALL` campaign: the packaging inputs, the
install image, its audit, and the portable archive. `cmake --install` now
produces a relocatable 312-file BUCHAR installation and `cpack` zips it, from
both release presets, and fifteen checks say it is one. It carries a working
SuperLU direct solver that needs no configuration at all.

The phase's substantive outcome is not the image. It is `DG-INSTALL-2-A`, and
the observation that raised it.

One defect this phase's own validation found is carried separately:
`BUCHAR/INSTALL-2B` corrects a vendor library that stated where it was built,
and is specified at `docs/references/phases/buchar-install-2b.md`.

## The component nobody was deciding

S2 was specified as *CMake `install()` rules as the single source of truth* -
seven blocks, an afternoon's work. Writing them means asking, for each
component, what its files are. Six of the seven answered: two literal lists in
`CMakeLists.txt`, one Python module, one PowerShell script, one CMake target.
The standard library answered nothing. It was going to be
`install(DIRECTORY languages/buchar/stdlib)`, because there was nothing else
to write.

`DG-INSTALL-1-H` recorded 18 standard-library modules. The tree holds 22.
`io/plot/canvas.bu`, `film.bu`, `pdf.bu` and `serve.bu` joined between the
gate and this phase, and under that rule all four would have reached a signed
release with nobody having decided - including `serve.bu`, which opens a
loopback listener.

Nothing was wrong with any of the four. What was wrong is that adding a file
to a release was a consequence of putting a file in a directory rather than an
act somebody performed. That is the gate, and it is why the maintainer's
question - *I want an overview and control over what goes into the image* -
turned out to be about correctness rather than about convenience.

`DG-INSTALL-2-A` resolves it: `tests/packaging/install_set.py` is canonical
input, CMake generates its `install()` rules from it, and the audit compares
the staged image to a recorded path set. Full option analysis in
`docs/visions.md` per DT4; the two rejected options were both defensible and
the close second - a declarative CMake function accumulating a generated
inventory - lost on one point, that its overview exists only after a
configure.

**The resolution's second half is what it does *not* do.** Membership is
enumerated in the module only where nothing else holds it - the standard
library, and nothing else. The sysroot and licence sets keep their lists in
`CMakeLists.txt`, the documentation and example sets keep `shipped_docs.py`.
A second copy of any of them would be the precise defect `DG-HELP-1-J` exists
to remove, one directory over. What replaces a copy is a named delegation:
each component records which authority decides it, and
`tests/packaging/image_baseline.txt` makes growth in a delegated component a
reviewable diff anyway.

## The same defect, a third time: five editor adapters

`DG-INSTALL-1-J` shipped one editor integration, the VS Code `.vsix`, on a
supporting fact that was false when it was written: *"the other editor
packages serve grammar authors - `editors/vscode/bucle-grammar-bgsyn` and
`editors/notepadpp` highlight `.bgsyn`"*. That directory holds two files and
one of them is `buchar-notepadpp-udl.xml`.

`DG-EDITORS-A` had resolved on 2026-09-17 to hand-author a native adapter per
editor, and five landed between 2026-09-21 and -24 - Vim/Neovim, GNU Emacs,
KSyntaxHighlighting for Kate, KWrite and Qt Creator, the Notepad++ UDL, and
Pulsar. This gate was written on the -24 and refined on the -25, describing a
tree that had stopped existing. All five are hand-authored, checked against
one shared fixture corpus, and green today
(`check_buchar_syntax.py --build dev`), and none of them reached a reader.

The maintainer found it by reading one line of the generated baseline. That
is the control working as intended, and it is the third instance in this one
phase of a packaging decision outliving the set it describes - after the
standard library's 18 modules becoming 22 and the example set being taken for
its `.bu` files. The three together are `DG-INSTALL-2-A`'s argument as
evidence rather than as reasoning.

**What the amendment ships.** All six BUCHAR integrations, in an `editors`
component beside the VSIX. `bucle-grammar-bgsyn` and `bgsyn-notepadpp-udl.xml`
still do not: `.bgsyn` is a grammar author's file. Neither does
`editors/buchar/fixtures/`, which is the corpus the adapters are checked
against.

**The delivery mechanism differs per editor, and that is the substance.**
Only the VS Code package has a registry to install into; the other five are
copied into an editor's own configuration directory. For them a page saying
where each file goes is not documentation *about* the feature - it is the
feature's only interface, which is `DG-INSTALL-1-E`'s rule applied a second
time.

**`docs/editors/buchar.md` could not be that page.** It builds each
integration from source and names `src/scripts/` or `tests/` in nine
invocations - every one of them caught by `check_shipped_commands.py`, the
gate `BUCLE/HELP-1` wrote for exactly this. It was split by audience on the
precedent `DG-INSTALL-1-H` set for `enable_external_direct_solvers.md`: the
build instructions stay in the repository and
`docs/editors/installed_editor_support.md` is the installation-facing half.
Every `editors/...` path that page tells a reader to copy was verified
present in the staged image.

**Pulsar needed a release build step**, like the VSIX. Its `package.json`
carries a `bucharGrammarSource` and `build_package.ps1` copies the TextMate
grammar in from the VS Code package so the two cannot diverge - so the
repository tree alone has no grammar and would have shipped a package that
highlights nothing. Its four members carry a `root="out"` override, which is
why `Member` gained one.

## Two gates amended after the stages landed

Both came from the maintainer reading the delivered work rather than the
specification, and both are recorded in `docs/visions.md` per DT4.

**`DG-INSTALL-1-E`: the adapters ship, the vendor runtime does not.** That
gate resolved *not shipped* on the reasoning that oneMKL's terms are
unreviewed, and said in the same breath that it should be asked again. The
answer needs neither a prebuilt pack nor a download: what ships is the
**adapter**, which is ours, Apache-2.0, ~67 KB, and contains no vendor code -
so no third-party licence review is involved at all. The vendor runtime is
staged by `BUCHAR/INSTALL-3`'s installer from the user's own installation,
and copying files a user already licensed, on their own machine, is not
redistribution by this project.

The fact that decides the mechanism is in the loader rather than in the
licence. `BUCLE_RT_LIB_SEARCH_SAFE` is
`LOAD_LIBRARY_SEARCH_DEFAULT_DIRS | LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR`, which
resolves an adapter's own imports from the application directory, System32,
`AddDllDirectory` entries and the adapter's own directory - and deliberately
not from `%PATH%`, because a dependent DLL taken from there is a preloading
vector. Intel's `setvars.bat` puts oneMKL on `%PATH%`. So "detect an installed
oneMKL and enable the adapter", which is what was asked for, produces an
adapter that loads and then cannot resolve `mkl_rt.3.dll`: the library is on
the machine and the loader is correctly refusing to look where it is. Staging
the user's copy into the adapter's own directory is what the existing policy
already permits, which is why the whole mechanism needs no core change.

**SuperLU then went further, on the maintainer's decision, and the first
draft of this amendment was wrong.** It shipped both solvers as adapters
alone, reasoning that redistributing SuperLU was a separate decision nobody
had taken. SuperLU has no usable Windows binary distribution - certainly none
built for the ABI this loader accepts - so an adapter with nothing to load is
a capability nobody can reach, which is the objection `DG-INSTALL-1-E` itself
raised about the how-to, one level down. The image now carries the complete
pack `build_superlu_provider.ps1` stages: adapter, `libsuperlu.dll`,
`provider.json` with per-file hashes, both notices, and the `direct_v1.index`
that makes it a candidate.

The two solvers are asymmetric because the licences are, not because the
intent is. oneMKL's runtime is Intel's to license to the user, so the adapter
is the only part that is ours to ship.

**And the index is what makes it work with no configuration.** Discovery
reads `<directory of the running executable>/providers/direct_v1.index`, and
under `buchar run` the running executable is `buchar.exe` - beside which the
image puts the pack. Measured from the staged image, with no environment
variable set: `analyze status: 0`, and the tridiagonal probe solves. A
compiled program has its own directory and finds nothing until the pack is
copied beside it. Both halves are in the shipped how-to, because the half
that surprises is the one where a solve that used SuperLU under `buchar run`
quietly uses the native solver once compiled - under `dfp_auto`, which is
defined not to treat a missing provider as an error.

**Shipping it put a vendor binary into a release for the first time, and it
failed the build-path scan.** `libsuperlu.dll` carried 27 occurrences of this
worktree's path, `check_install_image.py` refused the image, and the
correction is `BUCHAR/INSTALL-2B` - specified separately because its subject
is a third party's build rather than this phase's packaging, and the rule it
establishes outlives the component that provoked it.

**`DG-REPRO-B`: a build number is derived beside the commit.**
`git rev-list --count HEAD`, printed by `version` as `build <n>`. The gate's
resolution stands with one word changed - the *version* stays hand-set, and
two facts are now derived rather than one.

The request's first form was a counter stored in `CMakeLists.txt` and bumped
by a hook. That is the version worth recording as rejected: it dirties the
worktree on every commit, needs a commit of its own to record the bump, and
conflicts on one line at every merge. A count over the commit graph has none
of that and keeps `BUCLE/REPRO-1`'s property intact, because two worktrees at
one commit compute the same number and still produce identical bytes. Its cost
is that it is branch-relative - monotonic on the release line, and
integration's count plus N on a phase branch, where two parallel branches can
collide.

## Three defects the work found

**The shipped example set is not `shipped_docs.example_sources()`.** That
function returns `*.bu`, which is right for its four consumers - they resolve
documentation links - and would have shipped eleven examples that cannot run.
The `pde` examples read a `configs/*.txt` per run and
`basic/02_read_and_answer` reads `stdin.txt`; 137 of the 192 files a bundle
carries are not `.bu`. The component installs whole bundle directories, which
also excludes `examples/buchar/README.md` by construction - what
`DG-INSTALL-1-H` asks for, obtained by layout rather than by a filter.

**The examples must land at `examples/buchar/`, not `examples/`.** The flat
spelling passed every Markdown-space check and failed
`check_rendered_image.py` against the image with 16 dangling references: a
shipped page links an example with the same relative steps that reached it in
the repository. `DG-INSTALL-1-I` forbids a packaging step that rewrites prose,
so the image takes the repository's shape. This is exactly the
renderer-versus-closure divergence `check_rendered_image.py`'s docstring
predicted, arriving for the first time in the layout it was written for.

**`cmake --install` does not re-run configure.** Editing the inventory is a
`CMAKE_CONFIGURE_DEPENDS` input, so a *build* regenerates the rules, but an
install does not - and installing into a tree not reconfigured since the edit
stages the previous inventory in silence. It happened here, with the stable
tree, and the audit caught it: 16 files short of the baseline, all sixteen
named, and the component check naming the component. That is the baseline
earning its keep on the first occasion it could.

**`CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT` is set on the first configure
only.** A build tree that already existed when these rules arrived keeps
CMake's own `C:/Program Files (x86)/buchar`, and `cmake --install` then fails
for want of administrative privileges - on a per-user product that needs none.
The cache entry's help string is what distinguishes CMake's default from a
value the maintainer chose, and both tests are now applied.

## One trap worth carrying forward

`icacls /deny <user>:(W)` does not mean "cannot write". `W` is
`FILE_GENERIC_WRITE`, whose mapping includes `SYNCHRONIZE`, and a deny on
`SYNCHRONIZE` stops `CreateProcess` opening the executable at all. The
read-only check failed with "access denied" before the compiler ran, which
reads exactly like a defect in the image. The rights are now named
individually - `WD,AD,WEA,WA` - and the check passes, so an image whose own
directory cannot accept a new file still compiles and emits.

## Files changed

**New** (`tests/packaging/`): `install_set.py` - the inventory, ten
components with a reason each and three of them enumerated member by member
(`stdlib`, `editors`, `provider_onemkl`); `check_install_image.py` - the
fifteen-check audit; `image_baseline.txt` - the image's 312-path set,
generated.

**New documentation**: `docs/references/development/install_image_pipeline.md`,
indexed in the development references, and
`docs/editors/installed_editor_support.md`, the installation-facing half of
`docs/editors/buchar.md`, which gains a pointer to it.

**`tests/docs/shipped_docs.py`**: `docs/editors/installed_editor_support.md`
joins the rendered set with its reason, per the `DG-INSTALL-1-H` amendment.

**`docs/howto/enable_external_direct_solvers.md`** (shipped): a new opening
section for the pack the installation now carries, the measured table of
where a provider is found for `buchar run` versus a compiled program, a
recipe for adding the reader's own oneMKL runtime beside the adapter, and
four measured outcomes under *Checking that it worked*.
**`benchmarks/buchar/linear_solve/README.md`**: why the benchmark names no
backend and cannot.

**The build number** (`DG-REPRO-B` as amended): `CMakeLists.txt` derives
`BUCLE_BUILD_NUMBER`, `build_info.cpp.in` carries it, `include/bucle/
build_info.hpp` declares `buildNumber()` with its branch-relativity stated,
and `version_command.cpp` prints it and documents it under `--help`. One
consumer, and no golden pins the output.

**`CMakeLists.txt`**: an install section at the end - the generated rules, a
single-config refusal, the `out/install/<version>` prefix default, a
`CMAKE_CONFIGURE_DEPENDS` on the inventory, and CPack's ZIP generator with
component descriptions taken from the inventory.

**`tests/runtime/check_license_notices.py`** and
**`check_reproducible_paths.py`**: an `--image` option each. Both are path
scanners over a directory and an image is one, so pointing them at it is an
option rather than a second checker. `check_clean_machine.py` is deliberately
untouched: it drives `compile --language buchar --mode hardcoded`, a spelling
the shipped cut CLI does not have and must never have.

**Amended**: `docs/references/phases/buchar-install.md` (S0-S4 delivered, the
stale 18-module count corrected, the false editor-packages bullet corrected,
`DG-INSTALL-1-J` and `DG-INSTALL-1-H` amended, the validation bullets),
`docs/visions.md` (`DG-INSTALL-2-A` recorded, `DG-INSTALL-1-J` amended and
retitled), `docs/todo.md`.

## Generated files regenerated

`bucle gen` for all three languages before the first Dev build;
`out/docs/html/` (43 files, 2.4 MB) by `render_html_docs.py`;
`out/vsix/buchar-language-bu-0.9.0.vsix` by `build_vsix.ps1`;
`out/editors/pulsar/language-buchar/` by the Pulsar `build_package.ps1`;
`tests/packaging/image_baseline.txt`; `out/docs/phase_index.md`.

## Validated

| Check | Result |
| --- | --- |
| `cmake --preset` + build, **dev** | clean, 0 warnings introduced |
| `cmake --preset` + build, **stable** | clean |
| `cmake --install`, dev -> `out/install/0.1.0` | 312 files, flat layout |
| `cmake --install`, stable -> `local/tmp/image_stable` | 311 files; `provider_onemkl` correctly **skipped**, no SDK root named |
| `check_install_image.py`, dev image | **OK: 15 checks** |
| `check_install_image.py`, stable image | **OK: 14 checks, 1 visible skip** |
| `cpack -G ZIP` | `buchar-0.1.0-win-x64.zip`, 312 files, one top-level directory |
| extracted archive | runs the stdlib probe; solves through the shipped SuperLU with **no configuration**; `buchar licence` reports all 13 files |
| component-selective install | 4 components -> 51 files, still compiles and runs |
| `-DBUCHAR_INSTALL_DOCS=OFF -DBUCHAR_INSTALL_VSCODE=OFF` | 243 files (measured before the `editors` component) |
| `check_doc_closure.py`, `check_shipped_commands.py`, `scan_doc_constructs.py` | 17 pages; every reference resolves, every command names only what an installation carries, 18 construct kinds classified |
| `check_buchar_syntax.py --build dev` | OK: adapters, fixtures and diagnostic matcher |
| shipped editor page's paths | 6 named, 0 missing from the staged image |
| missing-input diagnostic | fires with the exact command that produces the input |
| `build_vsix.ps1 -Extension buchar` | `buchar-language-bu-0.9.0.vsix`, 10 files, 22.4 KB |
| `buchar version` from the image | prints `build 1097` above the commit |
| `check_license_notices.py --build dev` | OK, 89 checks - unchanged |
| `check_reproducible_paths.py --build dev` | 98 files scanned, 0 carrying a build path |
| `check_license_headers.py` | 3747 files carry their header; 3857 exempt |
| `check_direct_providers.py --build dev` | all provider lanes passed |
| direct-solve probe, 5 configurations | measured; the table in the shipped how-to |
| `validate_agent_docs.py` | OK |
| `test.py run buchar frontend --strategy hardcoded --build dev` | 198 passed, 0 failed |
| `check_examples.py` | all 55 examples passed |
| `git diff --check` | clean |

The image audit's fifteen checks, in one place: the seven declared-set
checks (stdlib 22, docs 45, examples 192, vscode 1, editors 16,
provider_superlu 6, provider_onemkl 1), the baseline path set, relocation
under a scrubbed `PATH`, a non-ASCII install directory, a write-denied
install directory, documentation link closure, licence notices, the
build-path scan, and the hash manifest.

**The conditional-component path was exercised rather than reasoned about.**
The stable tree names no SDK root, so its image legitimately lacks both
adapters - and the audit reported two visible skips, excused their paths from
the baseline, and still compared the other 305 exactly. That is the
test-verdict contract working: a lane that cannot run is a skip, never a
pass and never a failure.

**The language parity suites were not re-run, and that is a judgement rather
than an omission.** The phase adds install rules, a Python inventory, a Python
audit, and one string on the `version` command; it changes no CMake compile
flag, no generated language product and no golden. The one C++ change is a
fourth line in a command with no golden anywhere. The BUCHAR frontend suite and the examples corpus were
run as the compilation smoke a build-wiring change warrants, and both trees
were rebuilt from scratch-configure.

## Remaining risk

- **Both presets install to the same default prefix.** `out/install/0.1.0`
  does not say which tree staged it, so the last `cmake --install` wins. It is
  milder than the `bucle_locator` ambiguity it resembles - `cmake --install`
  and `check_install_image.py --image` both take their tree as an explicit
  argument, so nothing guesses - but a release cut from the wrong tree would
  not announce itself. `BUCHAR/INSTALL-3` should decide whether the image
  records its provenance.
- **The read-only check passes on this account and could silently skip on
  another.** A deny ACE does not bind a process holding `SeBackupPrivilege` or
  running elevated; the check writes a witness file first and reports a skip
  rather than a pass when the ACE did not take, so the skip is visible - but
  it is a skip, and on an administrator account the strongest of the three
  runtime claims is the one that does not run.
- **The `docs` and `vscode` components depend on release steps outside the
  build**, so a `cmake --install` on a machine that has run neither fails at
  install rather than at configure. The diagnostic names the command, which is
  the best a generated rule can do; it is still a failure late in the sequence.
- **`check_clean_machine.py` still answers only for the fused CLI.** Its
  scrubbed-`PATH` and host-tool claims are asserted for `bucle.exe` and, for
  the image, re-asserted here in a narrower form - relocation and emission
  under a scrubbed environment. The host-tool absence check has no image
  equivalent yet. S6's Sandbox script is where that belongs.
- **The provider staging is specified and not implemented.** S5 owns it,
  and it inherits two obligations: `stage_pack.py`'s measured Intel file list
  has to be reimplemented in the installer, which is a second copy of a
  measured list with nothing keeping the two equal; and setting
  `BUCHAR_DIRECT_PROVIDER` machine-wide makes a program's backend depend on an
  install-time choice, which is the shape of the failure the discovery policy
  exists to prevent.
- **Nothing was run against a real oneMKL staging.** The loader's `%PATH%`
  exclusion was read from `bucle_rt_platform.h` and the adapter's import of
  `mkl_rt.3.dll` from `objdump -p`; no pack was assembled from this machine's
  Intel installation and loaded. The mechanism follows from two measured facts
  rather than from an end-to-end run, and S5 is where that run belongs.
- **A SuperLU pack is still not decided.** The adapter ships and
  `libsuperlu.dll` does not, so a reader without their own SuperLU build gains
  nothing from the component. BSD-3 would permit redistributing it;
  `DG-INSTALL-1-E` should be asked a third time rather than answered by
  inference from the licence.
- **The build number is branch-relative.** Monotonic on `main` and
  `integration`; on a phase branch it is integration's count plus that
  branch's own commits, so two parallel phase branches can print the same
  number. A release is cut from the release line, where it is unambiguous,
  but a support question about a development build can be answered ambiguously.
- **`serve.bu` ships and nothing in this phase reviewed that decision.** It is
  enumerated with a stated reason, which is what the gate asks for, but the
  reason was written here rather than by whoever owns the module. The
  enumeration exists so that the question can be asked; it has not been.
- **The five native editor adapters ship untested against an installed
  image.** `check_buchar_syntax.py` proves each adapter agrees with the
  fixture corpus, and the audit proves every file the shipped page names is
  present - but nothing loads a copied adapter into a real Vim, Emacs, Kate,
  Notepad++ or Pulsar from the image and opens a `.bu` file. `docs/editors/
  buchar.md` records the per-editor manual validation the adapters had during
  `MSVSC/PACKAGES-UPDATE`; repeating it from the image is S6's natural place,
  and S6 today plans only the VS Code assertion.
- **`docs/editors/installed_editor_support.md` restates install destinations
  that also live in `docs/editors/buchar.md`.** The split is by audience and
  both halves were checked against the tree, but two pages now name
  `%LOCALAPPDATA%\org.kde.syntax-highlighting\syntax` and its five
  siblings, and nothing makes them agree. `enable_external_direct_solvers.md`
  has the same property since its own split; if a third case appears, the
  destinations are what should become data.
