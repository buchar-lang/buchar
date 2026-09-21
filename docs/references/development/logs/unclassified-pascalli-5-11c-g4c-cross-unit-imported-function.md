<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/5-11c G4c — cross-unit imported function/procedure signatures

**Commit:** (pending, 2026-07-13)

Second slice of the PASCALLI parity closeout (the Stage-3 / DG-5-Q analogue for
PASCALLI). Before this, PASCALLI injected an imported `procedure`/`function` with
`declaredType == its return type` (a scalar/record type), **not** a
`TypeKind::Function`/`Procedure` routine type — so the shared core
`impl_sem_set_type_from_callee_return_type` (which requires `kind==Function`) could not
derive an imported call's return type: even a scalar `x := GetVal` cross-unit resolved to
`error` and printed 0.

**Fix.** A new `materialize_routine_signature` in the PASCALLI walker
(`languages/pascalli/sem/src/module_resolution_pass.cpp`), mirroring the in-file core
`impl_sem_build_routine_type`:
- a **function** contributes `params[0]` = materialised return type; a **procedure** has
  no return slot;
- `params[1..n]` = one materialised parameter type per formal identifier, walked
  `PARAMETERS` → `ParamDeclarationBlock.PARAMETERS` (ITEM/NEXT) → each
  `ParamDeclarationItem` (`TYPE` + `IDENTIFIERS` + `mode`), with a parallel `ParamMode`
  (`var`/`const`/`out`/value via a local `param_mode_from_str` mirroring the core static);
- builds `helpers::ensureRoutineType(sem, Function|Procedure, paramTypes, paramModes)`.

Both the Procedure and Function injection arms now inject the full routine type. An
imported function call resolves its return type exactly like an in-file one:
`x := GetVal` prints 42 and `Add(3, 4)` prints 7, both modes (test `uses_func_return`).
A composite return/parameter that cannot yet materialise cross-unit keeps the 5-11a
diagnostic (composite return) or the scalar-return fallback.

**Sem-only golden shift.** `uses_basic` (`GetVal`/`Greet`) and `uses_transitive`
(`AProc`/`BProc`) goldens changed **`expected.sem.txt` only** — imported routines now
carry a routine type (a newly-interned `TypeKind::Procedure`/`Function`); their
`expected.bir`/`expected.ll`/`expected.stdout.txt` are byte-identical, and the dynamic and
hardcoded sems changed identically (parity preserved). No behavioural change for those
cases; the new metadata is what closes the gap for calls that *use* an imported return.

**Files changed:** `languages/pascalli/sem/src/module_resolution_pass.cpp`
(`param_mode_from_str` + `materialize_routine_signature`; Procedure/Function arms inject
the signature; deferral-note comment updated to point at G4c). **Regenerated:** no
(hand-written sem source, runs in both pipelines). **Tests:** new `uses_func_return`
(scalar + parametered imported function calls); `uses_basic`/`uses_transitive` sem goldens
regenerated. **Validated:** `run_sem.py` (both modes green), `check_regen_idempotence.py`
(dev==stable, no churn), dev **and** stable release builds. **Remaining risk:** a function
with a composite parameter but scalar return falls through to the scalar-return fallback
(injects the bare return type, as before) — an edge case with no cross-unit test and no
regression; enabled once composite params materialise. G4b/G4d tracked.
