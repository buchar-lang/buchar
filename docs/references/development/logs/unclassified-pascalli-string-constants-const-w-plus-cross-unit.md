<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI — string constants (`const w = "…"`) + cross-unit scalar constant values

**Commit:** (pending, 2026-07-14)

PASCALLI `const` bound to a literal now lowers correctly for every scalar kind, in-file and
cross-unit. Before: a string const IR-verify-failed in-file (`write_cstr(i64 0)` — an SG1
leak) and read blank cross-unit; a *real*/*bool* const also mis-lowered (`write_f64(i64 0)`);
and **every** imported const (even `int`) read as 0/blank because the imported unit is not
sem-analysed so no `constValue` was recorded. Tests `const_string` (in-file string/int/real/
bool → `hello world`/`42`/`3.5`/`1`) and `uses_string_const` (cross-unit `banner`→`Welcome`,
`version`→`7`), both pipelines.

**Root cause.** Sem was already complete in-file (the literal records `constValue` via
`set_const_literal`, propagated to the const symbol by `propagate_const_value`). Two gaps:
1. **Lowering** — `impl_load_symbol_value`'s `Constant` arm only folded `ConstValue::Kind::Int`;
   `String`/`Real`/`Bool` fell through with `C.val` unset → wrong-typed arg to the write helper.
2. **Cross-unit** — `ModuleResolutionPass` injected an imported `const` bare (no type, no
   value), because the unit's decls are walked for symbols but never sem-analysed.

**Design.** A string-const read materialises **identically to the string literal it is bound
to** — `pascal_string_from_literal(text, len)`, the same call `impl_emit_const_cstr` makes — so
its ARC lifetime is inherited from existing literal semantics (no new ARC decision).

**Changes.**
- **Core `impl_load_symbol_value`** (`lower_ops.cpp` + `lower_ops.hpp`): new trailing Tier-B
  param `stringFromLiteralFn` (defaulted, so non-generated callers are unaffected); `Constant`
  arm now handles `Real`→`const_f64`, `Bool`→`const_i1`, and `String`→construct via
  `stringFromLiteralFn`. Threaded through the two op sites — dynamic interpreter
  (`dyn-lower/interpreter.cpp`) and hardcoded emitter (`gen/emit_lower_package.cpp`) — plus
  `languages/pascalli/lowering/pascalli_lower.json` (`"stringFromLiteralFn":
  "pascal_string_from_literal"` on `load_symbol_value`). Regenerated + submitted `--what
  lowering` for **all three** languages (the emitter change touches every generated engine;
  BUCHAR/BUBAS engines emit the empty-string arg, unchanged behaviour) to keep dev==stable.
- **`languages/pascalli/sem/src/module_resolution_pass.cpp`**: new `materialize_const_value`
  reads an imported const's `VALUE` literal (`StringASTNode`/`NumberASTNode`(text-classified
  int vs real)/`BooleanASTNode`), injects the const with its scalar builtin type, and records
  `constValue` keyed on the const-item decl node (impl_load_symbol_value's declNode fallback).
  A non-literal initializer keeps the prior bare injection. Mirrors the G4b enum-ordinal
  injection.

**Validated.** dev build; `run_sem.py` OK both modes (incl. `const_string`,
`uses_string_const`); BUCHAR `run_compile.py` + BUBAS `run_bubas_compile.py` OK (shared core op
+ regenerated engines); `check_regen_idempotence.py` OK (all three dev==stable); stable build.
Sem-only golden shift in `uses_basic`/`uses_transitive` (their unused imported consts `MAGIC`/
`B_CONST` now carry a `type`; bir/ll/stdout byte-identical, both modes) — regenerated.
