<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/2 - Physical dimension type system and symbolic expression grammar contract (commit `cf07088`)

**Commit:** `9b3805c1` (2026-06-02)
Implements the compile-time physical dimension system described in language contract
Section 6, and the grammar contract for symbolic expression declarations (Section 7).
The dimension system is entirely a semantic concern: `quantity[D]` is `f64` in BIR.
Dimension-annotated nodes produce no runtime code; only `buchar_lower_noop` is emitted.

**Dimensional system declarations (A1 — exponent vector map):**

- `basedim SI = meter kilogram second ...;` declares a named dimensional system and
  registers each base dimension name as a unit exponent vector in
  `sem::Context::dimVectors`. Multiple systems may coexist; only one is active at a time.
- `setbase(SI);` activates a previously declared system into
  `sem::Context::activeDimSystem`.
- `dim newton = kilogram * meter / second^2;` evaluates the right-hand dimension
  expression recursively and stores the result exponent vector in `dimVectors`.
- Dimension expression AST nodes: `DimNameASTNode`, `DimBinaryOpASTNode` (`*`/`/`),
  `DimPowerASTNode` (`^int`). All resolve to `std::map<std::string,int>` exponent vectors.
- `QuantityTypeASTNode` — wraps a `DIM_EXPR` child for the explicit `quantity[dim_expr]`
  type annotation form.

**Bare dimension type annotations (B1):**

`let mass: kilogram = 5.;` is syntactically equivalent to
`let mass: quantity[kilogram] = 5.;` The bare-dimension path is tried last in
`<type_expr>` so primitive-type keywords retain priority.

**Dimension arithmetic in sem hooks:**

- `hook_buchar_resolve_dim_type` — evaluates any dimension-expression AST subtree
  into a `PhysicalQuantity` type and stores it in `resolvedType`.
- `hook_buchar_quantity_binary_op` — enforces rules: `+`/`-` require identical
  dimension vectors; `*` multiplies vectors; `/` divides; `^` raises to an integer
  literal exponent. Mixed quantity/dimensionless is a semantic error.
- `hook_buchar_quantity_unary_op` — propagates the operand dimension through unary
  `+`/`-`.
- `hook_buchar_resolve_primitive_as_dim` — intercepts `PrimitiveTypeASTNode` whose
  name is a declared dimension and overrides its type to `PhysicalQuantity` (the B1
  path).

**Symbolic expression declarations (C2 — let … formals … → result_type):**

- `let name(formal: dim_type, ...) -> result_dim = body;` declares a compile-time
  symbolic expression. Formal variables are declared in the enclosing scope as
  `SymbolKind::Parameter` via `hook_buchar_declare_formal_param`.
- `hook_buchar_propagate_formal_type` — propagates the dimension type from the
  `TYPE` child of each `FormalParamASTNode` to the symbol's `declaredType`.
- `hook_buchar_check_let_symbolic_decl` — verifies that the body's inferred dimension
  matches the `->` annotation when present; emits a semantic error on mismatch.
- `->` (arrow) replaces `:` as the result-type separator for symbolic declarations,
  avoiding ambiguity with the value-binding `:`.

**Lowering (compile-time-only nodes):**

`buchar_lower_noop` — a new Tier C op that produces no BIR output. Applied to
`BasedimDeclASTNode`, `SetbaseDeclASTNode`, `DimDeclASTNode`, and
`LetSymbolicDeclASTNode`. Registered in the dynamic-lowering validator, interpreter,
and hardcoded lowering engine via the standard three-site P3 rule.

**`sem::Context` extensions (shared infrastructure):**

- `sem::Type::dimVec` (`std::map<std::string,int>`) — exponent vector stored on
  `PhysicalQuantity` type objects.
- `sem::Context::dimSystems` — named dimension systems; maps system name → ordered
  list of base dimension names.
- `sem::Context::dimVectors` — all registered dimension vectors (base + compound).
- `sem::Context::activeDimSystem` — name of the currently active system.

**Standard library:**

`languages/buchar/stdlib/SIUnits.bu` — 7 SI base dimensions (`meter`, `kilogram`,
`second`, `ampere`, `kelvin`, `mole`, `candela`) and 13 derived units
(`newton`, `pascal`, `joule`, `watt`, `coulomb`, `volt`, `farad`, `ohm`, `henry`,
`tesla`, `weber`, `hertz`).

**Files changed:**

| File | Change |
| --- | --- |
| `include/bucle/compiler/sem/context.hpp` | Added `dimSystems`, `dimVectors`, `activeDimSystem` |
| `include/bucle/compiler/sem/type.hpp` | Added `dimVec` field on `Type` |
| `languages/buchar/ast/buchar_ast.json` | New nodes: `BasedimDeclASTNode`, `BaseNameItemASTNode`, `SetbaseDeclASTNode`, `DimDeclASTNode`, `DimNameASTNode`, `DimBinaryOpASTNode`, `DimPowerASTNode`, `QuantityTypeASTNode`, `FormalParamASTNode`, `LetSymbolicDeclASTNode` |
| `languages/buchar/grammar/modules/buchar_declarations.bgsyn` | `<basedim_decl>`, `<setbase_decl>`, `<dim_decl>`, `<formal_list>`, `<let_decl_fork>` (symbolic branch + `:=` branch), `<let_sym_result_type_opt>` |
| `languages/buchar/grammar/modules/buchar_types.bgsyn` | `<type_expr>`: added `quantity[...]` and bare `<dim_expr>` alternatives |
| `languages/buchar/grammar/modules/buchar_dimensions.bgsyn` | New module: `<dim_expr>`, `<dim_term>`, `<dim_primary>`, `<dim_power>` |
| `languages/buchar/sem/buchar_sem.json` | Passes for `BasedimDeclASTNode`, `SetbaseDeclASTNode`, `DimDeclASTNode`, `FormalParamASTNode`, `LetSymbolicDeclASTNode`; type rules for all dim-expression nodes |
| `languages/buchar/sem/include/.../json_hooks.hpp` | Declarations for 9 new sem hooks |
| `languages/buchar/sem/src/json_hooks.cpp` | `hook_buchar_declare_basedim/setbase/dim`, `hook_buchar_resolve_dim_type`, `hook_buchar_resolve_primitive_as_dim`, `hook_buchar_quantity_binary_op`, `hook_buchar_quantity_unary_op`, `hook_buchar_check_let_symbolic_decl`, `hook_buchar_declare_formal_param`, `hook_buchar_propagate_formal_type` |
| `languages/buchar/lowering/buchar_lower.json` | `buchar_lower_noop` Tier C op; node hooks for `BasedimDeclASTNode`, `SetbaseDeclASTNode`, `DimDeclASTNode`, `LetSymbolicDeclASTNode` |
| `languages/buchar/lowering/src/lower_ops.cpp` | `impl_buchar_lower_noop` |
| `languages/buchar/lowering/src/dynamic_lowerer.cpp` | Registered `buchar_lower_noop` in Tier C validator and dispatcher |
| `languages/buchar/lowering/src/lowering_engine.cpp` | `exec_BasedimDeclASTNode`, `exec_SetbaseDeclASTNode`, `exec_DimDeclASTNode`, `exec_LetSymbolicDeclASTNode` |
| `src/gen/emit_lower_package.cpp` | Emits `buchar_lower_noop` call for the four node types |
| `languages/buchar/stdlib/SIUnits.bu` | New: 7 base dims + 13 derived units |
| `examples/buchar/05_dim_error/main.bu` | New: dimension mismatch demo |
| `tests/buchar/sem/t17_basedim_setbase/` | `basedim`/`setbase`/`dim` + bare dim annotations |
| `tests/buchar/sem/t18_dim_arith/` | Dimension multiplication: `newton * meter = joule` |
| `tests/buchar/sem/t19_quantity_explicit/` | Explicit `quantity[...]` type form |
| `tests/buchar/sem/t20_symbolic_decl/` | `let energy(x: meter, v: meter/second) -> joule` |
| `tests/buchar/sem/t21_dim_mismatch/` | `basedim` + `setbase` + dimensionless computation coexist |
| `tests/buchar/sem/t22_siunits/` | 7-base-dim system with derived units |
| `tests/buchar/sem/t23_multi_basedim/` | Multiple `basedim` declarations in one file |
| Generated stable tree (AST, parser, sem, lowering) | Regenerated after JSON and grammar changes |

**Validated:** 22/22 harness cases pass (t17–t23 new), dynamic == hardcoded.

---
