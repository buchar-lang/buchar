# AST Computer — Concepts & Design

**Purpose.** The AST Computer is a tiny VM with **three registers** (`RA`, `RB`, `RC`) and a **stack** that owns AST nodes (`std::unique_ptr<BaseASTNode>`). It provides the primitive operations the assembler engine dispatches.

## State & Ownership

* `RA`, `RB`, `RC` each hold at most one node (`unique_ptr`).
* Stack is `vector<unique_ptr<BaseASTNode>>` (LIFO).
* All movement ops (`CREATE`, `PUSH`, `POP`, `SETNODE*`) are **move semantics** — ownership transfers; sources become empty.

## Primitives

* `create(Register, std::string type)`: constructs via `ASTNodeFactory`.
* `push(Register)`: moves node from register → stack; register becomes empty.
* `pop(Register)`: moves from stack top → register.
* `setField(Register, fieldName, std::string value)`: string field assignment (quotes stripped).
* `setField(Register dest, fieldName, Register src)`: set a pointer‑typed field to the raw pointer from `src` and clear `src`.
* `setNode(Register dest, fieldName, Register src)`: **move** the `unique_ptr` from `src` into `dest.field` (preferred for ownership).
* `take(Register) -> unique_ptr<BaseASTNode>`: extract node from a register.
* `getRegister(Register) -> BaseASTNode*`: non‑owning peek.

## Invariants

* After any move, the source slot is **empty**.
* Pushing from empty register / popping from empty stack → error.
* Creating into a register overwrites any existing node.

## Field Lookup (Case‑Insensitive)

The kernel stores field descriptor names **lowercased** and lowercases lookup keys. Any casing from the engine/parser is accepted.

## Debugging Tips

* Stepwise scripts (one instruction per `run`) make it easy to localize faults.
* Inspect fields via `getField("field", out)`; verify ownership invariants after `SETNODE*`.
