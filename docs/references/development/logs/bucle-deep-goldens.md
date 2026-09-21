<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/DEEP-GOLDENS - re-record deep goldens for LLVM-MinGW

**Commit:** `4f468d21` (2026-09-02)

Re-recorded the live deep-golden inventory under the LLVM-MinGW Dev compiler:
98 PASCALLI cases and 15 BUCHAR cases. The parity-gated update replaced the
remaining clang-cl/MSVC-ABI LLVM observations with reproducible
`x86_64-w64-windows-gnu` output from Clang 22.1.8 and refreshed stale semantic
and BIR companion observations exposed by the same deep runs. All 113 cases
then reproduced their recorded hardcoded and dynamic artifacts.

**Files changed**

* `tests/pascalli/cases/compile/*/expected.ll` and
  `tests/buchar/cases/compile/*/expected.ll` - 108 stale LLVM observations
  re-recorded; the other five active LLVM goldens were already current.
* `tests/buchar/cases/compile/*/expected.sem.txt` and selected BUCHAR/PASCALLI
  `expected.bir` files - 15 semantic and 15 BIR companion observations
  refreshed by the phase-prescribed deep update.
* `docs/todo.md`, `docs/done.md`, and
  `docs/references/development/phase_index.md` - closed the tracked phase and
  regenerated its index.

**Generated files regenerated**

* Regenerated BUCHAR, PASCALLI, and BUBAS Dev products under
  `out/generated/languages/` before the first Dev build; these diagnostic
  products remain untracked and were not submitted.
* Regenerated `docs/references/development/phase_index.md` after recording the
  completed phase.

**Validated**

* `cmake --build --preset build-llvm-mingw-release-dev` - passed after fresh
  generation (171 build steps plus runtime packaging).
* Parity-gated deep golden update - PASCALLI 98/98 and BUCHAR 15/15 passed.
* Post-update `--strategy parity --deep` reproduction - PASCALLI 98/98 and
  BUCHAR 15/15 passed with hardcoded/dynamic parity.
* All 112 non-empty `expected.ll` files carry the Clang 22.1.8 stamp; searches
  found no MSVC `??_C@` symbols and no Clang 23.0.0 stamp.
* `python tests/docs/validate_agent_docs.py` and `git diff --check` - passed.

**Remaining risk**

None. The one deep compile-error case has an intentionally empty `expected.ll`,
so it carries no compiler version stamp.
