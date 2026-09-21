<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli L9c-pre — Cross-unit declared-type propagation

**Commit:** pending

Fixed root cause of empty `writeln(RunCount)` output in PASCALLI's `uses_basic`
(and a latent BUCHAR misprint risk in `t74_module_globals`, masked by all-`int`
test data): `inject_symbol` in both languages' `module_resolution_pass.cpp`
created external `Variable`/`Function` symbols without ever populating
`declaredType`, so cross-module references resolved to `Error`. Fixed by
reading the scalar type name off the unit's own AST type annotation and
resolving it to an equivalent `Type*` in the importing context via
`helpers::ensureBuiltinType` (each `sem::Context` owns its own `Type`
instances, so a name+kind equivalence lookup is the correct cross-context
mechanism — mirrors in-file resolution).

Along the way, fixed two latent use-after-free bugs this work exposed (P1/P2
`Context`-field propagation gaps that had no prior populated `Type*` to
dangle): `execution.cpp`'s `run_dynamic_pipeline` never transferred
`pre.types` from the bridge-pass context into `result.sem`, and
`interpreter.cpp`'s `interpretSemanticPackage` never saved/restored `types`
around its `sem = {}` reset. Also normalized the resolved type name to
canonical lowercase before the `ensureBuiltinType` lookup — `builtin_type_kind`
recognizes only lowercase canonical spellings (a fixed internal convention,
like `canonical_operator`'s treatment of operator tokens), independent of a
language's identifier case-sensitivity policy; source casing such as
`RunCount: Integer` must normalize to `"integer"` to match the seeded
canonical `Type`.

Non-scalar type specs (records, arrays, aliases, ...) are explicitly out of
scope — `declaredType` stays `nullptr` for those, a documented limitation, not
a regression.

Validated: rebuilt; `uses_basic` now prints `0`/`1` (goldens regenerated from
dynamic-pipeline output); full `run_sem.py` (PASCALLI) and `run_compile.py`
(BUCHAR) parity harnesses pass with no regressions.
