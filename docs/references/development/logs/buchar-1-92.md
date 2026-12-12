<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-92 - an `if` or `while` condition is a `bool`

**Commit:** `a357b996` (2026-11-07)

No BUCHAR rule typed the condition of an `if` or a `while`. The backend
compares a non-`i1` branch condition against an integer zero, so an integer of
any width was tested for truth, and a float, a string or a bare function name
(`if ready:`) failed LLVM verification, hardcoded and dynamic. Each such
condition is now refused by B0002 in semantics, the rule a foreach `where`
already had:

```text
error[B0002]: 'if' condition must be a bool expression, got 'int'
error[B0002]: 'while' condition must be a bool expression, got 'def() -> bool'
```

BUCHAR has no `elif`; the entry named one, but the grammar's `if` takes only an
`else`, so the rule covers `if` and `while`.

## Decision gate

**DG-1-92-A - which types a condition takes.** Options: `bool` only; `bool`
and every integer width; both, with `where` widened to match. Resolved:
`bool` only. It was measured before the choice: with the refusal in place, all
1818 BUCHAR compile cases still passed, and none of the 115 other `.bu` files
in the repository - examples, benchmarks, standard-library modules - wrote a
non-`bool` condition. The analysis is in
`docs/languages/buchar/design_visions_and_plans.md`.

## Files changed

- `languages/buchar/sem/src/json_hooks.cpp`, `json_hooks.hpp`:
  `hook_buchar_check_condition_bool` refuses a COND whose type is neither
  `bool` nor already an error; registered beside `hook_buchar_check_where_bool`.
- `languages/buchar/sem/buchar_sem.json`: rule `condition_bool_check` on
  `IfASTNode` and `WhileASTNode`, in `fixup_recursive_call_types`, the
  post-resolve pass that hosts the `where` check.
- New BUCHAR compile cases `t1388_condition_not_bool_errors` (an `int`, a
  `uint8`, a `float`, a `string` and a function, in `if` and `while`) and
  `t1389_condition_bool_forms` (the accepted forms and the repairs `n != 0`,
  `bool(n)` and `ready()`, heap-balanced).
- `docs/languages/buchar/language_contract.md` (section 3),
  `docs/languages/buchar/design_visions_and_plans.md` (DG-1-92-A),
  `docs/languages/buchar/authoring/errors/B0002_master.md`, `docs/todo.md`.

## Generated files regenerated

- `bucle gen` for all three languages with the Stable `bucle.exe` before the
  first Dev build, both binaries having predated the integration merge.
- `bucle submit --language buchar --what all`: `languages/buchar/sem/src/`
  `package.cpp` and `passes.cpp` moved, nothing else.
- `python tests/docs/render_snippet_docs.py`: `docs/languages/buchar/errors/B0002.md`
  moved, nothing else.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- The defect reproduced on the unchanged Stable compiler: `t1388` fails LLVM
  verification there and an `int` condition runs. On Dev it reports six located
  B0002 diagnostics, hardcoded and dynamic.
- Dev and Stable builds, before and after the submit: passed, warning-free.
- `--strategy parity --deep --build dev`: BUCHAR compile 1820 and BUCHAR
  frontend 203 passed. `--strategy parity --build stable`: the same counts
  passed. No existing golden moved.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: OK.
  `test.py diagnose --build dev`: all six suites and regeneration idempotence
  PASS.
- `python tests/docs/validate_agent_docs.py`: OK.

## Remaining risk

- **The backend still tests an integer for truth.** `bir_to_llvm` compares a
  non-`i1` `cond_br` operand against zero, which PASCALLI and BUBAS may rely
  on; BUCHAR no longer reaches it with anything but a `bool`, and a
  float or pointer from another language would still fail verification there.
- **A condition whose type did not resolve is not reported here.** The hook
  stays silent on a missing type, as the `where` check does, trusting that the
  unresolved expression was reported elsewhere.
