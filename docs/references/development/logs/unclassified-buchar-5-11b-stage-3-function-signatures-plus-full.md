<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11b Stage 3 — Function signatures + full nesting + general call-site arg checker

**Commit:** (pending, 2026-07-12)

Closes the cross-module gap for functions that *take* and *return* composites, and adds
BUCHAR's first general call-site argument checker. Slice chosen at a decision gate
(2026-07-12): **Option B** = signature materialisation *plus* a new general arg checker.

Three parts:

1. **Signature materialisation (DG-5-Q → Q-A).** Imported `def`s were injected with
   `declaredType = <return type>` directly — not a `TypeKind::Function` — so the shared core
   `impl_sem_set_type_from_callee_return_type` (which requires `kind==Function` and reads
   `params.front()`) could not derive a call's return type: inferred-form calls
   (`var xs := make()`) and expression-context calls silently resolved to `error`, and
   parameters were never materialised. New `materialize_function_signature`
   (`languages/buchar/sem/src/module_resolution_pass.cpp`) builds the full `Function` type —
   `params[0]` = return (or `void`), `params[1..n]` = materialised parameter types, all
   `Value` mode (BUCHAR params are Value-only, mirroring `hook_buchar_resolve_def_fn_type`) —
   and `inject_export` injects it. An imported function now behaves identically to an in-file
   one. A composite return/param that cannot yet materialise keeps the 5-11a diagnostic.

2. **General call-site argument checker (new).** BUCHAR previously had *no* general arity
   check for user routine calls; the core op `impl_sem_validate_call_arguments` does only a
   coarse kind-equality type/mode check (and skips arity entirely). New hook
   `hook_buchar_validate_call_arguments` (`json_hooks.cpp`) runs in the
   `fixup_recursive_call_types` follow-up pass (so forward-declared / imported callee
   signatures are ready): for any non-builtin, non-constructor callee with a
   `Function`/`Procedure` signature it checks argument **count**, then per-position
   `buchar_types_compatible`. It composes with the core op without double-reporting: the core
   op sets a mismatched arg's type to `error`, and `buchar_types_compatible` treats
   `error`/null as compatible, so the hook only adds the *finer* same-kind-but-incompatible
   cases the core op misses (`list[int]` vs `list[float]`, two records of different name). It
   mirrors the core op's one exception (a function name passed to a Function-typed parameter).

3. **Full nesting.** The materialisation walker already recurses through composites-of-named-
   types and named-types-of-composites; verified end-to-end with a nested `list[list[int]]`
   cross-module test.

**Files changed:** `languages/buchar/sem/src/module_resolution_pass.cpp`
(`materialize_function_signature`, `inject_export` function branch);
`languages/buchar/sem/src/json_hooks.cpp` (new hook + registrar entry);
`languages/buchar/sem/include/.../json_hooks.hpp` (declaration);
`languages/buchar/sem/buchar_sem.json` (hook step in `fixup_call_return_type` rule).
**Regenerated:** yes — `bucle gen --language buchar` + `bucle submit --what sem` regenerated
`languages/buchar/sem/src/{passes,package}.cpp` (+ headers). **Tests:** t320 (composite param
+ inferred-form composite return), t321 (in-file arity error), t322 (nested `list[list[int]]`
cross-module), t323 (fine-grained same-kind arg mismatch the core op misses). **Validated:**
`run_compile.py` full BUCHAR suite (both modes), `run_sem.py`, `check_regen_idempotence.py`
(dev==stable, 59 buchar files), dev + stable release builds. **Remaining risk:** none known;
Stage 4 (ARC-leaf/dynarray/record globals, closeout) and the two pre-existing record-lowering
gaps (by-value record return, nested record access) are separately tracked.
