<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-5 - direct-compile `unitInitSet`: the risk was already closed

**Commit:** `499b7da8` (2026-08-01)

1-4 gave `validate_module_structure` a second call site, so a **directly
compiled** module now populates `unitInitSet` where it previously did not. The
worry was the emission gate `anyGlobalCreated || unitInitSet.count(module)`: a
global that semantics admits but lowering declines would leave the first
disjunct false while the second is true, emitting an empty `<module>_init` where
none belonged.

**It cannot happen, and the reason is stronger than the argument recorded in
`todo.md`.** That entry rested the case on an unstated premise — that such a
global "is always a sem error first". It does not need to be: a global whose
type lowering cannot store is **already a hard positioned lowering error**
(`lower_ops.cpp`, the `classify(semType) < 0` branch calling `set_lower_error`).
Option 3 of the three recorded options — "assert the invariant" — was in the code
the whole time. No compile that emits anything can reach the empty-`_init`
scenario, because the compile fails.

Verified directly by emitting `.ll` for four hand-built modules:

| Module contains | `<module>_init` / `_final` |
|---|---|
| a global | both emitted |
| only `def`s | **neither** |
| an `initialization:` block | both emitted |
| a `view` global (non-storable) | positioned lowering error, no output |

## Coverage added

`t522_module_direct_nonstorable_global` pins the invariant that closes the risk:
a directly compiled module with a `view` global is rejected with a positioned
lowering error. t315 covers the neighbouring *imported* path, which fails earlier
and in semantics with a different message; the root-file path 1-4 opened had
none.

## What was not done, and why

The recorded option 1 — "pin the emitted `<module>_init`/`<module>_final` set"
for three module shapes — **is not hostable by the BUCHAR harness**. It emits
`--emit exe` and compares stdout, error, compile-log and `expected.saved/`
channels; there is no IR channel, and a module has no `main`, so a successful
directly compiled module cannot be run either. The distinction is only visible in
`.ll`. PASCALLI's `sem_common.py` does have an `expected.ll` channel, but it is
PASCALLI-only (`LANG = "pascalli"`).

Adding an IR-symbol channel to the BUCHAR harness is testing-policy
infrastructure and belongs behind a decision gate, not inside this phase —
especially now that the risk it would guard is closed by an assertion rather
than by absence of churn. Recorded as a note; not built.

## Files changed

- `tests/buchar/sem/t522_module_direct_nonstorable_global/` (new)
- `docs/todo.md`, `docs/done.md`

## Generated files regenerated

None — no canonical input changed.

## Validated

BUCHAR harness 503/503 in both modes. The four `.ll` probes above were run by
hand under `local/playground/buchar/m15/`.

## Remaining risk

The invariant is now pinned by one expected-error case. A future change that
downgraded the non-storable-global lowering error to a silent skip would
reintroduce the empty-`_init` scenario, and t522 would catch that — but nothing
pins the *symbol set* itself, so a spurious `_init` arising by some other route
would still go unseen. That is the gap the IR channel would close.
