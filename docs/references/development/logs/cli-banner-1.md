<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# CLI/BANNER-1 - the banner leaves standard output

**Commit:** `1c9ee662` (2026-10-15)

Every CLI - `bucle`, `buchar`, `pascalli`, `bubas` - printed its two-line
banner to standard output before dispatching any command. `buchar run` wrapped
the program's output in it, `buchar fmt main.bu > tidy.bu` wrote a file that did
not parse, and `--version` could not keep its documented promise that its first
line is the one to parse. The four CLIs now print the banner from one core
function, only from `version` and above the usage screen of a bare invocation.
Found by `DOCS/WEB-12`.

## Gates

The queue carried one gate. Surveying the code and other toolchains added two,
and the maintainer chose the recommended option of each. Their record is in
`docs/visions.md`, *A compiler's standard output belongs to what the user
asked for*.

- **DG-BANNER-1-A - only `version`/`--version` and the bare usage screen.** The
  GNU, gcc, rustc and go convention. Rejected: standard error on every command
  (the queue's recommendation), which keeps the copyright year in every error
  golden and turns a successful compile into a terminating error under Windows
  PowerShell 5.1's `2>&1` with `$ErrorActionPreference = 'Stop'` - the way
  `sandbox_gate.ps1` calls the compiler. Rejected: standard output except for
  `run` and `fmt`; and standard error with a `--nologo` switch.
- **DG-BANNER-1-B - one core `write_banner`.** Rejected: two hand-synchronised
  copies, which is what drifted in `OTHER/LICENCE-4`.
- **DG-BANNER-1-C - ASCII taglines.** The BUBAS and PASCALLI manifest
  `acronym` used U+2019, printed as `BUBASâ€™s` by a console in its OEM code
  page.

## What changed

| Piece | Where |
| --- | --- |
| `write_banner(os, title)`; `make_version_command(product, title)` states the banner below the version block | `include/bucle/cli/cmd/version_command.hpp`, `src/cli/cmd/version_command.cpp` |
| the fused CLI prints no banner at startup; passes its title to `version` and the bare usage screen | `src/tools/bucle/cli/main.cpp` |
| each cut CLI does the same with `<Language> - <acronym>` | `src/gen/templates/tools/main.tpl`, submitted to `languages/<lang>/tools/<lang>/cli/main.cpp` |
| ASCII apostrophe in the tagline | `languages/bubas/manifest.json`, `languages/pascalli/manifest.json`; 124 submitted generated files and 53 handwritten files that carried it in their banner |
| the banner workarounds are gone | `strip_bucle_banner` (`tests/harness/bucle_harness/process.py`, `languages/buchar.py`, `languages/behavior.py`); the banner entries of `COMPILE_LOG_CHROME`; `strip_banner` in the three `tests/<lang>/fmt/run_fmt.py` |

`version` now prints the product and version line first, then the block, the
banner, and the licence pointer. A bare invocation writes the banner and the
usage text to standard error, as it wrote the usage text before, and still
exits 0. Every other command writes nothing of its own to standard output. The
title is passed in by the CLI, so core names no language (LA1).

## Coverage

760 goldens lost exactly their first two lines: 579 `expected.error.txt`, 166
frontend `expected.tokens.txt`/`expected.ast.txt`, and the 15 BUBAS
`legacy/flat` goldens, which no harness runs. A script removed them only where
the copyright line was line 2 under a product line and occurred once; it
refused none. 17 of those goldens had CRLF in the worktree against an LF index,
and were written back as LF. Nothing else in any golden moved, which the full
parity run proves: with the harness's banner strippers deleted, every
`run` and compile-log comparison now sees raw standard output, so a banner
returning to it fails the corpus. No case was added.

## Files changed

- **Core:** `include/bucle/cli/cmd/version_command.hpp`,
  `src/cli/cmd/version_command.cpp`, `src/tools/bucle/cli/main.cpp`,
  `src/gen/templates/tools/main.tpl`.
- **Language (canonical):** `languages/bubas/manifest.json`,
  `languages/pascalli/manifest.json`.
- **Language (submitted):** the three `languages/<lang>/tools/<lang>/cli/main.cpp`
  and the BUBAS and PASCALLI generated products whose banner carries the
  tagline.
- **Language (handwritten):** 53 BUBAS and PASCALLI sources whose banner
  carried the tagline - the banner line only.
- **Tests:** `tests/harness/bucle_harness/process.py`,
  `tests/harness/bucle_harness/languages/buchar.py`,
  `tests/harness/bucle_harness/languages/behavior.py`,
  `tests/{buchar,pascalli,bubas}/fmt/run_fmt.py`, and 760 goldens.
- **Documentation:** `docs/visions.md` (the gate record); `docs/cli/version.md`
  (the printed block, the `build` field, where the banner prints);
  `docs/cli/run.md`; `docs/cli/gen.md`; `docs/todo.md` loses this phase, its
  empty section heading and its gate row; this log.

## Generated files regenerated

`bucle` was rebuilt in Dev first, because the cut CLIs in `out/generated` still
called the one-argument `make_version_command`. Then `bucle gen` and
`bucle submit --what all` ran for BUCHAR, PASCALLI and BUBAS. Submit promoted
exactly the tagline sweep and the three CLI mains: the 181 files it touched
under `languages/` are the ones the sweep and the template change predicted.

## Validated

- Dev and Stable built with no warnings.
- Dev, all six suites with `--strategy parity --jobs auto`: 2,220 cases, 0
  failures - BUCHAR frontend 201 and compile 1,490, PASCALLI 80 and 272, BUBAS
  30 and 147.
- Stable, the same six suites: the same counts, 0 failures.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: OK.
- From the shell, on all four Dev CLIs: `--version` prints the product line
  first and the banner beneath the block; a bare run writes nothing to
  standard output; `buchar run` emits only the program's bytes; and
  `buchar fmt main.bu > tidy.bu` writes a file that `buchar run` accepts.
- `render_snippet_docs.py --check`, `check_license_headers.py`,
  `git diff --check`: clean. `validate_agent_docs.py` stops on the
  `BUCLE/TYPE-SPELL-1` log's `pending` commit, which this branch inherits;
  with that one line repaired in place and then restored, it passes.
- `tests/<lang>/fmt/run_fmt.py`, both trees: BUCHAR 8, PASCALLI 3 and BUBAS 4
  cases fail - every case, before and after this phase. See below.

## Remaining risk

- **The formatter goldens fail, and not because of the banner.**
  `OTHER/LICENCE-4` gave each `tests/<lang>/fmt/` source its seven-line file
  banner and left the `.fmt.golden` files without it. The formatter moves that
  leading comment block to the end of its output, and in PASCALLI and BUBAS
  joins it to the last line. Every diff is that block and nothing else. The
  removed `strip_banner` stripped only a CLI banner at the head, so it never
  hid this. It is a formatter defect - a leading comment does not stay
  leading - and needs its own phase.
- No test pins the shape of `version`'s output or the bare usage screen. The
  four CLIs share the code, so they cannot differ from each other; a change to
  that code is visible only to a reader of `docs/cli/version.md`.
- Typographic apostrophes in ordinary comments elsewhere in the tree are prose
  and were left alone (DG-BANNER-1-C).
