<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic Package and Instruction Vocabulary

This document describes the current semantic contract as it is loaded, validated, interpreted, and generated into native C++.

The semantic source of truth is the language semantic JSON file referenced by:

* `manifest.json -> sem.main`

That JSON is loaded into a shared `bucle::sem::SemanticPackage`.

The same package then drives:

* dynamic semantic interpretation in `bucle --mode dynamic`
* semantic C++ generation through `bucle gen sem`

## 1. Shared package model

The current package model is defined by `bucle::sem::SemanticPackage` and related structs.

### Top-level package fields

The package contains:

* `language`
* `contractVersion`
* `cppNamespace`
* `generatedOutRoot`
* `namePolicy`
* `builtinTypes`
* `tables`
* `hooks`
* `passes`
* `raw`

`raw` preserves the original JSON object for hook implementations that still read package-specific JSON directly.

### Package substructures

The main substructures are:

* `SemanticNamePolicy`
* `SemanticOperand`
* `SemanticInstruction`
* `SemanticRule`
* `SemanticTraversal`
* `SemanticPass`

## 2. Top-level JSON shape

The current semantic JSON package has this shape:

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
  "builtinTypes": [],
  "tables": {},
  "hooks": {},
  "passes": []
}
```

## 3. Pass model

Each pass contains:

* `name`
* `kind`
* `requires`
* `reads`
* `writes`
* `traversal`
* `rules`
* `postconditions`

The pass list order is significant. Validation requires every pass named in `requires` to appear earlier in the package.

## 4. Traversal model

Each pass defines traversal explicitly.

Current supported traversal values are:

* `strategy = "walk"`
* `order = "preorder"` or `"postorder"`
* `roots = [ { "kind": "root" } ]`

`visitChildren` is stored in `SemanticTraversal`, but the current interpreter walks child nodes unconditionally through AST child field descriptors.

## 5. Rule model

Each rule contains:

* `name`
* `match`
* `steps`
* `control`

Current supported `control` values are:

* `continue`
* `break_node_rules`

`match` is a JSON object containing one or more of:

* `all`
* `any`
* `none`

Each array contains predicate instructions.

## 6. Operand model

The current contract uses explicit operand objects.

### Supported operand kinds

#### `currentNode`

```json
{ "kind": "currentNode" }
```

Resolves to the AST node currently being visited.

#### `field`

```json
{ "kind": "field", "name": "CALLEE" }
```

Resolves against the current node.

For child fields, it resolves to the child AST node.  
For scalar-field helper paths, interpreter logic may read the named scalar field from the current node.

#### `fact`

```json
{
  "kind": "fact",
  "table": "resolvedSymbol",
  "node": { "kind": "currentNode" }
}
```

Represents a semantic table lookup rooted at an AST node operand.

Current tables actively used by the interpreter are:

* `owningScope`
* `resolvedSymbol`
* `resolvedType`
* `constValue`
* `resolvedCall`
* `valueCategory`

#### `table`

```json
{ "kind": "table", "name": "builtins" }
```

Refers to a named top-level semantic table in the package.

#### `builtinType`

```json
{ "kind": "builtinType", "name": "integer" }
```

Refers to one builtin semantic type declared by the package.

#### `literal`

```json
{ "kind": "literal", "value": "RValue" }
```

Embeds a literal JSON value directly into the instruction.

#### `enclosingScope`

```json
{ "kind": "enclosingScope" }
```

Refers to the traversal scope that is active outside the current node.

This is used for scope-parent relationships and for declarations that must be inserted into the currently enclosing scope rather than the scope owned by the current node.

#### `root`

```json
{ "kind": "root" }
```

Used in traversal root declarations.

## 7. Validator contract

The current validator enforces these structural rules:

* the package must contain passes
* pass names must be unique
* `requires` must point to earlier passes
* traversal strategy must be `walk`
* traversal order must be `preorder` or `postorder`
* traversal roots must currently use `kind = "root"`
* every rule must contain a valid match clause and at least one step
* every rule control value must be supported
* every predicate opcode must be supported
* every action opcode must be supported
* referenced tables must exist
* `set_type` must reference a known builtin type
* `invoke_hook` must reference a declared hook
* selected pass lists must exist and satisfy dependency order

This validation is shared by:

* dynamic interpretation
* semantic C++ generation

## 8. Predicate instruction vocabulary

The current interpreter and validator support these predicate opcodes.

### `match_node_type`

Args:

```json
{ "nodeType": "ProcedureCallStatementASTNode" }
```

Meaning:

* succeeds when the current AST node has the requested node type

### `match_identifier_role`

Args:

```json
{ "role": "parameter" }
```

Meaning:

* succeeds when the current node exposes the requested parser-populated identifier role

### `if_bound`

Args:

```json
{
  "fact": {
    "kind": "fact",
    "table": "resolvedSymbol",
    "node": { "kind": "currentNode" }
  }
}
```

Meaning:

* succeeds when the referenced fact entry exists

### `if_unbound`

Args:

Same shape as `if_bound`.

Meaning:

* succeeds when the referenced fact entry does not exist

## 9. Action instruction vocabulary

The current validator and interpreter support these action opcodes.

### Scope operations

#### `create_scope`

Required args:

* `scopeKind`
* `ownerNode`
* `parentScope`

Current `scopeKind` strings:

* `Global`
* `Routine`
* `Block`
* `Loop`
* `Conditional`
* `Type`

Effect:

* creates a semantic scope in `bucle::sem::Context`

#### `set_owning_scope`

Required args:

* `target`
* `scopeFromOwner`

Effect:

* writes `owningScope[target]` using the scope owned by `scopeFromOwner`

### Declaration operations

#### `declare_symbol`

Required args:

* `symbolKind`
* `name`
* `scope`

Optional args:

* `recordDeclIdentifier`

Current `symbolKind` strings interpreted directly:

* `Procedure`
* `Function`
* `Parameter`
* `Variable`
* `Constant`
* `Label`

Effect:

* inserts one symbol into the target scope
* may also bind the declaration-site identifier node through `resolvedSymbol`

#### `declare_symbols_from_sequence`

Required args:

* `symbolKind`
* `names`
* `scope`

Optional args:

* `recordDeclIdentifiers`

Effect:

* walks a sequence-style AST field and declares one symbol per item

### Binding operations

#### `bind_identifier`

Required args:

* `target`
* `scope`

Effect:

* performs lexical lookup using package name policy
* writes `resolvedSymbol[target]` on success

#### `bind_builtin`

Required args:

* `callee`
* `builtinTable`
* `onlyIfNoResolvedSymbol`

Effect:

* classifies a call through the named builtin table
* writes builtin call information into `resolvedCall`
* may also materialize a builtin symbol and bind the callee identifier

### Hook operation

#### `invoke_hook`

Required args:

* `hook`
* `node`

Effect:

* calls a handwritten semantic hook registered under the declared hook name

### Typing operations

#### `set_type`

Required args:

* `target`
* `value`

Effect:

* writes `resolvedType[target]` from a builtin semantic type

#### `set_type_from_symbol`

Required args:

* `target`
* `symbol`

Effect:

* copies the declared type from a bound symbol

#### `set_value_category`

Required args:

* `target`
* `value`

Current literal values used by the interpreter:

* `Invalid`
* `RValue`
* `LValue`

Effect:

* writes `valueCategory[target]`

#### `apply_unary_operator_typing`

Required args:

* `operatorField`
* `operand`
* `table`

Effect:

* looks up the unary operator typing table
* writes `resolvedType[currentNode]`
* writes the canonical `error` type when no typing row matches

#### `apply_binary_operator_typing`

Required args:

* `operatorField`
* `lhs`
* `rhs`
* `table`

Effect:

* looks up the binary operator typing table
* writes `resolvedType[currentNode]`
* writes the canonical `error` type when no typing row matches

### Constant operation

#### `set_const_literal`

Required args:

* `target`
* `constKind`
* `value`

Current supported literal kinds:

* `String`
* `Bool`
* `Int`
* `Real`

Effect:

* writes a `ConstValue` entry for the target node

## 10. Helper-layer mapping

The current semantic runtime separates:

* package loading
* validation
* traversal and rule execution
* reusable semantic helpers
* handwritten hooks

The shared helper layer currently provides reusable operations for:

* builtin type materialization
* scope lookup by owner
* owning-scope writes
* symbol declaration
* builtin symbol materialization
* lexical lookup
* builtin classification through package tables
* type writes
* type propagation from symbols
* value-category writes
* constant-value writes
* identifier binding
* builtin call binding
* unary operator typing
* binary operator typing

Both:

* the interpreter
* generated native semantic passes

target this shared helper surface.

## 11. Execution model

The current dynamic execution model is:

1. load `SemanticPackage`
2. validate the package
3. resolve the execution order
4. seed builtin semantic types into `bucle::sem::Context`
5. walk each selected pass over the AST
6. evaluate rule matches per visited node
7. execute rule steps in order
8. populate `bucle::sem::Context`

The current native generated path uses the same package semantics, but materializes them as native C++ pass classes and registration code.

## 12. Generated semantic C++ contract

`bucle gen sem --language <lang>` currently emits:

* `package.hpp`
* `package.cpp`
* `passes.hpp`
* `passes.cpp`

under:

* `out/generated/languages/<lang>/sem/include/...`
* `out/generated/languages/<lang>/sem/src/...`

The generated package code materializes the validated semantic package.

The generated pass code materializes:

* native pass-class scaffolding
* pass registration
* native execution through the shared semantic execution surface

## 13. Current role in the lowering contract

The semantic package sits between:

* AST construction
* AST -> BIR lowering

Its purpose is to define how semantic facts are produced over the AST before execution-oriented lowering begins.
