<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Build and toolchain decisions

Resolved decision gates whose answer lives in CMake, presets, platform code, the
build scripts and third-party code. A record is appended and never rewritten;
only its **Status** changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## The Windows build scripts

### DG-UPDATE-6-B — the Windows script source-mode switch

**Governs:** `src/scripts/windows/config/` · **Status:** in force

Resolved: **the active path is Dev and the commented alternative is Stable.**
The repository has two Release trees and no Debug preset. Keeping the commented
line preserves a useful one-line switch between generated and submitted
language sources without advertising a configuration of another ABI that no
longer exists.

The gate identifiers retain their original names as stable references; the
phase that carried both decisions is `DOCS/UPDATE-16`.

## The program target is decoupled from the host toolchain

**Governs:** `CMakeLists.txt` · **Status:** in force

A BUCHAR/PASCALLI/BUBAS program's target — ABI, CPU baseline, C runtime,
linker — must never be inferred from whatever toolchain built the compiler
itself. The compiler is built by a self-hosted LLVM-MinGW toolchain today and
was built by MSVC clang-cl before it; either way, `--emit exe` must produce the
same program. The resolved gates below own the deployment rationale; the phase
logs carry its staging, T1 through T5.

### DG-TC-A — what a BUCHAR program targets

**Governs:** `CMakeLists.txt` · **Status:** in force

Resolved: **MinGW-UCRT is the only target.** The MSVC-style `lld::WinLink`
driver and its `-defaultlib:msvcrt`/`-defaultlib:legacy_stdio_definitions`
recipe were deleted from `linkObjects()` rather than kept as a fallback behind
a flag. One target means one link recipe and one set of goldens; a regression
in the deleted MSVC path is now caught by its absence rather than by a second
path quietly rotting unexercised.

### DG-TC-B — program CPU baseline

**Governs:** `CMakeLists.txt` · **Status:** in force

Resolved: **`x86-64-v3` (AVX2 + FMA) is the default baseline**, matching the
baseline `BUCLE/RUNTIME-7H` already builds the numeric runtime fragments at
(DG-RT-G) — one CPU floor for both the fragments and the programs that call
them, rather than a fragment built wide and a program that can't use it.
`--cpu native` (`EmitOptions::cpuNative`) opts into `getHostCPUName()` for a
build tuned to the compiling machine. This trades away 7-H's/7-K's measured
speedups on a plain default build in exchange for AVX2 being a stated,
consistent requirement rather than an accident of the build machine's CPU.

### DG-TC-C — sysroot delivery

**Governs:** `CMakeLists.txt` · **Status:** in force

Resolved: **a directory beside the compiler executable**, packaged by CMake
(`BUCLE_TARGET_SYSROOT_SOURCE`) into `<exe dir>/lib/targets/x86_64-windows-ucrt/`
with a `toolchain.json` manifest, and located at run time relative to the
running executable (`GetModuleFileNameW`), never through an environment
variable. Thirteen files, ~4.3 MB, inspectable, and a missing or corrupt file
produces a diagnostic instead of a silent wrong link. Embedding the sysroot in
the executable remains a possible later packaging refinement; it does not
change this architecture.

## A compiler binary can name itself and does not name its builder

**Governs:** `CMakeLists.txt` · **Status:** in force

Two properties a release is the first thing to test. A binary that carries the
directory it was built in is not reproducible — two worktrees produce different
bytes from one commit — and it publishes the maintainer's layout to everyone
who receives it, which a signature turns from an inconvenience into a
disclosure. A binary that carries no version and no commit cannot answer the
first question any support or audit conversation asks. `BUCLE/REPRO-1` closed
both; the gates below own the rationale and its phase log carries the
measurements.

### DG-REPRO-A - what an absolute-path scan refuses

**Governs:** `tests/runtime/check_reproducible_paths.py` · **Status:** in force

Resolved: **the repository root and the build tree root, not every absolute
path.**

The wider rule is the one the phase was specified with, and measurement showed
it cannot pass and never could. Every binary this repository links also carries
the path where llvm-mingw itself was built, out of the prebuilt mingw-w64 CRT
and libc++abi archives — 87 occurrences in `buchar.exe`, and 69 in
`example_lexer_text.exe`, which embeds no runtime fragment at all. That second
number is the proof: those strings are the toolchain's, they arrive in anything
linked against it, and nothing short of rebuilding the toolchain removes them.
A scan of drive-rooted strings also matches compressed and relocation bytes, so
the wider rule would need a noise filter before it could state anything.

`tests/runtime/check_reproducible_paths.py` therefore answers exactly the
question this build controls: did *we* put a path in. It knows the repository
root and the build tree root, searches for both in every spelling and in both
UTF-8 and UTF-16LE, and fails on a hit.

`BUCLE/REPRO-2` kept that rule and widened what it is applied to, in three
ways that the rule itself did not change. The scan reaches `out/package/` as
well as a staged image, so a library built for a benchmark lane and never
staged is no longer unscanned. A zip is opened and its members scanned, because
a byte search over a container reports clean whatever the container holds —
measured on the shipped `.vsix`, where a string present in its
`extension/package.json` appears nowhere in the container's own bytes. And the same scan runs over
every tracked file under `--tracked`, because the disclosure has a second
route: a path typed into a document, which is how four phase logs came to carry
one.

The narrow rule survives that widening, but its *roots* had to grow, and the
reason is worth stating because it is not obvious. A binary can only carry the
root of the tree that built it. A document can carry a sibling worktree's root,
or a path under the author's profile directory that no compiler ever wrote — so
`--tracked` refuses every worktree `git worktree list` reports, the directory
holding them, and the user profile. It refuses no more than that: fifty tracked
files name a drive-rooted path and almost all of them mean it, from the
`C:\Windows\System32` a child-process test spawns to the fixed account Windows
Sandbox runs as. The wider rule fails over text for the same reason it fails
over binaries.

Those roots are read from the environment and never written into a tracked
file, since writing one down is the disclosure the checker exists to prevent.
The cost is that the answer is machine-specific — a checkout elsewhere refuses
that machine's roots and cannot see a path this one left. That is acceptable
because the scan is the author's guard at the moment of writing, which is the
only moment at which the path can still be removed cheaply. Where a file
genuinely cannot be edited — a phase log, which DT5 makes immutable, or agent
safety configuration whose subject *is* a path — it is excused by name and with
a reason, never by pattern, so that the next file to acquire one still fails.

Rejected: **any absolute path, against a recorded vendor baseline**, in the
style of `program_instruction_baseline.json`. It catches more — a hardcoded
install prefix, say — at the cost of a baseline that churns on every toolchain
upgrade and has to be read rather than re-recorded, to guard against a leak
nobody has yet produced. Rejected: **both rules at two severities**, which buys
the same coverage and hands the release gate two outcomes to interpret instead
of one. Either remains available the day a leak of the second kind appears;
neither is worth its upkeep before then.

### DG-REPRO-B - where the version comes from

**Governs:** `CMakeLists.txt` · **Status:** in force

Resolved: **`project(... VERSION)` stays the single hand-set source, and only
the commit is derived.**

`PROJECT_VERSION` already exists, and it is already the name
`BUCHAR/INSTALL-2` will consume for `out/install/<version>/` and the VSIX
filename. A second place to write the number would be a second place to forget
it. CMake derives the commit beside it at configure time and writes both into
one generated translation unit, which `version`/`--version` states.

Rejected: **a root `VERSION` file**, readable by a packaging script without
invoking CMake. That convenience is real but small, and it buys two files that
must agree. Rejected: **`git describe --tags`**. This repository carries no
tags, so it would decide a tagging policy as a side effect of wanting a version
string, and would still need a fallback for a tagless or `.git`-less tree.

**Amended (2026-09-28): a build number is derived beside the commit.**
`git rev-list --count HEAD` - the commits reachable from what was built - is
printed by `version` as `build <n>`. The gate's sentence stands with one word
changed: the *version* stays hand-set, and now two facts are derived rather
than one.

It is allowed because it is derived. A counter written into `CMakeLists.txt`
and bumped by a hook - which is the form the request first took - would dirty
the worktree on every commit, need a commit of its own to record the bump, and
conflict on one line at every merge. A count over the commit graph has none of
that and keeps this phase's own property exactly: two worktrees at one commit
compute the same number, so they still produce identical bytes.

What it buys is ordering. Two releases compare by a number rather than by a
hash nobody can rank without the repository, which is what a support question
actually asks. What it costs is that the number is branch-relative: it counts
from HEAD, so it is monotonic on `main` and `integration` and is
integration's count plus N on a phase branch, where two parallel branches can
collide. Counting from `main` instead was rejected - it would make a phase
build report the release line's number, which is a more misleading answer than
an ambiguous one. A release is cut from the release line, where the question
has one answer.

Rejected: **a tagless `git describe`-style ordinal**, for the reason the
original resolution gives - this repository carries no tags and a version
string should not decide a tagging policy. Rejected: **a timestamp**, which
orders builds rather than commits and breaks reproducibility outright.

**Configure time rather than build time** is the part of this worth
remembering. A build-time stamp would relink every CLI on every build to re-read
one string, and it would still be wrong for the case that matters: a commit is
normally made *after* the build that produced it, so a binary names its parent
commit either way. The rule that follows is a release-procedure rule, not a
code one — re-run `cmake --preset ...` before a release build, and the recorded
commit is the one being released.

### DG-INSTALL-8-A - the release number is derived from the commit days, like the build number

**Governs:** `CMakeLists.txt` · **Phase:** `BUCHAR/INSTALL-8` · **Resolved:** 2026-11-14 · **Status:** in force

The request: a build number that rises on every stable build in the integration
worktree, and a release number that rises when a build runs on a new day.

Resolved: **(A1) both are derived from Git at configure time, and the release
number is a new field.** The build number stays `git rev-list --count HEAD`,
which already rises with every commit integration receives. The release number
is the number of distinct days that carry a commit reachable from HEAD, by
committer date in the zone each commit recorded (`--date=short`, never
`short-local`, so the machine's zone cannot change it). It rises on the first
commit of a new day. `version` prints it as `release <n>` above `build`, and
`project(... VERSION)` stays hand-set, as DG-REPRO-B requires. Neither needs
to know which worktree or preset it is in, because the same commit gives the
same answer everywhere. That keeps DG-REPRO-B's property: two worktrees at one
commit produce identical bytes. At resolution the count was 192 against 1719
commits.

The cost is the literal request. Rebuilding one commit on a new day changes
neither number. That is the point: the number names what was built, not when.

Rejected: **(A2) a stored counter bumped by every stable build in the
integration worktree, with the release number from the build-time clock.** It
breaks reproducibility outright: two builds of one commit differ in bytes. It
moves the stamp to build time, so every build relinks every executable to
re-read one string, which is the cost DG-REPRO-B declined. And it needs a home
that survives cleaning, which neither `out/` nor `local/` is by contract.

Rejected: **(A3) today's date at configure time as the release number.** It is
reproducible only within a day, and DG-REPRO-B already rejected a timestamp
because it orders builds, not commits.

### DG-INSTALL-9-A - the release version's patch is the release number

**Governs:** `CMakeLists.txt` · **Phase:** `BUCHAR/INSTALL-9` · **Resolved:** 2026-11-15 · **Status:** in force

The request: name the install images, the packages, the installer and the web
export by a version computed from INSTALL-8's derived numbers, so that no
release step copies a version by hand.

Resolved: **(A1) `<major>.<minor>.<release>`, where `project(... VERSION)`
hand-sets major and minor and the patch is the release number.** It amends
`DG-REPRO-B` a third time: the hand-set half shrinks to two fields, and the
version is otherwise derived on `DG-INSTALL-8-A`'s terms, so two worktrees at
one commit still name the same version and produce identical bytes. CMake
writes it as `BUCLE_BUILD_VERSION`, the one name every consumer reads -
`buildVersion()`, the default install prefix, `CPACK_PACKAGE_VERSION` and the
archive name - and `PROJECT_VERSION` is the hand-set half alone. Windows' file
version, which Inno stamps on the installer, is `<version>.<build number>`.
Outside a Git worktree the release number reads `unknown`, which no version
field accepts, so the patch reads `0` there. It was the only form valid
everywhere the string goes: SemVer, winget's `PackageVersion`, Inno's
`VersionInfoVersion` and a folder name. At resolution it read `0.1.194`.

What it costs: a version names a day, not a commit, so two cuts on one day
share it and the second replaces the first, as `--replace-image` and
`--replace` already did for the hand-set version. Publishing two releases on
one day will need a new day or a minor bump, because winget requires a new
version for each. Each release day leaves its own folders under `out/` and
under the site's `imports/`. A consumer that picks the newest by sorting names
as text breaks at the first three-digit patch, so `check_sandbox_install.py`
compares versions as numbers.

Rejected: **(A2) `0.1.0.<release>`, the release number appended as a fourth
field**, which leaves `DG-REPRO-B`'s hand-set string untouched. It is not a
SemVer version, and it lengthens every folder and file name for a field that
carries nothing the patch cannot.

Rejected: **(A3) SemVer build metadata, `0.1.0+r<release>`**. Inno's file
version must be numeric, so it needs a second string to keep in step with the
first, and `+` is awkward in file names and URLs.

Rejected: **(A4) keep the hand-set version and only automate how a recipe
reads it**. It removes the copying but not the request: the folders would not
move with the release line.

### DG-IP-M - a release binary names its private commit

**Governs:** `CMakeLists.txt` · **Phase:** `OTHER/IP-2` · **Resolved:** 2026-11-19 · **Status:** in force

The question: the build embeds `git rev-parse --short=10 HEAD`, and releases
are built in the private development repository, so a release binary names a
commit that no reader of the public repository can look up.

Resolved: **(C) the binary keeps the private hash, and the public commit's
`Private-Commit:` trailer links the two.** `git log --grep="Private-Commit:
<hash>"` in the public repository finds the public commit. No build wiring
changes; `docs/cli/version.md` tells the reader.

The rehearsal (`OTHER/IP-2` S4) measured what each option costs. A build of the
published tree printed `0.1.197`, build `1766`, commit `b79aec8c1e`; the same
content built privately names `bb2b8bf58f` under the same version and build
number, because the sync keeps every commit and every date (`DG-IP-H`). Only
the hash differs, and the trailer maps it exactly. The public route to a
release's source is its tag on the public `main` (`DG-IP-F`); the hash in a
binary chiefly serves whoever triages a report, who holds both histories.

Rejected: **(A) build releases from a public clone.** The installer image
bundles the SuperLU pack and the oneMKL adapter, whose sources `DG-IP-B`
withholds, so a public clone cannot produce it without a hybrid build or a
reopened `DG-IP-B`.

Rejected: **(B) a configure-time override carrying the public hash.** It adds a
path through the version wiring whose only failure is a hash that is silently
wrong, and a private build has nothing to check it against. C extends to B
later without reopening this gate.

## The build locates its toolchain through the environment

### DG-TOOLCHAIN-ROOT-1-A - the presets read the toolchain from two environment variables

**Governs:** `CMakePresets.json` · **Phase:** `BUCLE/TOOLCHAIN-ROOT-1` · **Resolved:** 2026-11-26 · **Status:** in force

Resolved: **(A) an environment variable the presets read, one per
installation.** `BUCLE_LLVM_MINGW_ROOT` names the LLVM-MinGW SDK, from which
the presets derive the compilers, `LLVM_DIR`, `LLD_DIR` and the program
sysroot. `BUCLE_MSYS2_ROOT` names the MSYS2 that supplies Ninja and Python. The
two release presets keep their names and stay the only ones. A machine that
sets both to the paths the presets used to name expands to byte-identical cache
values, so its build trees reconfigure without a cache reset.

Three facts decided it, each checked against CMake 4.4:

- **`CMakeUserPresets.json` cannot override a tracked preset.** A user preset
  with the same name is refused as `Duplicate preset`, so the override the
  README and the howtos described never existed. A reader could only add a
  preset under a new name.
- **An environment variable is the one mechanism every consumer reads the same
  way.** That means the presets (`$env{}`), `.vscode/launch.json`
  (`${env:}`), and the three tools that read the toolchain out of the presets
  rather than restating it.
- **An unset `$env{}` expands silently to an empty string.** So a check before
  `project()` reports the unset variable by name, rather than leaving CMake to
  report a missing `/bin/...` compiler.

`$env{}` rather than `$penv{}` keeps a user preset that inherits a release
preset able to supply the variables in its own `environment`, at no tracked
cost.

Two variables, not one parent root. The SDK and MSYS2 are independent
installations, and a parent root would prescribe the folder layout beneath it.

Rejected: **(B) `CMakeUserPresets.json` only**, because the tracked presets
would keep the host path, every reader would configure through a preset name
of their own, `.vscode/launch.json` would stay hardcoded, and each tool would
have to resolve inheritance chains across two files.

Rejected: **(C) the variable plus a documented user-preset recipe**, because it
adds a second documented route to the same value and gives the reader nothing
the variable alone does not.

Rejected: **(D) the variable with a built-in default to the maintainer's
paths**, because it keeps the host path in tracked files and needs a toolchain
file to carry the default. The preset `PATH` can carry no default at all. It is
also the fallback behaviour the agent policy excludes.

Rejected: **one root for the SDK, with Ninja and Python found on `PATH`**,
because it drops the MSYS2 Python that the build pins, and on the maintainer's
machines it could change which interpreter the build runs.
