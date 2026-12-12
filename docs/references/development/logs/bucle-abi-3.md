<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/ABI-3 - the corpus audits no longer write `.buex` files into the repository root

**Commit:** `f1806a8b` (2026-10-09)

`tests/runtime/harvest_runtime_abi.py` compiled every case with `cwd=ROOT`.
`@save`, `@snapshot` and `@log` resolve a relative `file=` against the
compiler's working directory, so `ai175_snapshot_save_load` - which names bare
`energy.buex` and `force.buex` because its lines render into the AI guide -
left both files beside `CMakeLists.txt` on every harvest, although the case is
an error case and its compile fails.

## The spec's fix would have shrunk the corpus without a word

The queue entry asked for a scratch `cwd` for *each* harvested compile. Probed
first: from a scratch directory `t485_load_fixture` fails with `'@load' cannot
find 'tests/buchar/cases/compile/t485_load_fixture/force.buex' (resolved
against the compiler's working directory)`. It is a positive case that reads a
committed fixture through a repository-relative path, and the harvest counts
every failed compile as "expected for error-diagnostic cases", so the literal
fix would have dropped its module from the ABI corpus with no diagnostic.

The harness had already met the same problem in `BUCLE/HARN-13` and answered it
with an opt-in marker: a case directory holding a `compile_cwd` file compiles
from a scratch directory, and every other case from `ROOT`. Only `ai175`
carries it. The maintainer chose that contract over the literal spec. The
harvest now imports `COMPILE_CWD_MARKER` from
`bucle_harness.languages.buchar` rather than restating it, so one file decides
where a case is compiled from for both consumers. A marked case compiles from
`<--out>/cwd/<lang>/<case>`, which is reset at start and removed with the IR
unless `--keep-ir` is given.

## The program-target audit had the same defect

`tests/runtime/check_program_target.py` compiles the same corpus with
`--emit exe` and `cwd=ROOT`; reproduced on Dev, `ai175` left both files in the
root there too. It was first queued as `BUCLE/ABI-4` and then, at the
maintainer's request, folded into this phase. It already imported `SUITES` from
the harvest, so it now imports `compile_cwd` the same way, and a marked case
compiles from `local/tmp/program_target/cwd/<lang>/<case>`, removed with the
rest of the output unless `--keep` is given. Its link-recipe check is left
alone: it always compiles `t24_cast_builtins`, which writes nothing. The
`todo.md` constraint on corpus audits now states the rule for every audit:
import `compile_cwd()`.

## Summary

- **Files changed:** `tests/runtime/harvest_runtime_abi.py`,
  `tests/runtime/check_program_target.py`, `docs/todo.md` (ABI-3 removed, its
  wave-1 slot emptied, audit constraint rewritten), this log.
- **Generated files regenerated:** `out/generated/` for buchar, pascalli and
  bubas before the Dev rebuild (the builds predated `BUCHAR/6-4`);
  `out/docs/phase_index.md`. No tracked generated file changes.
- **Validated:** Dev rebuilt. `harvest_runtime_abi.py --check-baseline` on Dev:
  1179 modules, 537 symbols, OK against the baseline, with and without
  `--keep-ir`; with it, both `.buex` files are under
  `local/tmp/runtime_abi/cwd/buchar/ai175_snapshot_save_load/`, without it the
  directory is removed, and `git status --untracked-files=all` shows no root
  artifact either way. `check_runtime_abi.py`: 542 described symbols agree with
  the 537-symbol baseline. `check_program_target.py --filter ai175 --keep`
  leaves both files under `local/tmp/program_target/cwd/`; the full
  `check_program_target.py` on Dev passes every check (exit 0) and leaves
  neither the root nor `local/tmp/program_target` behind.
  `validate_agent_docs.py` and `git diff --check` pass.
- **Remaining risk:** deviation from the spec as above - a future case that
  writes a bare relative path and lacks the marker still writes into the root,
  as it would under the harness. Neither audit was run on Stable; the change
  is in scripts that do not depend on the tree.
