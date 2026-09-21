<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/5-11c G5 — first-class exported function-typed values

**Commit:** (pending, 2026-07-13)

Fifth and final landable slice of the 5-11c PASCALLI parity closeout (only G6 remains,
blocked on 5-8). A function/procedure can now be treated as a first-class *value* across a
`uses` boundary: an importer stores an imported routine in a proc/func-var and calls through
it, passes an imported routine as an argument, holds one in a fn-pointer-typed **unit
variable**, and calls an imported **higher-order** routine (function-typed parameter). Test
`uses_func_value`: `handler := Say; handler()` → 7, `Run(Say)` → 7, `f := GetAnswer; r := f`
→ 42, both pipelines.

**Already worked (via G4c).** The core reading of G5 — importer stores/passes an *imported*
function — was already functional: G4c gives an imported routine its `Function`/`Procedure`
declared type, the cross-unit bridging in `impl_lower_unit`/`impl_lower_program` puts it in
`symToFn`, and `impl_load_symbol_value` already emits `fn_addr` for a routine used as a value.
So `p := Say; p()`, `f := GetAnswer; r := f`, `Run(Say)`, `Apply(GetAnswer)` (with in-file
`Run`/`Apply`) all worked before this slice.

**Two gaps closed here**, both rooted in `materialize_type_spec` not handling a *procedural
type spec*:
1. *Fn-pointer-typed unit variable* (`var handler: procedure`) was diagnosed non-scalar
   (`is_unit_var_storable` rejected `Function`/`Procedure`).
2. *Imported higher-order routine* (`procedure Run(q: procedure)`) — its function-typed
   parameter failed to materialise, so `materialize_routine_signature` returned null and the
   imported call silently did nothing.

**Fix (PASCALLI walker, `module_resolution_pass.cpp` — sem source only).**
- `materialize_type_spec` gains `ProcedureTypeSpecASTNode` / `FunctionTypeSpecASTNode` arms
  that build a `Procedure` / `Function` type, mirroring the in-file `build_routine_type` op
  (the type specs carry the same `PARAMETERS` = `ParamDeclarationBlock`; the function form
  adds `RETURN_TYPE` — underscore, vs a routine decl's `RETURNTYPE`). The parameter-walking
  was extracted into a shared `build_routine_type_from(paramsBlock, retNode, …, isFunction)`,
  forward-declared (it is mutually recursive with `materialize_type_spec`, since a routine's
  param/return may itself be procedural); `materialize_routine_signature` is now a thin
  wrapper over it.
- `is_unit_var_storable` accepts `Function`/`Procedure`: a procedural type lowers to a
  function pointer, so a fn-ptr-typed unit `var` is a pointer-sized global (zero/null-init,
  then assigned a `fn_addr`) — it reuses the G4d global-storage path unchanged (`bir_type` of
  a `Function`/`Procedure` is already `typePtr(fnptr)`), so **no core lowering change** was
  needed.

**Files changed:** `languages/pascalli/sem/src/module_resolution_pass.cpp`
(`build_routine_type_from` extraction + forward decl; `ProcedureTypeSpec`/`FunctionTypeSpec`
arms in `materialize_type_spec`; `Function`/`Procedure` in `is_unit_var_storable`).
**Regenerated:** no (hand-written sem source; runs in both pipelines). **Tests:** new
`uses_func_value`. **Validated:** `run_sem.py` (both modes green, no existing golden
regressed), `check_regen_idempotence.py` (dev==stable, no churn), dev **and** stable release
builds. BUCHAR unaffected (no core/BUCHAR file touched). **Remaining risk:** none for the
landed slice. The 5-11c closeout is complete except **G6** (`Vector`/`Matrix` cross-module,
blocked on 5-8) and the deliberately-deferred ARC-owning (`String`) unit vars.
