<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Semantic Hooks Reference

## Sources of Truth

* `languages/buchar/sem/buchar_sem.json`
* `languages/buchar/sem/src/json_hooks.cpp`
* `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`
* `languages/buchar/sem/src/passes.cpp` (generated from JSON)

## Adding a Hook — Correct Procedure

Adding a `hook_call` rule to BUCHAR requires changes at exactly four sites.
Three of those sites are derived automatically by the generator; one requires
permanent handwritten work.

### Site 1 — Handwritten (permanent)

Implement the hook and declare it:

**`json_hooks.hpp`:**
```cpp
void hook_buchar_my_rule(::bucle::sem::SemOpState& s);
```

**`json_hooks.cpp`** — implement the function, then add to
`registerBucharSemExtensions`:
```cpp
::bucle::sem::registerSemStateHook(
    "buchar", "hook_buchar_my_rule", &hook_buchar_my_rule);
```

The `SemOpState` carries `s.currentNode`, `s.sem` (the shared `Context`), and
`s.package`. Changes to `s.sem.resolvedType`, `s.sem.resolvedSymbol`, etc.
persist into the lowering pass.

### Site 2 — JSON source (canonical)

Add the rule to the correct pass in `buchar_sem.json`. For a typing rule, this
is the `resolve_types` pass. Use `"control": "continue"` unless the rule must
stop further rule processing for the same node.

```json
{
  "control": "continue",
  "match": { "all": [{ "op": "match_node_type",
                        "args": { "nodeType": "MyASTNode" } }] },
  "name": "my_rule",
  "steps": [{ "op": "hook_call", "args": { "fn": "hook_buchar_my_rule" } }]
}
```

Rule order inside a pass matters: rules run in declaration order. Post-order
traversal means children are typed before parents, so a parent-node typing rule
can read `s.sem.resolvedType[childNode]` safely.

### Sites 3 and 4 — Generated (regenerate, do not hand-edit)

Run the generator and promote to stable:

```powershell
bucle gen --language buchar
bucle submit --language buchar --what sem
cmake --build --preset build-llvm-mingw-release-stable
python tests/harness/test.py run buchar compile --strategy parity --build stable
```

The generator produces:

| Output file | What it adds |
| --- | --- |
| `passes.cpp` | `if (nmatch(node, "MyASTNode")) { hook_buchar_my_rule(_s); }` inside the relevant pass body — **this is the file that runs during normal compilation** |
| `package.cpp` | C++ `SemanticRule` struct for the interpreter path (dynamic mode) |

`bucle submit` promotes generated output from `out/generated/` to the stable
`languages/buchar/sem/src/` tree.

### Why passes.cpp matters

`passes.cpp` is the hardcoded pass driver. It is directly compiled and executed
by `buchar.exe` and `bucle compile` (hardcoded mode). The JSON interpreter
(`package.raw`) is only used in `bucle compile --mode dynamic`. If a rule is
added to the JSON and regenerated but the stable `passes.cpp` is stale, the
rule will silently have no effect during hardcoded compilation. The generator
and submit sequence is the designed fix; never leave a sem rule implemented only
in the JSON without regenerating.

## Manual Bypass (generator unavailable)

If `bucle gen --language buchar` cannot run (active generator work, broken
Blocker), edit the stable files directly as a temporary measure:

**`passes.cpp`** — add an if-block in the appropriate pass function:
```cpp
// rule: my_rule
if (nmatch(node, "MyASTNode")) {
    hook_buchar_my_rule(_s);
}
```

**`package.cpp`** — add a rule struct before `pass.postconditions`:
```cpp
{
  ::bucle::sem::SemanticRule rule;
  rule.name = "my_rule";
  rule.match = ::nlohmann::json::parse(
      "{\"all\":[{\"args\":{\"nodeType\":\"MyASTNode\"},\"op\":\"match_node_type\"}]}");
  rule.control = "continue";
  {
    ::bucle::sem::SemanticInstruction step;
    step.op = "hook_call";
    step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_my_rule\"}");
    rule.steps.push_back(std::move(step));
  }
  pass.rules.push_back(std::move(rule));
}
```

**`package.raw`** (the inline JSON string in `package.cpp`) — insert the same
rule JSON in the corresponding pass's `"rules"` array. Do not break the
outer C++ string literal.

These manual edits are temporary. Run the generator and submit as soon as
feasible to replace them with proper generated output.

## Registered Hooks

| Hook | Pass | Node matched | Purpose |
| --- | --- | --- | --- |
| `hook_buchar_propagate_name_type` | `resolve_types` | `LetValueDeclASTNode`, `VarValueDeclASTNode`, `DefParamASTNode` | Propagates declared or inferred type to the symbol and identifier |
| `hook_buchar_resolve_def_fn_type` | `resolve_types` | `DefFunctionDeclASTNode` | Builds `Function` sem type from parameters and return type |
| `hook_buchar_integer_promotion_warn` | `resolve_types` | `BinaryOpASTNode` | Warns when implicit numeric widening occurs |
| `hook_buchar_resolve_static_array_type` | `resolve_types` | `StaticArrayTypeASTNode` | Builds `TypeKind::StaticArray` with element type and `arrayDims` |
| `hook_buchar_resolve_subscript_type` | `resolve_types` | `SubscriptASTNode` | Sets result type to `StaticArray.params[0]` (element type), category `LValue` |
| `hook_buchar_resolve_quantity_array_type` | `resolve_types` | `QuantityArrayTypeASTNode` | Builds fixed-size physical quantity array type |
| `hook_buchar_resolve_tuple_type` | `resolve_types` | `TupleTypeASTNode` | Builds `TypeKind::Tuple` from element types |
| `hook_buchar_resolve_tuple_literal_type` | `resolve_types` | `TupleLiteralASTNode` | Resolves tuple literal type from element types |
| `hook_buchar_resolve_tuple_unpack_types` | `resolve_types` | `TupleUnpackASTNode` | Propagates element types to unpack target symbols |
| `hook_buchar_resolve_grouped_value_types` | `resolve_types` | `GroupedValueDeclASTNode` | Propagates shared type to all grouped declaration names |
| `hook_buchar_quantity_binary_op` | `resolve_types` | `BinaryOpASTNode` | Overrides result type for dimensional quantity arithmetic |
| `hook_buchar_quantity_unary_op` | `resolve_types` | `UnaryOpASTNode` | Overrides result type for dimensional quantity unary ops |
| `hook_buchar_resolve_dim_type` | `resolve_types` | `DimNameASTNode`, `DimBinaryOpASTNode`, `DimPowerASTNode`, `QuantityTypeASTNode` | Resolves dimensional expression to physical quantity type |
| `hook_buchar_resolve_primitive_as_dim` | `resolve_types` | `PrimitiveTypeASTNode` | Overrides float/int type with quantity type when identifier is a declared dimension |
| `hook_buchar_propagate_formal_type` | `resolve_types` | `FormalParamASTNode` | Propagates symbolic expression formal parameter type |
| `hook_buchar_set_for_var_int_type` | `resolve_types` | `ForASTNode` | Sets for-loop iteration variable to `int` type |
| `hook_buchar_check_let_symbolic_decl` | `resolve_types` | `ExpressionDeclASTNode` | Validates symbolic expression declaration |
| `hook_buchar_declare_basedim` | `collect_decls` | `BasedimDeclASTNode` | Registers dimensional system and base dimensions |
| `hook_buchar_declare_dim` | `collect_decls` | `DimDeclASTNode` | Registers derived dimension and alias |
| `hook_buchar_declare_prefix` | `collect_decls` | `PrefixDeclASTNode` | Registers SI-style prefix name and scale factor |
| `hook_buchar_declare_using_context` | `collect_decls` | `UsingDeclASTNode` | Activates dimensional system scope |
| `hook_buchar_declare_rules` | `collect_decls` | `RulesDeclASTNode` | Registers unit conversion rule block |
| `hook_buchar_declare_rebase` | `collect_decls` | `RebaseDeclASTNode` | Registers shadow-variable unit rebasing block |
| `hook_buchar_declare_grouped_value` | `collect_decls` | `GroupedValueDeclASTNode` | Declares all names in a grouped var/let declaration |
| `hook_buchar_declare_tuple_unpack` | `collect_decls` | `TupleUnpackASTNode` | Declares all unpack target symbols |
| `hook_buchar_declare_formal_param` | `collect_decls` | `FormalParamASTNode` | Declares symbolic expression formal parameter symbol |
| `hook_buchar_validate_reserved_names` | `validate_reserved_names` | `ProgramASTNode` | Rejects declarations that shadow builtin function or constant names |
| `hook_buchar_validate_call` | `resolve_builtins` | `CallASTNode` | Rejects calls to unresolved or non-callable callees; defers Variable/Parameter symbols to `resolve_types` (see note below) |
| `hook_buchar_resolve_type_decl` | `resolve_types` | `TypeDeclASTNode` | Resolves `type` declaration body to a Record or Function type and assigns it to the TypeName symbol's `declaredType` |
| `hook_buchar_resolve_record_construct` | `resolve_types` | `CallASTNode` | Overrides call result type to the Record type when callee is a TypeName with a Record `declaredType`; validates named constructor arguments |
| `hook_buchar_resolve_def_type_spec` | `resolve_types` | `DefTypeSpecASTNode` | Resolves `def(P,...)->R` function-type annotation to a `TypeKind::Function` sem type via `ensureRoutineType`; stores in `resolvedType[node]` |
| `hook_buchar_validate_typed_call` | `resolve_types` | `CallASTNode` | Post-type-resolution callability check for Variable/Parameter callees: emits `'name' is not callable` when `declaredType` is known and is not Function/Procedure (see note below) |
| `hook_buchar_check_forward_refs` | `check_forward_refs` | `ProgramASTNode` | Walks the program tree preorder and stamps `declOrder` on Variable symbols; reports an error when a reference resolves to a Variable whose `declOrder` is not yet set (forward reference) or is currently being initialized (self-reference) |
| `hook_buchar_check_function_returns` | `fixup_recursive_call_types` | `DefFunctionDeclASTNode` | Reports a missing-`return` error when the declared return type is not `void` and some reachable execution path through BODY has no `return` |
| `hook_buchar_check_return_type` | `resolve_types` | `ReturnASTNode` | Validates return statement legality and type against the enclosing function's declared return type |
| `hook_buchar_math_fn_dimensionless_check` | `resolve_types` | `CallASTNode` | Enforces dimensionless arguments for transcendental math functions; for `sqrt`, overrides the return type to `q^(1/2)` when the argument is a physical quantity |

## Current Collection, Aggregate, Module, and Validation Hooks

The JSON contract also dispatches the hooks below. This table documents
responsibilities; `buchar_sem.json` owns current membership. Query the JSON
directly when auditing coverage.

| Hook | Pass | Node(s) | Responsibility |
| --- | --- | --- | --- |
| `hook_buchar_apply_source_unit` | `resolve_types` | `LetValueDeclASTNode`, `VarValueDeclASTNode` | Apply `in UNIT` source-unit typing and scale facts. |
| `hook_buchar_check_cross_frame_read` | `fixup_recursive_call_types` | `IdentifierASTNode` | Reject a read or write of a value that lives in another routine's frame. A file's top-level values have program lifetime and are reachable; which *types* can be stored statically is a lowering decision, not a scope rule. |
| `hook_buchar_check_frame_storage` | `resolve_types` (program root), `fixup_recursive_call_types` (function roots, after their deferred bodies are typed) | function/program roots | Validate aggregate/fixed-string frame-storage limits. |
| `hook_buchar_validate_assignment_target` | `resolve_types` | assignment and augmented assignment | Validate direct and aggregate assignment-target mutability, including fixed writable references and specialised immutable-storage diagnostics. |
| `hook_buchar_declare_for_var_int_type` | `collect_decls` | `ForASTNode` | Declare the loop variable with integer type. |
| `hook_buchar_declare_show` | `collect_decls` | `ShowDeclASTNode` | Register display-only unit-system scope state. |
| `hook_buchar_declare_unit` | `collect_decls` | `UnitDeclASTNode` | Declare a unit name, dimension, and scale metadata. |
| `hook_buchar_fixup_call_return_type` | `fixup_recursive_call_types` | `CallASTNode` | Repair the result type of a call rejected by `hook_buchar_reject_call_before_definition`, so later checks see the callee's result rather than `error`. |
| `hook_buchar_reject_call_before_definition` | `resolve_types` | `CallASTNode` | Reject a call to an in-file function whose signature is not yet typed: one in top-level code, or earlier in an enclosing body, ahead of the callee's definition. Function bodies are typed after every signature. |
| `hook_buchar_propagate_let_const_value` | `resolve_types` | `LetValueDeclASTNode` | Preserve compile-time constant values for immutable declarations. |
| `hook_buchar_record_binary_op` | `resolve_types` | `BinaryOpASTNode` | Type supported record equality/inequality. |
| `hook_buchar_reject_bare_array` | `resolve_types` | array type/constructor | Reject ambiguous bare `array` dynamic-storage forms. |
| `hook_buchar_resolve_dynarray_type` | `resolve_types` | `DynArrayTypeASTNode` | Resolve dynamic-array element type, rank, and extents. |
| `hook_buchar_resolve_list_constructor` | `resolve_types` | `ListConstructorASTNode` | Infer/check constructed list element type. |
| `hook_buchar_resolve_list_type` | `resolve_types` | `ListTypeASTNode` | Resolve `list[T]`. |
| `hook_buchar_resolve_member_expr_type` | `resolve_types` | `MemberExprASTNode` | Resolve record fields and collection/string/unit member operations. |
| `hook_buchar_resolve_set_constructor` | `resolve_types` | `SetConstructorASTNode` | Infer/check constructed set key type. |
| `hook_buchar_resolve_set_type` | `resolve_types` | `SetTypeASTNode` | Resolve `set[T]` and key restrictions. |
| `hook_buchar_resolve_symbolic_call` | `resolve_types` | value declarations | Resolve the currently supported symbolic-call declaration path. |
| `hook_buchar_resolve_view_type` | `resolve_types` | `ViewTypeASTNode` | Resolve view element metadata for the parsed view surface. |
| `hook_buchar_string_binary_op` | `resolve_types` | `BinaryOpASTNode` | Type ARC/fixed string operations and mixed string/numeric concatenation. |
| `hook_buchar_validate_assignment_type` | `resolve_types` | `AssignmentASTNode` | Enforce assignment compatibility, including aggregates and strings. |
| `hook_buchar_validate_call_arguments` | `fixup_recursive_call_types` | `CallASTNode` | Validate final argument arity and types after call-type fixup. |
| `hook_buchar_validate_fixed_string_call_arguments` | `resolve_types` | `CallASTNode` | Check fixed-string argument compatibility and capacities. |
| `hook_buchar_validate_no_pq_assign_in_show` | `resolve_types` | assignment forms | Reject physical-quantity mutation inside display-only `show`. |
| `hook_buchar_validate_static_array_decl` | `resolve_types` | value declarations | Validate static-array initializer shape/type and declaration constraints. |
| `hook_buchar_validate_typed_decl_type_is_dim` | `resolve_types` | value declarations | Validate typed declarations whose annotation denotes a dimension/quantity. |

## Callability Validation — Two-Pass Design

Callability validation is split across two passes because `sym->declaredType`
for Variable and Parameter symbols is only populated during `resolve_types`,
but the primary callability hook runs in `resolve_builtins` (earlier).

See **Pass Ordering Constraints** in
[`semantic_overview.md`](semantic_overview.md) for the full explanation of this
invariant and the rule for where to place new callability checks.

Quick reference:

| What to check | Where to add |
| --- | --- |
| New `SymbolKind` that is never callable (regardless of type) | `hook_buchar_validate_call`, alongside the existing Function/Procedure/TypeName guards |
| Existing `SymbolKind` is callable only when `declaredType` is a specific kind | `hook_buchar_validate_typed_call`, after the existing Function/Procedure guard |
| `resolvedCall`-bound value builtins (pi, e) called as functions | Handled by the `valueBuiltins` check in the no-symbol fallthrough of `hook_buchar_validate_call`; a name missing from that table reads as an unknown identifier instead |
