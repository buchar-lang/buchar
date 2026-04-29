# Lowering Package and Instruction Vocabulary

This document describes the lowering contract as it will be loaded, validated,
interpreted, and generated into native C++.

The lowering source of truth is the language lowering JSON file referenced by:

* `manifest.json -> lower.main`

That JSON is loaded into a shared `bucle::lower::LoweringPackage`.

The same package then drives:

* dynamic lowering interpretation in `bucle --mode dynamic`
* lowering C++ generation through `bucle gen lower`

---

## 1. Manifest wiring

The `lower` section in `manifest.json` is added alongside `sem`, using the
same resolution pattern:

```json
"lower": {
  "enabled": true,
  "main": "languages/pascalli/lowering/pascalli_lower.json",
  "outRoot": "out/generated/languages/pascalli/lowering"
}
```

The `submit` section gains a `"lowering"` artifact entry, mirroring `"sem"`:

```json
"lowering": { "from": "lowering", "to": "lowering" }
```

CMake source selection uses `BUCLE_LANG_<LANG>_LOWER_SOURCE = Dev | Stable`,
mirroring `BUCLE_LANG_<LANG>_SEM_SOURCE`.

The Stable tree is `languages/<lang>/lowering/` (the current `bir_lowerer.cpp`
and related files, left untouched).  The Dev tree is
`out/generated/languages/<lang>/lowering/`.

---

## 2. Top-level JSON shape

```json
{
  "language": "pascalli",
  "contractVersion": 1,
  "cppNamespace": "bucle::langs::pascalli::lowering",
  "generatedOutRoot": "out/generated/languages/pascalli/lowering",
  "hooks": {},
  "nodeHooks": {}
}
```

`hooks` declares named C++ escape hooks (see section 8).

`nodeHooks` maps AST node type names to hook descriptors (see section 3).

---

## 3. `nodeHooks` model

Each entry maps one AST node type name to a hook descriptor:

```json
"nodeHooks": {
  "NumberASTNode": {
    "mode": "expr",
    "steps": [ ... ]
  },
  "IfStatementASTNode": {
    "mode": "stmt",
    "hook": "lower_if_statement"
  }
}
```

Required fields per entry:

* `mode` — `"expr"` or `"stmt"` (see section 4)

Handler is specified as one of:

* `"steps": [ ... ]` — flat opcode list executed by the interpreter
* `"hook": "hookName"` — full delegation to a named C++ escape hook
* both — a flat step list followed by a trailing `invoke_hook` step

Nodes with no entry in `nodeHooks` are silently skipped by the walk loop.
This is the correct behavior for structural scaffolding nodes such as
`SequenceItemASTNode` or `LabelDeclarationBlockASTNode`.

---

## 4. Mode model

### `"mode": "expr"`

The walk loop visits the node's subtree in **post-order**.  The hook fires
after all descendants have been visited.

Contract:

* all child nodes are already visited; their emitted `ValueId`s are available
  as `val[childNode]` in the lowering context
* the hook reads child values and emits one `ValueId` for the current node
  into `val[currentNode]`
* the hook must not drive child traversal itself

Typical expr nodes: literals, identifiers, arithmetic operators, comparison
operators, function call expressions.

### `"mode": "stmt"`

The walk loop fires the hook **pre-order** (before any children are visited).
The hook drives child traversal explicitly using `lower_expr` and `lower_stmt`
opcodes.

Contract:

* no child nodes are visited before the hook fires
* the hook is responsible for visiting the children it needs, in the order it
  needs them, positioned into the correct basic blocks
* the hook may create basic blocks, reposition the builder, and manage loop
  and label state

Typical stmt nodes: assignment, procedure call, if/else, while, repeat, for,
case, goto, compound statement, procedure/function declaration.

---

## 5. Operand model

Operands are JSON objects with a `kind` field.  They appear as argument values
inside opcode `args` objects.

### `scalar_field`

```json
{ "kind": "scalar_field", "name": "value" }
```

Reads a scalar field from the current node.  The field must be a numeric,
boolean, or string scalar exposed by the node's AST descriptor.

Common field names: `"value"` (NumberASTNode), `"text"` (StringASTNode,
IdentifierASTNode), `"value"` (BooleanASTNode), `"oper"` (operator nodes).

### `child_val`

```json
{ "kind": "child_val", "name": "LHS" }
```

Reads the emitted `ValueId` of a child node from `val[child]`.  In `expr`
mode this is always safe because children are visited first.  In `stmt` mode
the `lower_expr` step must have been executed for the child before this
operand is read.

### `child_addr`

```json
{ "kind": "child_addr", "name": "LHS" }
```

Reads the lvalue address `ValueId` of a child node from `addr[child]`.  Used
for assignment left-hand sides.

### `sem_type`

```json
{ "kind": "sem_type", "node": { "kind": "current" } }
{ "kind": "sem_type", "node": { "kind": "child",   "name": "LHS" } }
```

Reads the resolved semantic type of the referenced node from
`sem::Context::resolvedType`.  Returns a symbolic type string: `"integer"`,
`"real"`, `"boolean"`, `"string"`, `"void"`, `"error"`.

### `sem_symbol`

```json
{ "kind": "sem_symbol", "node": { "kind": "current" } }
```

Reads the resolved `Symbol*` from `sem::Context::resolvedSymbol` for the
referenced node.

### `literal`

```json
{ "kind": "literal", "value": 0    }
{ "kind": "literal", "value": 1.5  }
{ "kind": "literal", "value": true }
{ "kind": "literal", "value": "EQ" }
```

An inline JSON literal used directly as an argument value.

---

## 6. Expression opcode vocabulary

Expression opcodes are valid in `"mode": "expr"` step lists.  Unless noted
otherwise, each opcode writes one `ValueId` into `val[currentNode]`.

### Constant emission

#### `emit_const_i64`

Args:
* `value` — `scalar_field` or `literal` integer

Effect: `Builder::const_i64(value)` → `val[currentNode]`

#### `emit_const_f64`

Args:
* `value` — `scalar_field` or `literal` double

Effect: `Builder::const_f64(value)` → `val[currentNode]`

#### `emit_const_i1`

Args:
* `value` — `scalar_field` or `literal` boolean

Effect: `Builder::const_i1(value)` → `val[currentNode]`

#### `emit_const_cstr`

Args:
* `value` — `scalar_field` or `literal` string

Effect: `Builder::const_cstr(value)` → `val[currentNode]`

### Memory

#### `emit_alloca`

Args:
* `type` — `sem_type` operand

Effect: `Builder::alloca_ty(birType)` → `val[currentNode]`

#### `emit_load`

Args:
* `type` — `sem_type` operand
* `addr` — `child_addr` or `child_val` operand (the slot pointer)

Effect: `Builder::load_ty(birType, addr)` → `val[currentNode]`

#### `emit_store`

Args:
* `type` — `sem_type` operand
* `addr` — address operand
* `value` — value operand

Effect: `Builder::store_ty(birType, addr, value)`.  Does not write
`val[currentNode]` (void instruction).

### Integer arithmetic

All take `lhs` and `rhs` as `child_val` or `literal` operands.  Result
written to `val[currentNode]`.

| Opcode | BIR builder call |
|---|---|
| `emit_add_i64` | `Builder::add_i64(lhs, rhs)` |
| `emit_sub_i64` | `Builder::sub_i64(lhs, rhs)` |
| `emit_mul_i64` | `Builder::mul_i64(lhs, rhs)` |
| `emit_sdiv_i64` | `Builder::sdiv_i64(lhs, rhs)` |
| `emit_srem_i64` | `Builder::srem_i64(lhs, rhs)` |
| `emit_and_i64` | `Builder::and_i64(lhs, rhs)` |
| `emit_or_i64` | `Builder::or_i64(lhs, rhs)` |
| `emit_xor_i64` | `Builder::xor_i64(lhs, rhs)` |
| `emit_shl_i64` | `Builder::shl_i64(lhs, rhs)` |
| `emit_lshr_i64` | `Builder::lshr_i64(lhs, rhs)` |
| `emit_not_i64` | `Builder::not_i64(operand)` — unary; takes single `operand` arg |

### Floating-point arithmetic

All take `lhs` and `rhs` operands.  Result to `val[currentNode]`.

| Opcode | BIR builder call |
|---|---|
| `emit_add_f64` | `Builder::add_f64(lhs, rhs)` |
| `emit_sub_f64` | `Builder::sub_f64(lhs, rhs)` |
| `emit_mul_f64` | `Builder::mul_f64(lhs, rhs)` |
| `emit_fdiv_f64` | `Builder::fdiv_f64(lhs, rhs)` |

### Comparisons

#### `emit_icmp`

Args:
* `pred` — `literal` string: `"EQ"`, `"NE"`, `"SLT"`, `"SLE"`, `"SGT"`, `"SGE"`
* `lhs`, `rhs` — `child_val` operands

Effect: `Builder::icmp_i64(pred, lhs, rhs)` → `val[currentNode]` (i1)

#### `emit_fcmp`

Args:
* `pred` — same literals as `emit_icmp`
* `lhs`, `rhs` — `child_val` operands

Effect: `Builder::fcmp_f64(pred, lhs, rhs)` → `val[currentNode]` (i1)

### Function call (expression form)

#### `emit_call`

Args:
* `symbol` — `sem_symbol` operand identifying the callee
* `args` — array of `child_val` operands, one per actual argument
* `ret_type` — `sem_type` operand for the return type

Effect:
* resolves `Function*` from `symToFn[symbol]`
* `Builder::call_v(fn, args, retBirType)` → `val[currentNode]`

---

## 7. Statement opcode vocabulary

Statement opcodes are valid in `"mode": "stmt"` step lists.  In V1 the
majority of complex stmt hooks (control flow, subroutine bodies) use
`invoke_hook`.  The opcodes below cover the declarative subset.

### Child traversal

#### `lower_expr`

Args:
* `child` — `{ "kind": "child", "name": "FIELDNAME" }`

Effect: runs `lowerExprTree(child)` — the full post-order expression
traversal of the subtree rooted at `child`.  After this step all nodes in
the subtree have entries in `val`.

#### `lower_stmt`

Args:
* `child` — `{ "kind": "child", "name": "FIELDNAME" }`

Effect: runs `lowerStatement(child)` — the statement-level dispatch for
`child` and its descendants.

### Slot management

#### `ensure_slot`

Args:
* `symbol` — `sem_symbol` operand

Effect: calls `ensure_symbol_slot(C, symbol)` — allocates an `alloca` slot
for the symbol if one does not already exist in `C.slots`.

### Hook invocation

#### `invoke_hook`

Args:
* `hook` — `literal` string naming the declared C++ escape hook

Effect: calls the named C++ hook with
`(lowering::Context&, const BaseASTNode&, std::string& err)`.  Identical in
role to the semantic `invoke_hook` mechanism.

---

## 8. C++ escape hooks

The `hooks` top-level object declares the named C++ escape hooks the
contract may call:

```json
"hooks": {
  "lower_if_statement":    { "description": "IfStatementASTNode lowering" },
  "lower_while_statement": { "description": "WhileStatementASTNode lowering" }
}
```

Every hook name referenced by `invoke_hook` in a `nodeHooks` step list must
be declared here.  The validator enforces this.

C++ registration (one call per hook, at static initialisation time):

```cpp
registerLoweringHook("lower_if_statement", &lower_if_statement_impl);
```

Hook signature:

```cpp
using LoweringHookFn =
    bool(*)(lowering::Context&, const bucle::ast::BaseASTNode&, std::string& err);
```

This mirrors the semantic hook signature.

---

## 9. Execution model

### Dynamic path (`bucle --mode dynamic`)

1. Load `LoweringPackage` from the path given by `manifest.json -> lower.main`.
2. Validate the package (hook names, opcode names, operand kinds, mode values).
3. Obtain the `sem::Context` produced by semantic execution.
4. Construct `lowering::Context` with the BIR module and the semantic context.
5. Start the walk from the program root node.
6. For each node encountered:
   * look up the node type name in `nodeHooks`
   * if no entry: skip
   * if `mode == "expr"`: node is reached in post-order; execute steps; write `val[node]`
   * if `mode == "stmt"`: node is reached pre-order by the statement driver; execute steps; steps drive child traversal via `lower_expr` / `lower_stmt`
7. Result: `bir::Module` populated with functions, basic blocks, and instructions.

### Hardcoded path (generated C++ or Stable C++)

Same pipeline semantics, materialised as compiled C++ lowering passes.

---

## 10. Validation rules

The validator enforces:

* `nodeHooks` entries must have a valid `mode` value
* every opcode name in a step list must be supported
* every `invoke_hook` target must be declared in `hooks`
* `emit_icmp` and `emit_fcmp` `pred` values must be one of the six supported
  comparison predicate strings
* `sem_type` node references must use `"current"` or `"child"`
* a hook descriptor must contain at least one of `steps` or `hook`

---

## 11. Generated C++ contract

`bucle gen lower --language <lang>` emits under
`out/generated/languages/<lang>/lowering/`:

```
include/bucle/langs/<lang>/lowering/generated_hooks.hpp
src/generated_hooks.cpp
src/generated_lowerer.cpp
```

* `generated_hooks.hpp` / `generated_hooks.cpp` — generated node-hook
  registration table; one entry per `nodeHooks` descriptor
* `generated_lowerer.cpp` — generated lowerer class wiring the hook table
  into the walk loop

The generated code calls the same shared BIR builder helpers and C++ escape
hooks as the interpreter.  The cppgen for lowering reuses the same emitter
framework used by `bucle gen sem`.

---

## 12. Relationship to the semantic contract

The semantic and lowering contracts are separate pipeline stages:

```
AST
 └─► sem::Context          (produced by semantic passes / pascalli_sem.json)
      └─► bir::Module      (produced by lowering / pascalli_lower.json)
           └─► LLVM IR
```

The lowering contract reads `sem::Context` facts as inputs (via `sem_type`,
`sem_symbol` operands and `invoke_hook` C++ implementations that access
`C.S`).  It never writes back to `sem::Context`.

The `invoke_hook` escape hatch in the lowering contract plays the same role
as `invoke_hook` in the semantic contract: it handles patterns that require
imperative C++ logic (primarily control-flow lowering and subroutine body
management) and is expected to shrink as the opcode vocabulary is extended.
