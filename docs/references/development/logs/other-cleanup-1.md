<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/CLEANUP-1 - the obsolete examples and scripts retired, and the lexer specification's INI form removed

**Commit:** `4231b3d4` (2026-11-17)

**Kind:** other-maintenance

**Features:** none

Seventeen tracked files the maintainer considered obsolete were measured for
anything not held elsewhere, and removed. The one thing that was unique - the
only reader of the lexer specification's INI form - was first moved into a
check under `tests/`; that check found the format wrong and lossy, and the
maintainer removed the format instead (DG-CLEANUP-1-A).

## What was removed, and why nothing is lost

- **`src/scripts/windows/config/`** (1 file). It set `BUCHAR_LANGS` and
  `BUCHAR_LANG_BUCHAR_SOURCE`, which no CMake file reads any more, and printed
  a raw `cmake -S/-B` with a generator no preset uses.
- **`src/scripts/windows/generators/`** (6 files). Wrappers of
  `bucle gen --language <lang>` and `bucle submit --language <lang> --what all`,
  the commands the agent policy, the session router and `docs/cli/` document.
- **`src/scripts/windows/tests/`** (7 files). `test_buchar_syntax.bat` ran the
  command `tests/buchar/scripts/windows/test_bucle_lex_syntax.bat` runs; the two
  parse scripts are covered by `test_bucle_parse_{hardcoded,dynamic}.bat` and
  the frontend harness; the two generation scripts passed partial-generation
  flags `docs/cli/gen.md` documents; the two lexer scripts only ran the
  examples below.
- **`src/examples/`** (3 files) and the `BUCLE_BUILD_EXAMPLES` option with its
  block in `CMakeLists.txt`. The two lexer demonstrations duplicated `bucle
  lex`. The third was the INI round trip, below.

`DG-UPDATE-6-B` governs `src/scripts/windows/config/` and stays as recorded,
with its routing row: DR6 keeps a record's governing path in its old spelling,
and its rule - the Dev tree active, the Stable one a commented line - still
describes the scripts that remain. The measurements in `docs/decisions/build.md`
and `check_reproducible_paths.py` that name `example_lexer_text.exe` are
evidence as it was taken and were left alone.

## The INI form of the lexer specification

`bucle gen` wrote a lexer specification as INI for a manifest naming
`generator.lexer.out.ini`; every manifest in the tree left the key empty, and
`readLexerSpecsIni` had one caller, the example. The round trip was first
moved into `tests/lexer/` - a driver reading, writing and re-reading the INI
`gen` wrote for two fixture languages and one hand-written INI, against
golden files - and that check found two defects:

- **The INI was not the specification.** Its terminals agreed with the
  generated C++ lexer, but `exportLexerSpecIni` built the rest from the catalog
  alone: `HandleDirectives` and `SkipCommentsToWhitespace` were the catalog
  builder's constants, and no include path or delimiter was written, where the
  generated lexer takes all four from the manifest and the grammar's `#lexer`
  lines.
- **The writer did not quote a value that begins and ends with `"`**, and the
  reader strips such quotes, so a spelling `""` read back empty and `"x"` as
  `x`.

With those in hand the maintainer chose removal over repair. Removed: the
`bucle::util::Ini` wrapper, `lexer_specs_ini` with its DTO, reader, writer and
adapters, `lexerspec_export`, `gen`'s INI output, the `bucle_ini_wrapper` and
`bucle_lexer_ini` libraries and their two link sites, the `ini` key of the
three language manifests and the parser fixture's, the INI API reference and
the DTO-layer concept page, and every link to them. The `tests/lexer/` check
never reached a commit. A manifest that still names `generator.lexer.out.ini`
is not refused; `gen` no longer reads the key.

Two resolved records mention the INI and stay as written (DR6): DG-1-94-B,
whose `singleLine` member reached the INI round trip, and a rejected option of
DG-BUCLE-LAB-1-A.

## Validated

- Stable, then generation of the three languages with it, then Dev: both
  presets configure and build. The Dev tree's `bucle` predated
  `BUCLE/VARIANT-1` and refused to generate BUCHAR, which is why Stable came
  first.
- `test.py idempotence` passes for BUCHAR, PASCALLI and BUBAS on Dev; the
  frontend suites pass under `parity` (210, 93 and 33 cases); the parser
  fixture passes its 44 cases on both trees.
- `bucle gen` on a copy of the parser fixture whose manifest names an INI
  exits 0 and writes no INI.
- Before the removal, the `tests/lexer/` check passed on both trees and its
  negative controls failed as intended; the two defects above are its findings.
- `decision_routes.py --check` and `check_doc_closure.py` pass, and no tracked
  file outside the phase logs and the two records above names a removed file.
  `check_license_headers.py` and `check_reproducible_paths.py --tracked` report
  only the 25 removed files, which stay in the index until the removal is
  staged. `validate_agent_docs.py` reports one stale log, `DOCS/UPDATE-46`'s,
  which this phase did not write. `git diff --check` is clean.

## Remaining risk

- A manifest outside this tree that relied on `generator.lexer.out.ini` gets
  no INI and no message.
- Both build trees still hold `bucle_lexer_ini_check.exe` and the three
  `example_*.exe` from before; no target builds them any more.
