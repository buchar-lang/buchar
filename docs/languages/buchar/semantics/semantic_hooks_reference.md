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
cmake --build --preset "build-clang-cl-release-(buchar/stable)"
python tests/buchar/harness/run_compile.py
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
| `hook_buchar_resolve_expression_type` | `resolve_types` | `ExpressionTypeASTNode` | Builds symbolic expression type |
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
| `hook_buchar_check_let_symbolic_decl` | `resolve_types` | `LetSymbolicDeclASTNode` | Validates symbolic expression declaration |
| `hook_buchar_declare_basedim` | `collect_decls` | `BasedimDeclASTNode` | Registers dimensional system and base dimensions |
| `hook_buchar_declare_dim` | `collect_decls` | `DimDeclASTNode` | Registers derived dimension and alias |
| `hook_buchar_declare_prefix` | `collect_decls` | `PrefixDeclASTNode` | Registers SI-style prefix name and scale factor |
| `hook_buchar_declare_using_context` | `collect_decls` | `UsingDeclASTNode` | Activates dimensional system scope |
| `hook_buchar_declare_rules` | `collect_decls` | `RulesDeclASTNode` | Registers unit conversion rule block |
| `hook_buchar_declare_rebase` | `collect_decls` | `RebaseDeclASTNode` | Registers shadow-variable unit rebasing block |
| `hook_buchar_declare_grouped_value` | `collect_decls` | `GroupedValueDeclASTNode` | Declares all names in a grouped var/let declaration |
| `hook_buchar_declare_tuple_unpack` | `collect_decls` | `TupleUnpackASTNode` | Declares all unpack target symbols |
| `hook_buchar_declare_formal_param` | `collect_decls` | `FormalParamASTNode` | Declares symbolic expression formal parameter symbol |
