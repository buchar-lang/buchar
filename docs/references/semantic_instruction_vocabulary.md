# Semantic Pass Contract and Instruction Vocabulary

This document defines a generator-oriented semantic contract for future BUCLE semantic tooling.

The intention is:

* `bucle gen sem --language <lang>` will later read semantic contract files and generate native C++ semantic passes plus registration procedures
* `bucle.exe` may also provide an interpreted semantic engine for experimentation and debugging
* per-language cut CLIs such as `pascalli.exe` and `buchar.exe` should remain hardcoded compilers built from generated and handwritten C++ sources

So the contract below is designed first of all for:

* deterministic JSON parsing
* straightforward JSON-to-C++ generation
* explicit pass behavior over AST and `bucle::sem::Context`

It is not designed as free-form natural language written in JSON.

## 1. Design goals

The semantic contract should:

* stay above BIR and LLVM
* operate over AST nodes and semantic fact tables
* describe semantic passes in a machine-checkable way
* support generated C++ as the primary future execution backend
* remain compatible with an interpreted engine in `bucle.exe`
* remain compatible with a possible AST Engine-backed semantic executor later

The semantic contract should not:

* encode lowering policy directly
* encode backend policy
* replace handwritten advanced BUCHAR semantics
* rely on ad hoc or prose-like rule descriptions

## 2. Contract layers

The semantic contract has five layers:

1. semantic package
2. pass
3. rule
4. instruction call
5. operand

These layers should remain distinct.

### 2.1 Semantic package

The semantic package is the whole `<lang>_sem.json` file. It describes:

* language identity
* semantic helper configuration
* builtin/type/operator tables
* pass list
* custom hook declarations

### 2.2 Pass

A pass is an ordered unit of semantic work.

A pass defines:

* dependencies on previous passes
* traversal mode
* fact tables it reads
* fact tables it writes
* ordered rules
* postconditions

### 2.3 Rule

A rule is a single match-and-execute unit inside one pass.

A rule defines:

* match predicates
* ordered instruction calls
* optional node-local control flow after execution

### 2.4 Instruction call

An instruction call is one concrete semantic operation with a fixed opcode and fixed argument schema.

Instruction calls must be:

* side-effect defined
* statically named
* directly mappable to generated C++ helper calls

### 2.5 Operand

An operand is a typed way to reference:

* the current AST node
* a child field
* a semantic fact
* a named table
* a builtin type
* a literal constant

Operands must use explicit tagged forms. Informal string shorthands are not part of the canonical contract.

## 3. Top-level semantic package contract

Recommended top-level shape:

```json
{
  "language": "pascalli",
  "contractVersion": 1,
  "cppNamespace": "bucle::langs::pascalli::sem",
  "generatedOutRoot": "out/generated/languages/pascalli/sem",
  "namePolicy": {
    "caseSensitive": true,
    "canonicalization": "ascii"
  },
  "builtinTypes": [
    "void",
    "integer",
    "real",
    "boolean",
    "string",
    "error"
  ],
  "tables": {},
  "hooks": {},
  "passes": []
}
```

Required top-level keys:

* `language`
* `contractVersion`
* `namePolicy`
* `builtinTypes`
* `passes`

Optional top-level keys:

* `cppNamespace`
* `generatedOutRoot`
* `tables`
* `hooks`

## 4. Semantic fact tables

The contract assumes a shared `bucle::sem::Context` with AST-keyed fact tables.

Core tables:

* `owningScope`
* `declaredSymbol`
* `resolvedSymbol`
* `resolvedType`
* `resolvedCall`
* `valueCategory`
* `constValue`
* `diagnostics`

Future extension tables:

* `symbolicClass`
* `unitDimension`
* `shape`
* `purity`
* `effectClass`

Rules and instructions should read and write these tables explicitly.

## 5. Pass contract

Canonical pass shape:

```json
{
  "name": "resolve_names",
  "kind": "binding",
  "requires": ["build_scopes", "collect_decls"],
  "reads": ["owningScope", "declaredSymbol"],
  "writes": ["resolvedSymbol", "diagnostics"],
  "traversal": {
    "strategy": "walk",
    "order": "preorder",
    "roots": [{ "kind": "root" }]
  },
  "rules": [],
  "postconditions": []
}
```

Required pass keys:

* `name`
* `kind`
* `reads`
* `writes`
* `traversal`
* `rules`

Optional pass keys:

* `requires`
* `postconditions`

### 5.1 Pass kinds

Recommended standard pass kinds:

* `scope`
* `declaration`
* `binding`
* `typing`
* `const_eval`
* `desugar`

### 5.2 Pass execution order

Passes execute in the order they are listed, but a generated C++ pipeline should verify that:

* every pass named in `requires` exists
* every pass named in `requires` appears earlier in the pass list

## 6. Traversal contract

Traversal must be explicit, because generated C++ code needs a clear execution skeleton.

Canonical traversal object:

```json
{
  "strategy": "walk",
  "order": "preorder",
  "roots": [{ "kind": "root" }],
  "visitChildren": true
}
```

Required traversal keys:

* `strategy`
* `order`
* `roots`

Optional traversal keys:

* `visitChildren`

### 6.1 Supported traversal strategies

First semantic MVP should support only:

* `walk`

Meaning:

* recursively traverse the AST starting from the given roots
* visit each node once according to the chosen order

### 6.2 Supported traversal orders

First semantic MVP should support:

* `preorder`
* `postorder`

### 6.3 Supported roots

First semantic MVP should support:

* `{ "kind": "root" }`

Meaning:

* start from the main AST root passed into the semantic pipeline

### 6.4 Main traversal loop

The semantic contract assumes this node-level execution model:

```text
for each pass in passes:
  verify pass dependencies
  for each root in pass.traversal.roots:
    walk AST according to pass.traversal.order
      currentNode = visited AST node
      for each rule in pass.rules:
        if rule.match succeeds on currentNode:
          execute rule.steps in order
          apply rule.control
```

First semantic MVP should define rule control per visited node only. Global control transfers are intentionally out of scope.

## 7. Rule contract

Canonical rule shape:

```json
{
  "name": "bind_builtin_calls",
  "match": {
    "all": [
      { "op": "match_node_type", "args": { "nodeType": "ProcedureCallStatementASTNode" } }
    ]
  },
  "steps": [
    {
      "op": "bind_builtin",
      "args": {
        "callee": { "kind": "field", "name": "CALLEE" },
        "builtinTable": { "kind": "table", "name": "builtins" },
        "onlyIfNoResolvedSymbol": { "kind": "literal", "value": true }
      }
    }
  ],
  "control": "continue"
}
```

Required rule keys:

* `match`
* `steps`

Optional rule keys:

* `name`
* `control`

### 7.1 Match contract

The canonical match object is:

```json
{
  "all": [],
  "any": [],
  "none": []
}
```

All three keys are optional, but at least one of them should be present.

Meaning:

* `all` - every predicate must succeed
* `any` - at least one predicate must succeed
* `none` - every predicate must fail

Each predicate is itself an instruction call used in predicate position.

### 7.2 Rule control

First semantic MVP should support:

* `continue`
* `break_node_rules`

Meaning:

* `continue` - after this rule finishes, continue evaluating later rules for the same node
* `break_node_rules` - stop evaluating later rules for the same node and continue traversal

This is sufficient for straightforward generated C++ node loops.

## 8. Instruction call contract

Canonical instruction call shape:

```json
{
  "op": "set_type",
  "args": {
    "target": { "kind": "currentNode" },
    "value": { "kind": "builtinType", "name": "integer" }
  }
}
```

Required keys:

* `op`
* `args`

### 8.1 Instruction kinds

Instructions are used in two contexts:

* predicate context
* action context

Predicate instructions return boolean success or failure.

Action instructions perform semantic writes, diagnostics, helper calls, or custom hook calls.

An opcode should have exactly one declared instruction kind in the vocabulary.

### 8.2 Argument contract

`args` is a JSON object with fixed key names per opcode.

Rules:

* each opcode has a fixed required argument list
* optional arguments must be explicitly documented per opcode
* generated C++ should map each opcode to one helper call with explicit argument extraction
* no positional argument arrays should be used in the semantic contract

This is important for clean JSON-to-C++ code generation.

## 9. Operand contract

The earlier shorthand forms such as `$node` and `$type:integer` were useful for discussion, but they are not the canonical contract.

The canonical contract uses explicit tagged operand objects.

### 9.1 Supported operand forms

#### Current node

```json
{ "kind": "currentNode" }
```

Meaning:

* the AST node currently being visited in the traversal loop

#### Root

```json
{ "kind": "root" }
```

Meaning:

* the AST root passed into the semantic pipeline

#### Enclosing traversal scope

```json
{ "kind": "enclosingScope" }
```

Meaning:

* the semantic scope active in the traversal stack immediately outside the current node
* for the traversal root, this is `null`

This operand exists because some semantic operations depend on traversal context rather than on AST-keyed fact tables alone. Typical examples:

* creating a routine or block scope whose parent is the scope active before entering the current node
* declaring a routine symbol in the parent scope while the routine node itself owns a child routine scope

#### Child field

```json
{ "kind": "field", "name": "CALLEE" }
```

Meaning:

* resolve the named child or scalar field of the current node

First semantic MVP assumes field access is always from the current node. Nested field paths can be added later if needed.

#### Fact lookup

```json
{ "kind": "fact", "table": "resolvedSymbol", "node": { "kind": "currentNode" } }
```

Meaning:

* read one semantic fact from a named table for a given node

#### Table reference

```json
{ "kind": "table", "name": "builtins" }
```

Meaning:

* reference a named semantic lookup table defined at top level

#### Builtin type

```json
{ "kind": "builtinType", "name": "integer" }
```

Meaning:

* reference one canonical builtin semantic type

#### Literal

```json
{ "kind": "literal", "value": "RValue" }
```

Meaning:

* embed a literal JSON value directly into the instruction call

### 9.2 Operand typing rules

Each opcode defines what operand kinds are valid for each argument.

Example:

* `set_type.value` accepts:
  * `builtinType`
  * later possibly `fact`
* `bind_builtin.builtinTable` accepts:
  * `table`

This must be documented opcode by opcode so a generator can reject invalid contracts before generating C++.

## 10. Vocabulary by opcode

The first vocabulary should stay small and finite.

Each opcode below is declared with:

* instruction kind
* required arguments
* effect

### 10.1 Predicate opcodes

#### `match_node_type`

Kind:

* predicate

Required args:

* `nodeType` - `literal(string)`

Effect:

* succeeds if the current node has the given AST node type

#### `match_identifier_role`

Kind:

* predicate

Required args:

* `role` - `literal(string)`

Effect:

* succeeds if the current node is an identifier node with the given parser-populated role

#### `match_operator`

Kind:

* predicate

Required args:

* `field` - `field`
* `value` - `literal(string)`

Effect:

* succeeds if the named scalar field equals the given operator text

#### `if_bound`

Kind:

* predicate

Required args:

* `fact` - `fact`

Effect:

* succeeds if the referenced fact entry exists

#### `if_unbound`

Kind:

* predicate

Required args:

* `fact` - `fact`

Effect:

* succeeds if the referenced fact entry does not exist

#### `if_type`

Kind:

* predicate

Required args:

* `target` - `fact`
* `value` - `builtinType`

Effect:

* succeeds if the referenced type fact equals the given builtin type

#### `if_const`

Kind:

* predicate

Required args:

* `target` - `fact`

Effect:

* succeeds if a constant value exists for the referenced node

### 10.2 Scope opcodes

#### `create_scope`

Kind:

* action

Required args:

* `scopeKind` - `literal(string)`
* `ownerNode` - `currentNode` or `field`
* `parentScope` - `fact` or `enclosingScope` or `literal(null)`

Effect:

* creates a semantic scope object
* associates it with the given owner node internally

#### `set_owning_scope`

Kind:

* action

Required args:

* `target` - `currentNode` or `field`
* `scopeFromOwner` - `currentNode` or `field`

Effect:

* writes `owningScope[target] = scope(ownerNode = scopeFromOwner)`

### 10.3 Declaration opcodes

#### `declare_symbol`

Kind:

* action

Required args:

* `symbolKind` - `literal(string)`
* `name` - `field`
* `scope` - `fact` or `enclosingScope`

Optional args:

* `declType` - `field` or `builtinType`
* `recordDeclIdentifier` - `literal(bool)`

Effect:

* creates and inserts one semantic symbol

#### `declare_symbols_from_sequence`

Kind:

* action

Required args:

* `symbolKind` - `literal(string)`
* `names` - `field`
* `scope` - `fact` or `enclosingScope`

Optional args:

* `declType` - `field` or `builtinType`
* `recordDeclIdentifiers` - `literal(bool)`

Effect:

* declares multiple symbols from a sequence-shaped AST field

### 10.4 Binding opcodes

#### `bind_identifier`

Kind:

* action

Required args:

* `target` - `currentNode`
* `scope` - `fact`

Effect:

* canonicalizes the identifier name according to `namePolicy`
* performs lexical lookup through the scope chain
* writes `resolvedSymbol[target]` on success

#### `bind_builtin`

Kind:

* action

Required args:

* `callee` - `field`
* `builtinTable` - `table`
* `onlyIfNoResolvedSymbol` - `literal(bool)`

Effect:

* classifies the call as a builtin call when the callee matches a builtin table entry
* respects source declarations when `onlyIfNoResolvedSymbol` is true

### 10.5 Typing opcodes

#### `set_type`

Kind:

* action

Required args:

* `target` - `currentNode` or `field`
* `value` - `builtinType`

Effect:

* writes `resolvedType[target]`

#### `set_type_from_symbol`

Kind:

* action

Required args:

* `target` - `currentNode` or `field`
* `symbol` - `fact`

Effect:

* sets the target node type from the referenced symbol's declared type

#### `apply_unary_operator_typing`

Kind:

* action

Required args:

* `operatorField` - `field`
* `operand` - `field`
* `table` - `table`

Effect:

* consults a unary typing table and writes `resolvedType[currentNode]`

#### `apply_binary_operator_typing`

Kind:

* action

Required args:

* `operatorField` - `field`
* `lhs` - `field`
* `rhs` - `field`
* `table` - `table`

Effect:

* consults a binary typing table and writes `resolvedType[currentNode]`

#### `set_value_category`

Kind:

* action

Required args:

* `target` - `currentNode` or `field`
* `value` - `literal`

Effect:

* writes `valueCategory[target]`

### 10.6 Constant-evaluation opcodes

#### `set_const_literal`

Kind:

* action

Required args:

* `target` - `currentNode` or `field`
* `constKind` - `literal(string)`
* `value` - `field` or `literal`

Effect:

* writes a constant value for the target node

#### `set_const_from_symbol`

Kind:

* action

Required args:

* `target` - `currentNode` or `field`
* `symbol` - `fact`

Effect:

* writes the symbol's constant value if available

#### `fold_unary_const`

Kind:

* action

Required args:

* `operatorField` - `field`
* `operand` - `field`
* `table` - `table`

Effect:

* applies a unary constant-folding table and writes `constValue[currentNode]` on success

#### `fold_binary_const`

Kind:

* action

Required args:

* `operatorField` - `field`
* `lhs` - `field`
* `rhs` - `field`
* `table` - `table`

Effect:

* applies a binary constant-folding table and writes `constValue[currentNode]` on success

### 10.7 Diagnostic opcodes

#### `emit_diagnostic`

Kind:

* action

Required args:

* `code` - `literal(string)`
* `message` - `literal(string)`
* `node` - `currentNode` or `field`

Effect:

* appends one semantic diagnostic

#### `mark_error_type`

Kind:

* action

Required args:

* `target` - `currentNode` or `field`

Effect:

* writes the canonical semantic `error` type to the target

### 10.8 Hook opcodes

#### `invoke_hook`

Kind:

* action

Required args:

* `hook` - `literal(string)`
* `node` - `currentNode` or `field`

Effect:

* calls a named handwritten semantic hook

This is the intended escape hatch for advanced BUCHAR-specific semantics.

## 11. Generic BUCLE semantic helpers

The contract assumes reusable helper APIs in shared BUCLE infrastructure.

Recommended helper families:

* scope creation helpers
* scope ownership helpers
* symbol creation and insertion helpers
* lexical lookup helpers
* name canonicalization helpers
* builtin resolution helpers
* operator typing helpers
* constant-folding helpers
* diagnostic emission helpers
* semantic postcondition verifiers

Generated C++ passes and interpreted passes should call the same helper families.

## 12. Canonical example passes

The examples below use the stricter canonical contract rather than the earlier prose-like `when` / `then` style.

### 12.1 `build_scopes`

```json
{
  "name": "build_scopes",
  "kind": "scope",
  "reads": [],
  "writes": ["owningScope"],
  "traversal": {
    "strategy": "walk",
    "order": "preorder",
    "roots": [{ "kind": "root" }]
  },
  "rules": [
    {
      "name": "program_global_scope",
      "match": {
        "all": [
          { "op": "match_node_type", "args": { "nodeType": "ProgramDeclarationASTNode" } }
        ]
      },
      "steps": [
        {
          "op": "create_scope",
          "args": {
            "scopeKind": { "kind": "literal", "value": "Global" },
            "ownerNode": { "kind": "currentNode" },
            "parentScope": { "kind": "literal", "value": null }
          }
        },
        {
          "op": "set_owning_scope",
          "args": {
            "target": { "kind": "currentNode" },
            "scopeFromOwner": { "kind": "currentNode" }
          }
        }
      ],
      "control": "continue"
    }
  ],
  "postconditions": []
}
```

### 12.2 `resolve_builtins`

```json
{
  "name": "resolve_builtins",
  "kind": "binding",
  "requires": ["resolve_names"],
  "reads": ["resolvedSymbol"],
  "writes": ["resolvedCall"],
  "traversal": {
    "strategy": "walk",
    "order": "preorder",
    "roots": [{ "kind": "root" }]
  },
  "rules": [
    {
      "name": "bind_builtin_procedure_call",
      "match": {
        "all": [
          { "op": "match_node_type", "args": { "nodeType": "ProcedureCallStatementASTNode" } }
        ]
      },
      "steps": [
        {
          "op": "bind_builtin",
          "args": {
            "callee": { "kind": "field", "name": "CALLEE" },
            "builtinTable": { "kind": "table", "name": "builtins" },
            "onlyIfNoResolvedSymbol": { "kind": "literal", "value": true }
          }
        }
      ],
      "control": "continue"
    }
  ],
  "postconditions": []
}
```

### 12.3 `resolve_types`

```json
{
  "name": "resolve_types",
  "kind": "typing",
  "requires": ["resolve_names", "resolve_builtins"],
  "reads": ["resolvedSymbol", "resolvedCall"],
  "writes": ["resolvedType", "valueCategory", "constValue"],
  "traversal": {
    "strategy": "walk",
    "order": "postorder",
    "roots": [{ "kind": "root" }]
  },
  "rules": [
    {
      "name": "number_literal_type",
      "match": {
        "all": [
          { "op": "match_node_type", "args": { "nodeType": "NumberASTNode" } }
        ]
      },
      "steps": [
        {
          "op": "set_type",
          "args": {
            "target": { "kind": "currentNode" },
            "value": { "kind": "builtinType", "name": "integer" }
          }
        },
        {
          "op": "set_value_category",
          "args": {
            "target": { "kind": "currentNode" },
            "value": { "kind": "literal", "value": "RValue" }
          }
        },
        {
          "op": "set_const_literal",
          "args": {
            "target": { "kind": "currentNode" },
            "constKind": { "kind": "literal", "value": "Int" },
            "value": { "kind": "field", "name": "value" }
          }
        }
      ],
      "control": "continue"
    },
    {
      "name": "binary_operator_type",
      "match": {
        "all": [
          { "op": "match_node_type", "args": { "nodeType": "BinaryOperatorASTNode" } }
        ]
      },
      "steps": [
        {
          "op": "apply_binary_operator_typing",
          "args": {
            "operatorField": { "kind": "field", "name": "oper" },
            "lhs": { "kind": "field", "name": "LHS" },
            "rhs": { "kind": "field", "name": "RHS" },
            "table": { "kind": "table", "name": "binaryOperatorTyping" }
          }
        }
      ],
      "control": "continue"
    }
  ],
  "postconditions": []
}
```

## 13. Backend targets for the same contract

### 13.1 Primary future backend: generated C++

This is the main target of the contract.

The intended mapping is:

* pass JSON -> generated C++ pass class
* rule JSON -> generated node-local `if` block
* instruction call -> one helper call or one small inlined helper wrapper
* pass list -> generated registration procedure

This is why the contract uses:

* explicit object keys
* fixed argument names
* no positional arrays for instructions
* no prose-like rule shapes

### 13.2 Interpreted semantic engine in `bucle.exe`

The same contract can also drive an interpreted engine for:

* experimentation
* teaching
* debugging semantic rules before generation
* tracing semantic behavior

But the interpreted engine is secondary to the generated-C++ target.

### 13.3 Possible AST Engine-backed semantic executor

If BUCLE later extends AST Engine into a semantic execution substrate, the same contract can be compiled into a semantic instruction stream.

Important rule:

* the semantic instruction vocabulary must stay distinct from the current AST-construction instruction set
* AST Engine should adapt to this semantic contract, not the other way around

## 14. Recommended first implementation scope

The first `bucle gen sem` phase should only target the declarative core:

* builtin names and builtin kinds
* canonical scalar types
* name policy
* declaration categories
* scope-building patterns
* operator typing tables
* simple constant-folding tables
* generated pass scaffolding

The first `bucle gen sem` phase should not try to fully describe:

* deep type inference
* fixpoint analyses
* BUCHAR symbolic algebra
* dimensional reasoning
* differentiation logic

Those should continue to use controlled handwritten hook entry points until the shared semantic infrastructure matures further.
