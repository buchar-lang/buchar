<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-14 - Align the BUCHAR adapter self-test with its compiler directory

**Commit:** `62eedbab` (2026-11-02)

HARN-13 made the BUCHAR adapter compile unmarked cases explicitly from `ROOT`.
The executable fixture self-test still expected the compile call to omit
`cwd`, so it failed despite the adapter following the established contract.
The assertion now requires `cwd == buchar.ROOT`. The existing assertions still
check execution from the case's output directory and the staged fixture bytes.
No harness or compiler behavior changes.

## Files changed

- `tests/harness/selftest/test_buchar_adapter.py`: replace the stale assertion
  about an omitted compiler directory with the explicit repository root.
- `docs/todo.md`: assign HARN-14 and remove its queue entry on completion.
- `docs/references/development/logs/bucle-harn-14.md`: this completion record.

## Generated files regenerated

- `out/docs/phase_index.md`, using
  `python tests/docs/generate_phase_index.py`. The index is untracked.
  No language products require regeneration.

## Validated

- Before the fix, `python -m unittest discover -s tests/harness/selftest
  -p test_buchar_adapter.py`: 7 tests, 1 failure, reproducing the stale
  `assertNotIn("cwd", ...)` expectation.
- After the fix, the same targeted command: all 7 tests passed.
- `python -m unittest discover -s tests/harness/selftest -p "test_*.py"`:
  all 73 tests passed.
- `python tests/docs/validate_agent_docs.py`: passed.
- `python tests/runtime/check_reproducible_paths.py --tracked`: passed.
- `git diff --check`: passed.

## Remaining risk

No unresolved risk or deviation from the phase objective. Release builds and
language parity suites were not run because this change updates only a mocked
Python self-test assertion and phase documentation.
