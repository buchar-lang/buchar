<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/LICENCE-5 - notices, the compiler-output policy, and a check behind them

**Commit:** `6a36fcf3` (2026-09-21)

Stage L5 of the `OTHER/LICENCE` campaign. It resolves `DG-LICENCE-F` and
`DG-LICENCE-G`, writes the two notices and the compiler-output policy, makes
the sysroot's licence texts mandatory, adds a `licence` subcommand to every
binary, and adds the checker that keeps all of it true. Reasoning for both
gates is in `docs/visions.md` under DT4; this log records what was built and
the two things the L1 audit had wrong.

## What fixing the component list decided

The gate as written was about where the compiler-output statement lives.
Establishing the list first turned that into a smaller question, because the
list has exactly one obligation in it.

An `--emit exe` program contains the user's code, this project's runtime
module, the LLVM Project's compiler-rt builtins and libunwind, the mingw-w64 C
runtime, and mingw-w64's Win32 and UCRT import stubs. The LLVM Exception
waives attribution for the second and third, because embedding them *is*
compiling and that is the case the exception names by its own words. It does
not reach mingw-w64, whose runtime carries a binary-redistribution condition.
So the policy is one sentence plus one file name.

The list was read from the two places that decide it - `_MG_SYSROOT_FILES` in
`CMakeLists.txt` and the `defaultLibs` array in the generated `toolchain.json`
beside the staged sysroot - rather than from the build recipe's prose. The
static-link claim underneath it was measured the same way: `llvm-objdump -p`
over a built `bucle.exe` reports imports from `api-ms-win-crt-*`, KERNEL32,
ADVAPI32, SHELL32, ole32 and ntdll and from nothing else, which is what makes
"everything else is in the file" a measurement instead of an inference.

## The asymmetry, which is why there are two notices

**The exception covers compiling, not linking.** Its operative sentence is
"if, as a result of your compiling your source code, portions of this Software
are embedded into an Object form of such source code". Linking LLVM into a
compiler is not that.

So the compiler's *output* is unencumbered while the compiler *executable* is
not: `bucle.exe` links LLVM, LLD, libc++, libunwind and compiler-rt as
ordinary libraries, and Apache-2.0 section 4 applies to it in full, to the
LLVM Project's code and to this project's alike. Neither the concept document
nor the L1 audit reaches this, and it inverts the intuition the campaign has
been working with - the compiler's own binary is the stricter case, not the
looser one.

That is why `NOTICE` and `NOTICE-COMPILED-PROGRAM.txt` are two files rather
than one document with two sections. A single file would have had to qualify
every sentence with which case it meant, and the audience for each is
different: a distributor of the compiler, and a user of it shipping their own
program.

## Two things the audit had wrong

**mingw-w64's terms are in the toolchain.** Finding B recorded that
mingw-w64's `COPYING`, `DISCLAIMER` and `DISCLAIMER.PD` "are not present
anywhere in the configured toolchain root" and live only in the mingw-w64
source tree llvm-mingw builds from. They are present, under
`x86_64-w64-mingw32/share/mingw32/`, as `COPYING`,
`COPYING.MinGW-w64-runtime.txt`, `COPYING.MinGW-w64.txt`,
`COPYING.winpthreads.txt` and `COPYING.winstorecompat.txt`. The audit looked at
the root only.

That correction is what let `DG-LICENCE-G` be decided the strict way. Staging
mingw-w64's terms was expected to be a vendoring exercise - copying a text into
this repository and owning its freshness - and it is instead a `file(COPY)`
from a path the build already computes. The second of those files is the one
mingw-w64 wrote for this exact case, and says so: *"if you create binary
packages of your software with MinGW-w64, you can simply copy
COPYING.MinGW-w64-runtime.txt into your package to fulfill the license
requirements of the MinGW runtime."* Its siblings are not staged, because
`COPYING.MinGW-w64.txt` covers mingw-w64 itself rather than binaries built with
it, and winpthreads and winstorecompat cover code that is not in the link.

The correction is written into finding B in the specification and into
`docs/legal/compiler-output.md`, not left in this log, because the claim it
replaces is the reason the gate existed.

**`DG-INSTALL-1-E` does not close here.** The specification had L5 closing it
by handing over the notice obligations. The obligations are delivered, but
whether provider packs are redistributed is a packaging decision with a licence
input, not a licence decision with a packaging consequence - and deciding it
here would have been this campaign making a call in `BUCHAR/INSTALL-1`'s
subject. `buchar-install-1.md` now carries the three facts that bear on it: an
external provider is a run-time DLL and appears in neither notice;
`providers/superlu/licenses/` already states and machine-verifies what a
SuperLU pack contains; and Intel's oneMKL terms are unreviewed and nothing here
reviews them.

## Authored notices, verified against the artefacts

`DG-LICENCE-G`'s first half asked whether the notices are authored or
assembled. Assembling them would move the drift rather than removing it: a
build step concatenating verbatim texts under an authored preamble guarantees
the shipped notice matches a manifest, and the manifest is hand-written too.
The failure mode is identical and the machinery is real.

What closes it is reading the artefacts.
`tests/runtime/check_license_notices.py` asks five questions of a built tree:

1. is every file `NOTICE` promises actually staged and non-empty;
2. is every file in the staged sysroot classified by a component group and
   named in the compiled-program notice;
3. does `toolchain.json`'s `defaultLibs` resolve entirely into those groups;
4. is each staged verbatim text the text it is presented as, rather than an
   empty or truncated file that passes an existence test;
5. does every licence identifier in use have a text in `LICENSES/`, and the
   reverse.

Question 1's expected list is *parsed out of* `src/cli/cmd/licence_command.cpp`
rather than restated, so the compiler's own report and the checker cannot come
to disagree. The classification in question 2 is an allowlist, not a pattern,
for the reason `check_runtime_fragments.py` uses one: a file nobody anticipated
fails and gets classified by whoever added it.

The checker's negative controls were run rather than assumed. Hiding
`COPYING.MinGW-w64-runtime.txt` from the staged sysroot, hiding `COPYRIGHT`
from `licenses/`, and overwriting `cxxopts.licence.mit` with the word
"truncated" produced six failures naming each defect, including the
unclassified-file case from the renamed file left behind. Restoring the three
returned the run to 87 passing checks. A check that has never failed is a
check that has proved nothing, which is the same argument `dgstrf` is the
positive control for in `check_direct_providers.py`.

## The staging is as strict as the libraries, and no stricter

`LICENSE.TXT` and `COPYING.MinGW-w64-runtime.txt` are now members of
`_MG_SYSROOT_FILES`. A toolchain missing either sets `_MG_MISSING`, stages no
sysroot at all, and leaves `--emit exe` failing at run time with a diagnostic -
the same severity the twelve libraries and three CRT objects already carry. The
`if(EXISTS "${_MG_ROOT}/LICENSE.TXT")` copy it replaces was a silent no-op,
which is the defect the gate names.

A `FATAL_ERROR` was considered and is the opposite mistake. A configure that
dies over a text file while merely warning about a missing `libmingwex.a` is a
rule whose reason nobody will remember in a year, and the inconsistency would
invite someone to relax the wrong one. A sysroot without its notices is
unusable in the same way and for the same reason as one without `crt2.o`.

The project's own eleven files stage separately into `licenses/` beside the
executables - the layout `BUCHAR/INSTALL-1`'s S2 image already names - by
`configure_file(... COPYONLY)`, so editing a notice and re-running CMake
restages it. That block does use `FATAL_ERROR`, and the asymmetry is
deliberate: a missing toolchain file is a property of someone's machine, while
a missing `NOTICE` is a defect in this repository.

## One command, four binaries, one implementation

`licence` is the only subcommand with no language dimension and no per-CLI
variation, so it lives in `bucle_cli_cmd_engines` as
`src/cli/cmd/licence_command.cpp`, and the fused CLI and all three generated
cut CLIs register the same factory. Emitting a per-language copy through
`emit_tools.cpp`, as the other five commands are, would have put three
identical licensing statements into the submitted tree with nothing to keep
them equal - the drift this gate exists to prevent, one level in.

That also kept the generator change minimal. The registration is fixed
scaffold text with no computed part, so it belongs in `main.tpl` by the
repository's own rule, and no emitter variable, template key or manifest record
was added. Regeneration changed exactly three files: the three cut-CLI
`main.cpp` files, five lines each.

The command prints three statements and a presence table over the thirteen
files a distribution should carry, each resolved relative to the running
executable by the same `GetModuleFileNameW` path `compile_engine.cpp` and the
LLVM pipeline use for the sysroot. The table is the reason it is a command
rather than a `README` section: a summary that named files without saying
whether they are there would be the same silent no-op the build just lost.

It is spelled `licence`, matching `third_party/*/licence.mit` and the
campaign's own name, and no `license` alias is registered - change discipline
rule 15 forbids a compatibility layer the phase contract does not require, and
`LICENSE`/`LICENSES/` keep the other spelling only because REUSE and SPDX fix
those file names.

## Files changed

Authored:

- `NOTICE` - what a redistributed compiler binary contains, the files that
  ship with it, and why the exception does not apply to it. Names the four
  attributions nested inside `nlohmann/json`, including the "2018 The Abseil
  Authors" block carried under an MIT tag over a comment stating the Abseil
  original is Apache-2.0, which finding A said a bare "nlohmann/json, MIT"
  would understate.
- `NOTICE-COMPILED-PROGRAM.txt` - what an emitted program contains, that this
  project asks nothing, and the one mingw-w64 obligation with the file that
  discharges it. Written to be copied into a user's own distribution.
- `docs/legal/compiler-output.md` - the policy, the component table, the
  audit correction, and the three mechanisms that keep the statement true.
- `docs/cli/licence.md` - the command reference.
- `include/bucle/cli/cmd/licence_command.hpp`,
  `src/cli/cmd/licence_command.cpp` - the shared subcommand.
- `tests/runtime/check_license_notices.py` - the checker.

Edited:

- `CMakeLists.txt` - the two notice texts join `_MG_SYSROOT_FILES` and are
  copied unconditionally; `src/cli/cmd/licence_command.cpp` joins
  `bucle_cli_cmd_engines`; a new `bucle_licence_set` target stages the eleven
  project licence files into `licenses/` beside the executables.
- `src/gen/templates/tools/main.tpl`, `src/tools/bucle/cli/main.cpp` - register
  the command.
- `COPYRIGHT` - the closing section now names the two notices and states the
  linking-is-not-compiling asymmetry rather than promising that a distribution
  says something.
- `docs/readme.md`, `docs/cli/readme.md`, `docs/cli/buchar.md`,
  `docs/cli/pascalli.md`, `docs/cli/bubas.md` - index the new pages and list
  the command everywhere the other five are listed.
- `docs/visions.md` - `DG-LICENCE-F` and `DG-LICENCE-G` per DT4.
- `docs/references/phases/other-licence.md` - status, finding B's correction in
  place, both gates resolved, L5 recorded.
- `docs/references/phases/buchar-install-1.md` - the licence inventory is taken
  and the S2 `licenses` component has a content; `DG-INSTALL-1-E` keeps the
  decision and gains the three facts that bear on it.
- `docs/todo.md` - the campaign entry and the `DG-INSTALL-1-E` row.

## Generated files regenerated

`bucle gen --language <lang>` and `bucle submit --language <lang> --what all`
for `buchar`, `pascalli` and `bubas`: 66, 76 and 47 files promoted. Three
differ from their previous content -
`languages/buchar/tools/buchar/cli/main.cpp`,
`languages/pascalli/tools/pascalli/cli/main.cpp` and
`languages/bubas/tools/bubas/cli/main.cpp` - five lines each. The rest are
byte-identical.

## Validated

- `cmake --preset llvm-mingw-release-dev` and
  `cmake --build --preset build-llvm-mingw-release-dev`: clean, no warnings.
  Built twice, once to produce the `bucle.exe` carrying the new template and
  once after submitting what it generated, then a third time to restage an
  edited `COPYRIGHT` - which is also the test that `configure_file(COPYONLY)`
  tracks a notice's content rather than only its existence.
- `cmake --preset llvm-mingw-release-stable` and
  `cmake --build --preset build-llvm-mingw-release-stable`: clean.
- All six language suites, `--strategy parity --jobs auto`, on **both** trees:

  | Suite | dev | stable |
  | --- | --- | --- |
  | buchar compile | 1175 / 0 | 1175 / 0 |
  | buchar frontend | 190 / 0 | 190 / 0 |
  | pascalli compile | 109 / 0 | 109 / 0 |
  | pascalli frontend | 36 / 0 | 36 / 0 |
  | bubas compile | 19 / 0 | 19 / 0 |
  | bubas frontend | 16 / 0 | 16 / 0 |

- `python tests/harness/test.py idempotence --language <lang> --build dev` for
  all three: OK, with Dev/Stable equivalence confirming 66, 76 and 47 indexed
  files match the stable tree.
- `python tests/runtime/check_license_notices.py`: 87 checks pass on `dev` and
  on `stable`.
- The checker's negative controls, run rather than assumed. Hiding
  `COPYING.MinGW-w64-runtime.txt`, hiding `licenses/COPYRIGHT` and truncating
  `licenses/cxxopts.licence.mit` produced six named failures including the
  unclassified-file case; restoring them returned the run to green. Separately,
  a `LICENSES/BSD-3-Clause.txt` that no statement refers to was caught by
  question 5 and removed.
- `bucle licence`, `buchar licence` from the shell: the statement prints and
  all thirteen files report `[ ok ]` in both trees. Exit codes verified
  directly rather than through a pipe: `0` for the summary and for `--help`,
  `2` for an unexpected argument.
- **Every component `NOTICE` claims is in the binary was verified by symbol,
  not by inference.** Over the built `bucle.exe`: `llvm-objdump -p` reports
  imports from `api-ms-win-crt-*`, KERNEL32, ADVAPI32, SHELL32, ole32 and
  ntdll and nothing else, and `llvm-objdump -t` finds 17,045 `_ZNSt3__1`
  symbols (libc++), 831 `_ZN3lld` symbols, 38 libunwind symbols, 47
  `__mingw_*`/`mainCRTStartup` symbols, and the compiler-rt builtin the link
  actually needs.
- `python tests/docs/validate_agent_docs.py`: OK.
  `python tests/docs/generate_phase_index.py`: 469 phases, `LICENCE-5` listed
  as `pending`. `python tests/docs/sync_log_metadata.py --check`: no repair
  owed, as expected for an uncommitted phase.
- `git diff --check`: clean. No file changed its line endings; every authored
  file and the three regenerated cut-CLI mains are LF, confirmed with `file`
  and against `git show HEAD:<path>`.

## Remaining risk

- **Nothing here is a legal opinion.** The campaign says so and it bears
  repeating at the stage that writes the notices: the wording of the output
  statement and of both notices should be read by a qualified person before
  publication. The component lists are measurements and are defensible; the
  sentences drawn from them are not reviewed.
- **The checker knows one target.** `SYSROOT_COMPONENTS` and
  `VERBATIM_MARKERS` are written for `x86_64-windows-ucrt`. A second target
  triple would need its own component map, and until it had one the checker
  would pass while saying nothing about it - the one place its allowlist
  discipline does not hold, because the allowlist is over files within a
  target rather than over targets.
- **The staged set is not the installed set.** `BUCHAR/INSTALL-1`'s S2 image
  does not exist yet, so the `licenses/` layout is validated in a build tree
  only. Running this checker against the installed image is an S3 obligation
  and is now recorded in that specification.
- **`third_party/` currency is unverified.** The notice states nlohmann/json
  3.12.0 and cxxopts 3.3.1, read from the vendored headers' own version
  macros, and neither was compared against upstream. A vendored header updated
  without its notice being updated would pass every check here. The nested
  Abseil relabelling is recorded as upstream's rather than resolved, which is
  the honest position but is not a clearance.
- **Question 5's scope is the directory statements, not the tree.** It reads
  `COPYRIGHT`, `LICENSE` and the five directory statements, so an SPDX tag
  stamped into a source file with an identifier that has no text would not be
  caught here. That is `tests/docs/check_license_headers.py`'s subject at L7.
- **The oneMKL provider remains unreviewed** and `DG-INSTALL-1-E` is
  deliberately left open.
