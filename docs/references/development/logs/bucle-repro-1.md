<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/REPRO-1 - a reproducible compiler binary that can name itself

**Commit:** `d4fe0dc1` (2026-09-24)

Two defects a release is the first thing to expose. A binary that carries the
directory it was built in is not reproducible and publishes the maintainer's
layout to whoever receives it; a binary that carries no version and no commit
cannot answer the first question a support or audit conversation asks. Both are
closed.

## What the leak actually was

The queue entry named `-ffile-prefix-map` as the remedy and that is half of it.
Clang records the build location twice, by two mechanisms, and the flag reaches
only one.

1. **`source_filename`** in the bitcode module is the input path *exactly as
   spelled on the command line*. No flag rewrites it. It is absolute because
   `bucle_add_runtime_fragment` passed `${CMAKE_SOURCE_DIR}/...` to clang.

2. **`!DIFile(filename:, directory:)`**, which clang emits even here, where
   there is no `-g` at all and the compile unit reads
   `emissionKind: NoDebug`. Its `directory:` is the compilation working
   directory - the build tree - and its `filename:` is the source path.
   `-ffile-prefix-map` rewrites both.

So the remedy is both halves together: `-ffile-prefix-map=<source root>=.`, and
the source passed **relative** to a `WORKING_DIRECTORY` at the repository root.
Either alone leaves a path behind. Mapping to `.` rather than to a synthetic
root keeps the surviving string a path a reader can follow from a checkout.

Measured by `check_reproducible_paths.py` on a stable tree built from the
`integration` baseline, before the change: 69 occurrences of the build root in
`buchar.exe` - the figure the queue entry carried - 84 in `bucle.exe`, 39 in
`pascalli.exe`, 36 in `bubas.exe`, and three in every fragment's bitcode. After
it: zero in all seven executables of both trees.

**Two builds of one commit from two directories now agree byte for byte**, and
that was measured rather than assumed. Four fragments were recompiled from a
copy of their sources rooted at a wholly different path
(`C:/Users/.../buchar-elsewhere`) with the same flags: every `.bc` came out
byte-identical to the one in the build tree. The negative control holds too -
drop the flags and the same compile differs.

**The flags change no code.** Compiling four fragments with and without
`-ffile-prefix-map`, everything else equal, the disassembled IR is identical
apart from `source_filename` and `DIFile`. This matters for reading the
validation below: nothing this phase did can move an instruction.

## What the path scan refuses, and why not more

`DG-REPRO-A`. The queue entry asked for a scan that "fails on an absolute
path", and measurement showed that rule cannot pass and never could. Every
binary here also carries the path where llvm-mingw itself was built, out of the
prebuilt mingw-w64 CRT and libc++abi archives: 87 occurrences in `buchar.exe`
*after* this phase, and 69 in `example_lexer_text.exe`, which embeds no runtime
fragment at all. That second number is the proof they are the toolchain's and
not ours. A drive-rooted-string scan also matches compressed and relocation
bytes.

`tests/runtime/check_reproducible_paths.py` therefore refuses the repository
root and the build tree root, in every spelling and in both UTF-8 and UTF-16LE,
over every file in `bin/Release` plus the fragment bitcode. The bitcode is not
shipped and cannot fail a release on its own; it is scanned so that a
regression names the fragment that caused it rather than only the executable
that embedded it. The rejected alternatives are in `docs/visions.md`.

No `__DATE__` or `__TIME__` existed in the tree and none was added.

## The version surface

`DG-REPRO-B`. `project(... VERSION)` stays the single hand-set source - it is
already the name `BUCHAR/INSTALL-2` will consume for `out/install/<version>/` -
and CMake derives the commit beside it at configure time, `-dirty` measured
over tracked files only. Both are written into one generated translation unit
so a changed commit recompiles one small file rather than the compile engine
beside it.

`version` is a subcommand on the `licence` pattern: one implementation that the
fused CLI and every cut CLI register, so two binaries from one build cannot
disagree. `--version` and `-V` map to it in `main` rather than duplicating it.
The product name is passed by each `main` as a literal, because it is a
compile-time fact of that binary - a copy someone renamed is still the same
build.

**A cut CLI's `main.cpp` is generated**, and the registration belongs in
`src/gen/templates/tools/main.tpl`, not in the three submitted copies. This was
got wrong first and the repository caught it: the three files were edited by
hand, and `test.py idempotence` reverted all three, because they are indexed in
`generated_files.json`. The template already carried `{{BINARY_NAME}}`, so no
emitter value was needed - the change is template text alone, regenerated and
submitted, and the three submitted files then differ by exactly the seven lines
the template gained. The fused CLI's `main.cpp` is handwritten and is edited
directly.

**The startup banner was deliberately left alone.** It appears in hundreds of
`expected.error.txt` goldens, so putting a commit in it would make the entire
golden corpus commit-dependent. That is settled by the evidence, not a
preference.

**The commit is a configure-time fact**, so a binary names the commit its build
tree was configured on. A build-time stamp would relink every CLI on every
build and still be wrong for the case that matters, since a commit is normally
made after the build that produced it. The rule this leaves is a
release-procedure rule: re-run `cmake --preset ...` before a release build.

## Files changed

* `CMakeLists.txt` - the build-identity block (commit derivation,
  `configure_file`); `-ffile-prefix-map`, the relative source and
  `WORKING_DIRECTORY` in `bucle_add_runtime_fragment`, with a `FATAL_ERROR`
  for a source outside the repository; the two new sources in
  `bucle_cli_cmd_engines`.
* `include/bucle/build_info.hpp`, `src/cli/cmd/build_info.cpp.in` - new.
* `include/bucle/cli/cmd/version_command.hpp`,
  `src/cli/cmd/version_command.cpp` - new.
* `src/tools/bucle/cli/main.cpp` - the fused CLI, handwritten: registers
  `version`, maps `--version`/`-V`.
* `src/gen/templates/tools/main.tpl` - the same, for every cut CLI, which is
  where it belongs because those `main.cpp` files are generated.
* `languages/{buchar,pascalli,bubas}/tools/*/cli/main.cpp` - submitted output
  of that template, +7 lines each.
* `tests/runtime/check_reproducible_paths.py` - new.
* `docs/cli/version.md` - new; `docs/cli/readme.md`, `docs/cli/buchar.md`,
  `docs/cli/pascalli.md`, `docs/cli/bubas.md` - the command lists.
* `docs/visions.md` - `DG-REPRO-A` and `DG-REPRO-B`.
* `docs/references/phases/buchar-install.md` - four stale statements about the
  path scan and the version, which INSTALL-2 and INSTALL-3 read.
* `ROADMAP.md` - one bullet under *The compiler*.
* `docs/todo.md` - phase removed, residue sorted, wave plan corrected.

## Generated files regenerated

`bucle gen --language {buchar,pascalli,bubas}` before the first Dev build, as
policy requires, and again after the template change - the build re-embeds a
`.tpl`, so the generator was rebuilt first. Then
`bucle submit --language <lang> --what all` for all three: 66, 76 and 51 files
promoted, of which one per language actually differs. `test.py idempotence`
reports all three trees equivalent afterwards.
`out/docs/phase_index.md` regenerated.

## Validated

Both release presets configured and built clean, Dev and Stable.

| Gate | Result |
| --- | --- |
| `check_reproducible_paths.py` (dev) | 98 files, 0 carrying a build path |
| `check_reproducible_paths.py` (stable) | 98 files, 0 carrying a build path |
| the same, against the pre-change stable tree | correctly **fails**, 4 executables and 31 bitcode files |
| buchar compile, parity | 1194 passed, 0 failed |
| buchar frontend, parity | 195 passed, 0 failed |
| pascalli compile, parity | 259 passed, 0 failed |
| pascalli frontend, parity | 79 passed, 0 failed |
| bubas compile, parity | 142 passed, 0 failed |
| bubas frontend, parity | 30 passed, 0 failed |
| `check_examples.py` | 53 of 53 |
| `check_runtime_fragments.py` | mechanism holds |
| `check_runtime_ownership.py` | invariant holds |
| `check_runtime_abi.py` | 537 described symbols against the 500-symbol baseline |
| `check_vocabulary_agreement.py` | 516 symbols across 31 fragments agree |
| `check_license_notices.py` | 89 checks |
| `check_clean_machine.py` | the installed compiler needs nothing but itself; host-tool absence skipped, as always outside Sandbox |
| `test.py idempotence` (all three languages) | 66, 76 and 51 indexed files match the stable tree, after the template change was submitted |
| `validate_agent_docs.py` | OK |
| `check_program_target.py` | import tables and EVEX **pass**; mnemonic vocabulary **FAILS** - see below |
| `check_license_headers.py` | **FAILS** on one pre-existing file - see below |

### `check_program_target.py` - the mnemonic baseline fails, and not from here

Checks 1, 3 and 4 pass: five import sets over the allowlist, the three
statements of `x86-64-v3` agree, and no EVEX-encoded instruction is emitted.
Check 2's pinned vocabulary fails with eleven mnemonics outside it: `fldl`,
`fstp`, `fstpl`, `fxch`, `movbeq`, `notb`, `orw`, `rolw`, `shrxl`, `vpcmpeqb`,
`xorw`.

It is pre-existing, on three independent grounds:

1. This phase cannot move an instruction. The prefix-map flags were measured to
   leave the IR identical apart from path metadata, above.
2. `program_instruction_baseline.json` was last recorded at
   `BUCLE/RUNTIME-14`, against **869** emitted programs. This run built
   **1113**. Two hundred and forty-four programs have been added since the
   baseline was taken.
3. The x87 group (`fldl`, `fstp`, `fstpl`, `fxch`) and `vpcmpeqb` are the
   shapes a float formatter and a byte scanner emit, and `BUCHAR/7-16` added
   exactly those in its PDF writer. Its log does not record a
   `check_program_target.py` run.

**It was deliberately not re-recorded.** The baseline is a regression detector
whose diff is meant to be read rather than re-recorded reflexively, and
re-recording here would silently absorb another phase's codegen change under
this phase's name. It is reported for the maintainer to route.

### `check_license_headers.py` - one pre-existing file

`docs/references/development/logs/pascalli-test-3.md` carries neither SPDX tag.
It arrived at `ad3bb31d` and is untouched by this phase; the `integration`
baseline fails this checker. Every file added here passes it. Not fixed, as
unrelated cleanup.

## Remaining risk

* **The toolchain's own build path still ships in every binary** - 87
  occurrences in `buchar.exe`, out of the prebuilt mingw-w64 and libc++abi
  archives. Nothing in this repository can remove them short of rebuilding
  llvm-mingw with the same flag. `BUCHAR/INSTALL-4` should know this before it
  signs anything: reproducibility now holds for this repository's contribution
  and not for its toolchain's.
* **Byte-identity was measured at the fragment, not at the executable.** Four
  fragments compiled from a different root are byte-identical, and no
  executable of either tree contains a build path. Whether two full builds from
  two worktrees link to identical executables was not measured, and linker
  ordering and archive timestamps are the usual remaining sources.
* **The recorded commit is a configure-time fact** and will name the parent
  commit unless a release build re-configures first. That is a procedure the
  release owes, enforced by nothing.
* **`check_reproducible_paths.py` answers only for paths rooted where this
  build is rooted.** A hardcoded absolute path of some other shape - an install
  prefix, a user directory - would pass it. `DG-REPRO-A` records the vendor
  baseline that would catch it and why it is not worth its upkeep yet.
* The `read_sparse` finding from the runtime follow-ups is untouched and still
  open.
* **Noticed in passing, not this phase's subject:** running the BUCHAR compile
  corpus leaves `energy.buex` and `force.buex` in the repository root. The
  snapshot cases write them relative to the process working directory, which is
  the repository root under the harness. They were deleted here; the harness
  behaviour is unchanged and will produce them again.
