<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/2a - Physical unit scoping, quantity arrays, and unit conversion

**Commit:** `3fdb11ec` (2026-06-04)
**2a-1 (`prefix` + scale factors):** New top-level `prefix NAME = FACTOR;` declaration. `DimNumberASTNode` added for numeric literals in dim expressions. `sem::Type` extended with `scale: double`, `canonicalName: string`, `arraySize: long long`. `evalDimExpr` replaced by `evalDimResult` returning a full `DimResult{vec, scale, canonicalName}`. `hook_buchar_declare_dim` stores scale/name; `hook_buchar_resolve_dim_type` and `hook_buchar_resolve_primitive_as_dim` propagate them. Alias lookup in compound dim results (e.g. `meter/second` → `velocity` if declared). `sem::Context` gains `dimPrefixes`, `dimScales`, `activeDimSystemStack`, `usingInventoryStack`, `conversionRules`.

**2a-2 (`using NAME:`):** Replaces `setbase(SI)`. `UsingDeclASTNode` added. Grammar: `using NAME: <stmt_list> .` in both `<top_decl>` and `<stmt>`. Creates a `Using` scope; `hook_buchar_declare_using_context` pushes onto `activeDimSystemStack` and `usingInventoryStack`. Lowering via `impl_buchar_lower_using` (body pass-through). `ScopeKind::Using` and `ScopeKind::Rebase` added to enum and parser. `TypeKind::PhysicalQuantity` and `TypeKind::Expression` added to core `bir_type` function. t17–t23 updated from `setbase` to `using`.

**2a-3 (`quantity[D, n]`):** `QuantityArrayTypeASTNode{DIM_EXPR, size}` added. Grammar: `quantity[dim_expr, n]` via `<quantity_size_opt>` fork rule. `hook_buchar_resolve_quantity_array_type` sets `arraySize`. `sem_to_bir` and core `bir_type` return `typePtr(typeF64())` for array quantities.

**2a-4 (`expression[D]`):** `ExpressionTypeASTNode{DIM_EXPR}` added. Grammar: `expression[dim_expr]` in `<type_expr>`. `TypeKind::Expression` in `sem/type.hpp`. `hook_buchar_resolve_expression_type` builds the type. `LetSymbolicDeclASTNode` semantics now produce `TypeKind::Expression`.

**2a-5 (`rules SRC -> DST:`):** `RulesDeclASTNode` + `ConversionRuleASTNode` added. Grammar: top-level `rules NAME -> NAME: rule dim = factor * SRC.dim; .`. `hook_buchar_declare_rules` evaluates constant-foldable factors via `evalRuleFactor` (handles `MemberExprASTNode` for `SRC.dim` references). `sem::Context::conversionRules` maps `(src,dst)` → `(dstDim → factor)`.

**2a-6 (`rebase DST:`):** `RebaseDeclASTNode` added. Grammar: `rebase NAME: <stmt_list> .` in `<stmt>`. `hook_buchar_declare_rebase` validates rules completeness (DG-5: strict). Lowering via `impl_buchar_lower_rebase`: shadow-variable approach — for each tracked quantity, computes `total_factor = scale × ∏(1/rule_factor_i)^exponent_i`, allocates a hoisted shadow f64 slot, stores converted value, redirects `C.slots[sym]` for the body, restores afterward. `unitNameOverrides` in `LoweringContext` propagates the target unit name (positional SRC↔DST base dim correspondence).

**2a-7 (`print(quantity)`):** `buchar_print_quantity(f64, ptr)` and `buchar_print_quantity_noeol(f64, ptr)` runtime helpers (printf `%g [%s]\n` / `%g [%s]`). `emit_std_function` Print dispatch extended for `TypeKind::PhysicalQuantity`: variadic path uses `PrintQuantityNoEol` + `PrintNewline`; legacy path uses `PrintQuantity`. Checks `C.unitNameOverrides` for rebase-active unit name. `builtinFns` gains `"PrintQuantity"` and `"PrintQuantityNoEol"` keys.

**2a-8 (inventory + protection):** `hook_buchar_propagate_name_type` appends PhysicalQuantity symbols to `usingInventoryStack.back()` when inside a `using` scope.

**Files changed (core):** `include/bucle/compiler/sem/type.hpp`, `include/bucle/compiler/sem/scope.hpp`, `include/bucle/compiler/sem/context.hpp` (new fields), `include/bucle/compiler/lowering/context.hpp` (`unitNameOverrides`), `src/compiler/sem/interpreter.cpp` (scope kind parsing), `src/compiler/sem/printer.cpp`, `src/compiler/lowering/ops/lower_ops.cpp` (PhysicalQuantity/Expression in `bir_type`, Print dispatch with unit override, `emit_std_function` for quantities).

**Files changed (BUCHAR language):** `buchar_ast.json` (9 new nodes), `buchar_sem.json`, `json_hooks.cpp/.hpp`, `buchar_lower.json`, `lower_ops.cpp` (new Tier C ops + `impl_buchar_lower_rebase`), `dynamic_lowerer.cpp`, `buchar_runtime.cpp` (print helpers), `lower_ops.hpp`, grammar modules (dimensions, types, declarations, statements).

**Generated files:** `bucle gen --language buchar` + `bucle submit` — 57 files promoted.

**Tests:** t48–t54 (new), t17–t23 (updated to `using`). 52/52 harness cases pass, dynamic == hardcoded.

**Known limitations:** Quantity variable constructor `quantity[D,n]()` not yet in expression grammar (deferred with array types to BUCHAR-5). `rules` require at least one `rule` item (empty rule block is a parse error). Inline `rule` overrides inside `rebase` blocks are deferred. `expression[D]` body is stored as noop (AST-backed semantics await BUCHAR-3).

---
