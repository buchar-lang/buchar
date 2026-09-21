<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST Computer - Concepts & Design

**Purpose.** The AST Computer is a tiny VM with **four registers** (`RA`, `RB`, `RC`, `RD`) and a stack of non-owning AST-node handles. An internal arena owns newly created nodes. The VM provides the primitive operations dispatched by the assembler executor.

## State & Ownership

* `RA`, `RB`, `RC`, `RD` each hold at most one non-owning node handle.
* The stack is a LIFO stack of non-owning handles.
* `PUSH` / `POP` move handles. `SETNODE*` transfers ownership from the arena into a parent child field.

## Primitives

* `create(Register, std::string type)`: constructs via `ASTNodeFactory`.
* `push(Register)`: moves a handle from register to stack; register becomes empty.
* `pop(Register)`: moves a handle from stack top to register.
* `setField(Register, fieldName, std::string value)`: string field assignment (quotes stripped).
* `setField(Register dest, fieldName, Register src)`: attach the arena-owned child referenced by `src`.
* `setNode(Register dest, fieldName, Register src)`: ownership-attach alias used by assembler `SETNODE*`.
* `take(Register) -> unique_ptr<BaseASTNode>`: extract a node from the arena.
* `getRegister(Register) -> BaseASTNode*`: non-owning peek.

## Invariants

* `PUSH` clears its source register after placing the handle on the stack.
* `SETNODE*` preserves the source handle by default; legacy consuming behavior can be selected explicitly.
* Pushing from an empty register or popping from an empty stack is an error.
* Creating into a register overwrites the previous handle.

## Field Lookup (Case-Insensitive)

The kernel stores field descriptor names lowercased and lowercases lookup keys. Any casing from the engine/parser is accepted.

## Debugging Tips

* Stepwise scripts (one instruction per `run`) make it easy to localize faults.
* Use `LOGREG RA RB RC RD`, `LOGREGALL`, and `LOGSTACK` to inspect handles.
* Inspect fields via `getField("field", out)`; verify ownership invariants after `SETNODE*`.
