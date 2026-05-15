# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Planned

---

### Semantic generation

* Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

---

### Pascalli language completeness

Roadmap phases L1–L8 in dependency order.
Each phase touches the same four layers: grammar → AST → semantic passes → lowering.

---

#### L1 — Immediate gaps

Small, independent items; no new type infrastructure required.

* **String operations: `Delete`, `Insert`** — in-place mutation of `i8*` strings
  requires writable string buffers and length tracking. Deferred until the string
  representation is clarified (currently static buffers / bare `i8*`).
* **Runtime ownership decision** — decide whether the runtime stays
  LLVM-materialized (current) or is externalized as a separately built library.

---

#### L3 — Pointer types

Depends on L2; unlocks dynamic data structures (linked lists, trees, graphs).
No pointer arithmetic. Pointer-typed value parameters already handled by existing parameter mode infrastructure.
Deferred: `p^.field` chained deref + field access (requires separate design pass after L3 base is stable).

##### P3-0 — Type + BIR infrastructure *(done)*

* `sem::TypeKind::Pointer` + `Type::pointeeType` field.
* `sem::helpers`: `createPointerType`, `getPointeeType`.
* BIR opcodes: `Op::PtrNull`, `Op::New`, `Op::Dispose` + builder methods.
* `bir_to_llvm.cpp`: lower three new opcodes (malloc/free get-or-insert pattern).
* `lower_ops.cpp` `bir_type()`: add `TypeKind::Pointer` case.
* Note: `bir::TypeKind::Ptr`, `Builder::typePtr`, and `lowerType(TK::Ptr)` already exist.

##### P3-1 — Grammar + AST nodes *(done)*

* Reserve `nil`, `new`, `dispose` as keywords.
* Grammar: `^T` pointer type spec; `p^` deref (postfix, expr); `@v` address-of (prefix, expr);
  `nil` literal; `p^ :=` deref assignment LHS; `new(ident)` and `dispose(ident)` statements.
* AST nodes: `PointerTypeASTNode` (ELEMENT_TYPE), `DereferenceASTNode` (POINTER, role),
  `AddressOfASTNode` (VARIABLE), `NilLiteralASTNode`, `NewStmtASTNode` (POINTER_VAR),
  `DisposeStmtASTNode` (POINTER_VAR).

##### P3-2 — Semantic passes *(done)*

* `resolve_pointer_type_spec`, `resolve_deref_type`, `resolve_address_of_type`,
  `resolve_nil_literal_type`, `resolve_new_stmt`, `resolve_dispose_stmt`.
* Pointer comparison (`= nil`, `<> nil`) → boolean: extend existing comparison resolver.

##### P3-3 — Lowering *(done)*

* `impl_lower_deref`, `impl_lower_address_of`, `impl_lower_nil`,
  `impl_lower_new_stmt`, `impl_lower_dispose_stmt`.
* Pointer comparison lowering: `icmp eq/ne` via existing `Op::Icmp`.

##### P3-4 — Tests

* `ptr_basic`, `ptr_nil`, `ptr_alias`, `ptr_param` — bootstrap goldens, `run_sem.py` → OK.

---

#### L4 — Enumeration types

Depends on type system infrastructure from L2/L3.

* **`chr` builtin** — `chr(integer): char`; requires a `char` type. Natural fit
  here once enum/char infrastructure exists.
* Grammar: `type Color = (Red, Green, Blue);`
* AST: `EnumTypeASTNode` (VALUES), `EnumValueASTNode` (IDENT).
* Semantic: each enumerant is a typed constant of `TypeKind::Enum`. `ord(e)` returns
  its ordinal. `pred` / `succ` are already in the builtins table.
* Lowering: integer ordinals (i64). No new BIR instruction needed.

---

#### L5 — Subrange types

Enables bounded index types for arrays; optional range-check mode.

* Grammar: `type Digits = 0..9;` (reuses existing `..` syntax from array bounds).
* AST: `SubrangeTypeASTNode` (LOW, HIGH).
* Semantic: `TypeKind::Subrange(base, low, high)`. Compatible with its base type for
  arithmetic. Constant-RHS assignments validated at compile time.
* Lowering: identical to base type in release mode. Optional bounds-check block
  behind a compile flag.

---

#### L6 — Procedure variables and forward declarations

Completes the type system's treatment of routines; enables function-pointer patterns.

* Grammar: `type Comparator = procedure(a, b: integer): boolean;`
* AST: `ProcedureTypeASTNode` (PARAMETERS, RETURN_TYPE).
* Semantic: `TypeKind::ProcedureType`. A variable of this type holds a callable
  address. Call through a procedure variable uses indirect dispatch.
* Lowering: procedure type → LLVM function pointer type. Indirect call via a new
  `call_indirect` BIR opcode.
* **Forward declarations** — already in grammar. Wire up: a forward-declared symbol
  is marked `forward`; its real definition must match the signature.

---

#### L7 — Set types (optional)

Lower priority; implement only if real use cases arise.

* `type CharSet = set of char;` / `set of Enum`.
* Operators: `in`, union (`+`), intersection (`*`), difference (`-`).
* Lowering: integer bitmask for sets ≤ 64 elements; pointer to bitarray for larger.
* Depends on L4.

---

#### L8 — Nested procedures and static links (optional, last)

Hardest phase; conflicts with the performance goal due to added indirection.
Implement only if real use cases require it.

* Nested procedure declarations inside a procedure body.
* Static link (parent frame pointer) passed as hidden first argument.
* Access to enclosing scope variables through the static link.
* Changes calling convention; requires the scope chain to carry frame addresses.

---

### BUCHAR preparation

* Keep BUCLE architecture changes open for BUCHAR reuse.
* Identify which Pascalli semantic/lowering helpers are genuinely language-agnostic
  and can be promoted to shared BUCLE infrastructure.
* Design a clearer long-term runtime ABI naming and ownership strategy.

---

## Notes

* PASCALLI remains the active proving ground; work done here should prepare
  reusable infrastructure for BUCHAR.
* Final fixes must remain in canonical sources, not only in generated outputs.
* The `run_sem.py` harness is the gating validation path for any lowering change.
* Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
* Correct sem harness: `python tests/harness/python/run_sem.py`
* Correct test cases root: `tests/pascalli/sem/`
* Open question: `src/cli/` eventual home — stays at `src/cli/` for now; revisit
  if a second tool is added.
