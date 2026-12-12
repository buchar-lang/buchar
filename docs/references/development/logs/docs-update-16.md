<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-16 - retire build commands that no longer run

**Commit:** `f3a900ad` (2026-09-12)

The live Windows and documentation surface now names only the two supported
LLVM-MinGW Release presets and build trees. Harness examples select Dev or
Stable explicitly and use the current `run`/`update` filter and golden-update
syntax. The obsolete PASCALLI legacy test tree is removed, and the old BUCHAR
batch tests now exercise current `.bgsyn`/`.bu` inputs through the surviving
CLI entry points. The phase identity is `DOCS/UPDATE-16`; the original phase
filename and header used an incorrect number and were corrected on completion.

**Files changed**

- Updated 30 live command/reference documents plus work tracking and design
  rationale.
- Repaired all 18 surveyed Windows scripts; seven stale test bodies were
  reduced to current focused lexer, parser, or generator invocations.
- Deleted all 35 files under `tests/pascalli/legacy/` and removed the completed
  phase specification.

**Generated files regenerated**

- Regenerated BUCHAR development products before revalidating the submit
  script; the submitted stable language tree remained unchanged.
- Regenerated `docs/references/development/phase_index.md` after closing the
  phase.

**Validated**

- All 18 changed `.bat` scripts executed and exited 0. Their first execution
  exposed five nonzero failures plus false-success missing-input paths and the
  removed `buchardk`/`buchar gen` entry points; the final execution passed all
  scripts.
- PASCALLI frontend parity: 36 passed; PASCALLI compile parity: 104 passed.
- BUBAS frontend parity: 16 passed; BUBAS compile parity: 14 passed.
- Focused BUCHAR compile parity (`--filter t64`): 12 passed.
- The documented frontend/compile golden-update forms were executed; generated
  golden changes were either byte-identical after line-ending normalization or
  removed when `--write-missing` created unrelated files.
- The removed-name audit, explicit-build audit, documentation validator, and
  `git diff --check` passed.

**Remaining risk**

- The full BUCHAR compile parity command was started but interrupted after
  Windows displayed crash UI for several expected-runtime-error `main.exe`
  processes. The harness accepts nonzero exits for those marked cases but does
  not suppress Windows crash dialogs; no persisted WER report was found. This
  pre-existing harness UX defect is outside this documentation phase.
