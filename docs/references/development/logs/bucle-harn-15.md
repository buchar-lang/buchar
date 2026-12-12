<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-15 - Give the renderer's mangled-diagnostic control a case of its own

**Commit:** `acf1dd18` (2026-11-04)

The renderer self-test's control for a diagnostic the console mangled read
`t446_view_of_view_source_error`'s golden and expected its mojibake.
`BUCHAR/8-3` made that golden ASCII, so the renderer quoted it and
`--self-test` exited 1 on "its mangled diagnostic quoted". The control now
writes a transient case of its own. Its golden holds an em dash as cp1252
mojibake, so the control no longer depends on any real case's text. This
follows the benchmark control's transient-folder pattern, with one
difference: the folder is created as `tests/buchar/self-test-*/cases/compile/`,
because the renderer requires a source below `tests/buchar/` with
`/cases/compile/` in its path. That location is outside
`tests/buchar/cases/`, the only root the harness discovers cases in, so a
concurrent harness run never sees the folder. Renderer behavior is unchanged.

## Files changed

- `tests/docs/render_snippet_docs.py`: the mangled-diagnostic control writes
  and reads a transient case instead of `t446`.
- `docs/todo.md`: remove the HARN-15 queue entry on completion.
- `docs/references/development/logs/bucle-harn-15.md`: this completion record.

## Generated files regenerated

- `out/docs/phase_index.md`, using
  `python tests/docs/generate_phase_index.py`. The index is untracked.
  No language products require regeneration.

## Validated

- Before the fix, `python tests/docs/render_snippet_docs.py --self-test`
  exited 1 with "not refused: its mangled diagnostic quoted".
- After the fix, the same command exited 0 with "every control behaved", and
  no `self-test-*` folder was left under `tests/buchar/`.
- A scratch check of the same transient case confirmed the refusal comes from
  the renderer's ASCII check ("diagnostic is not ASCII"), and that the case
  with an ASCII dash in its golden is quoted, so the control tells the two
  apart.
- `python tests/docs/render_snippet_docs.py --check`: passed.
- `python tests/docs/validate_agent_docs.py`: passed.
- `git diff --check`: passed.

## Remaining risk

None identified. The control writes a short-lived folder inside the tracked
tree, as the benchmark control already does. An interrupted run could leave a
`tests/buchar/self-test-*` folder behind, which no harness discovers.
