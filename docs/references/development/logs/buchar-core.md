<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-CORE — Python-like procedural feature completion and array/object grammar

**CORE-1:** Added `%` modulo operator support in `impl_emit_binary_op` (`src/compiler/lowering/ops/lower_ops.cpp`) — one-line fix beside `"mod"`.

**CORE-2+3 (`for` loop + range expressions):** New Tier B `impl_lower_for_range` op added to all three core definition sites (validator, interpreter, `emit_lower_package.cpp`). `ForASTNode` restructured to use `NAME` child instead of `var_name` scalar. `for_block_scope` sem rule, `collect_decls` declaration rule, `resolve_names` exclusion for `for_name` role, and `hook_buchar_set_for_var_int_type` added to give the iterator `int` type. `..<` operator added to `<expr_tail>` grammar rule, producing `RangeExprASTNode`. `range(n)` and `range(a,b)` resolved by the lowering op by inspecting the `CallASTNode` callee name. Hoisted alloca mechanism (`alloca_ty_hoisted`, `allocaInsertIdx` in `LoweringContext`) added to the BIR builder to allow variable declarations after control-flow statements. Tests: `t26_for_range`.

**CORE-4 (`break`/`continue`):** `LoopControlASTNode{type:scalar}` added. Grammar rules in `<stmt>`. Lowering wired to existing Tier A `lower_loop_ctrl`. Test: `t28_break_continue`.

**CORE-5 (augmented assignment):** `AugAssignASTNode{op,TARGET,VALUE}` added. Grammar alternatives `+=`,`-=`,`*=`,`/=`,`%=` in `<ident_led_fork>`. New BUCHAR Tier C op `buchar_lower_aug_assign` loads current value, applies binary op, stores result. Test: `t29_aug_assign`.

**CORE-6 (`str()` cast):** `BuiltinKind::CastStr` added. Grammar `'str'` in `<primary_expr>`. Runtime helpers `buchar_cast_i64_to_str` and `buchar_cast_f64_to_str` (snprintf into ARC-managed `BucharString`). Core `emit_std_function` dispatches to `CastStrI64`/`CastStrF64` keyed variants. Test: `t30_cast_str`.

**CORE-7 (`bool()` cast):** `BuiltinKind::CastBool` added. Grammar `'bool'` in `<primary_expr>`. Inline i1 result (compare != 0). Also fixed `set_type_from_builtin_call_table` in `src/compiler/sem/ops/sem_ops.cpp` to handle all BUCHAR-specific builtins (`Print`, `Input`, `CastInt`, `CastFloat`, `CastStr`, `CastBool`). Test: `t31_cast_bool`.

**CORE-8 (`//` integer division):** `'//'` token added to `<mul_op>`. `binaryOperatorTyping` entry `numeric // numeric → int`. Core fix: `if (oper == "//") { sdiv_i64 }` always uses integer division. Test: `t32_integer_div`.

**CORE-9 (math rounding builtins):** `round`, `floor`, `ceil`, `trunc` wired end-to-end. `BuiltinKind::Floor` and `BuiltinKind::Ceil` added to the enum and all three dispatch sites. Runtime helpers `buchar_round_to_i64` (C `round` + FPToSI) and `buchar_trunc_to_i64` added. `floor`/`ceil` forward directly to C standard library. Test: `t33_math_rounding`.

**CORE-G (grammar substrate for objects and dynamic arrays):**

- CORE-G1: New `<postfix_suffix>` rule and `<postfix_expr>` level added to expression grammar. `<unary_expr>` now delegates to `<postfix_expr>`. All primary expressions (identifiers, keywords, literals) can be followed by `.field`, `.method(args)`, and `[index]` chains. `MemberExprASTNode{member_name,OBJECT,ARGS}` added.
- CORE-G2: `SubscriptASTNode{OBJECT,INDEX}` added. `'[' <expr> ']'` postfix suffix.
- CORE-G3: `array[T]`, `view[T]`, `list[T]`, `set[T]` added to `<type_expr>`. Four new AST type nodes: `ArrayTypeASTNode`, `ViewTypeASTNode`, `ListTypeASTNode`, `SetTypeASTNode`.
- CORE-G4: `array[T]()`, `list[T]()`, `set[T]()` constructor expressions added to `<primary_expr>` as keyword-callable forms. Three new constructor AST nodes. All lower to `buchar_lower_noop` until BUCHAR-5. `buchar_lower_noop` registered as both stmt and expr Tier C opcode.

**Files changed:** `src/compiler/lowering/ops/lower_ops.cpp` (core), `src/compiler/lowering/bir_to_llvm.cpp` (not changed), `include/bucle/compiler/lowering/context.hpp`, `include/bucle/compiler/bir/builder.hpp`, `src/compiler/bir/builder.cpp`, `src/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`, `src/compiler/sem/ops/sem_ops.cpp`, `src/compiler/dyn-lower/validator.cpp`, `src/compiler/dyn-lower/interpreter.cpp`, `src/gen/emit_lower_package.cpp`, `languages/buchar/ast/buchar_ast.json`, `languages/buchar/sem/buchar_sem.json`, `languages/buchar/sem/src/json_hooks.cpp`, `languages/buchar/sem/include/.../json_hooks.hpp`, `languages/buchar/lowering/buchar_lower.json`, `languages/buchar/lowering/src/lower_ops.cpp`, `languages/buchar/lowering/src/dynamic_lowerer.cpp`, `languages/buchar/lowering/src/buchar_runtime.cpp`, `languages/buchar/lowering/include/.../lower_ops.hpp`, `languages/buchar/grammar/modules/buchar_expressions.bgsyn`, `languages/buchar/grammar/modules/buchar_statements.bgsyn`, `languages/buchar/grammar/modules/buchar_types.bgsyn`.

**Generated files regenerated:** Yes — full `bucle gen --language buchar` + `bucle submit --language buchar --what all` cycle run at each milestone.

**Validated:** `python tests/buchar/harness/run_compile.py` — 32 tests pass (t01–t08, t10–t17, t18–t26, t28–t34). Dynamic == hardcoded for all cases.

**Remaining risk / known limitations:**

- `var` declarations after control-flow statements now work via the hoisted alloca mechanism. Negative float literals (`var y: float = -2.3`) trigger a pre-existing LLVM instruction-selection error; workaround: use positive literals.
- Math builtins `sin`, `cos`, `tan`, `exp`, `ln`, `log10`, `min`, `max` have no `BuiltinKind` mapping yet (grammar+sem wired, runtime not verified).

**CORE-11 (`match` statement):** `MatchASTNode`, `CaseItemASTNode` added. Grammar: `match expr: case val, val: body . else: body . .` Selector and case-item chains use `SequenceItemASTNode` wrappers so `collect_sequence_items` works correctly. Block scope added to `build_scopes`. `lower_case` Tier A op wired via `buchar_lower.json`. Tests: `t35_match_basic`, `t36_match_multiselect`.

**CORE-10 (tuples):** `TypeKind::Tuple` added to `include/bucle/compiler/sem/type.hpp`; element types stored in `params[]`. `TupleTypeASTNode`, `TupleLiteralASTNode`, `TupleUnpackASTNode` added to `buchar_ast.json`. Grammar: `tuple[T1,T2]` in `<type_expr>`; `(a, b)` tuple literal; `return a, b;` multi-value return; `a, b = expr;` unpack assignment; `var (a, b) := expr;` declare-and-unpack form (Option B — explicit declaration). Sem hooks: `hook_buchar_resolve_tuple_type`, `hook_buchar_resolve_tuple_literal_type`, `hook_buchar_declare_tuple_unpack`, `hook_buchar_resolve_tuple_unpack_types`. Lowering: `impl_buchar_lower_tuple_literal` (alloca struct, fill fields, load struct value), `impl_buchar_lower_tuple_unpack` (store struct to tmp, extract fields into target slots, auto-alloca new slots for declare form). Core fix: `TypeKind::Tuple` added to both `bir_type` (core `lower_ops.cpp`) and the BUCHAR-local `sem_to_bir`, both producing `typeStruct("tuple_N", ...)`. Tests: `t37_tuple_basic`, `t38_tuple_fn`, `t39_tuple_var_decl`. All 37 harness cases pass, dynamic == hardcoded.

---
