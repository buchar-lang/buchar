# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Planned

---

### Semantic generation

* Thread identifier case-sensitivity policy from language manifests into shared semantic helpers so Pascalli can switch to case-insensitive handling without semantic-pass rewrites.
* Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

---

### Pascalli language completeness

Roadmap phases L1–L8 in dependency order.
Each phase touches the same four layers: grammar → AST → semantic passes → lowering.

---

#### L1 — Immediate gaps

Small, independent items; no new type infrastructure required.

* **read / readln lowering** — semantic pass recognizes them; BIR/LLVM lowering is
  stubbed. Implement type-dispatched read functions (`read_i64`, `read_f64`,
  `read_cstr` via existing `read_line`) in the runtime and lowering visitor.
  Add stdin pipe support to the test harness.
* **Semantic guard: bare identifier must be a procedure** — the empty alternative
  in `<after_ident_statement_forking>` now parses `P;` correctly, but a bare
  variable or constant name (e.g. `n;`) is silently accepted by the grammar and
  produces no diagnostic. A semantic check in `procedure_call_statement_type`
  should reject callee identifiers that do not resolve to a Procedure or Builtin
  symbol.
* **Short-circuit `and` / `or`** — currently evaluated eagerly. Add lazy IR generation:
  branch on first operand, phi-merge result, preserving the boolean type.
* **Standard scalar builtins** — `abs`, `trunc`, `round`, `sqrt`, `sqr`, `pred`,
  `succ`, `ord`, `chr`. Each is one builtins-table entry + type signature + lowering
  dispatch. `abs` requires an overloaded entry (integer and real variants).
* **String standard operations** — `Length`, `Concat`, `Copy`, `Pos`, `Delete`,
  `Insert`. These map to C runtime helpers or a small inline runtime library.
* **Type alias section** — `type MyInt = integer;` — new grammar rule, new
  `TypeAliasDeclarationASTNode`, semantic alias resolution (`TypeKind::Alias`
  that resolves transparently to its base type).
* **Runtime ownership decision** — decide whether the runtime stays
  LLVM-materialized (current) or is externalized as a separately built library.

---

#### L2 — Record types (foundational investment)

Prerequisite for L3 (pointers). Everything interesting done with pointers in Pascal
is done through records.

* Grammar (`pascalli_types.bgsyn`): `type T = record field: type; ... end;`
* AST: `RecordTypeASTNode` (FIELDS), `FieldDeclarationItemASTNode` (IDENT, TYPE),
  `FieldAccessASTNode` (RECORD_VAR, FIELD_NAME, role).
* Semantic: `TypeKind::Record` with a named-field table. Field access resolves to
  field type. Field index must be resolved at semantic time so lowering can emit
  a constant GEP without re-scanning field lists.
* Lowering: `typeStruct(...)` in BIR. Field access via GEP at resolved index.
  Record-typed variables use `alloca` of the struct type.

---

#### L3 — Pointer types

Depends on L2; unlocks dynamic data structures (linked lists, trees, graphs).

* Grammar: `^T` type specifier; `p^` dereference; `@v` address-of; `nil` literal;
  `new(p)` and `dispose(p)` builtins.
* AST: `PointerTypeASTNode` (ELEMENT_TYPE), `DereferenceASTNode` (POINTER, role),
  `AddressOfASTNode` (VARIABLE), `NilLiteralASTNode`.
* Semantic: `TypeKind::Pointer` wrapping the pointee type. `p^` → pointee type
  (lvalue). `@v` → `^typeof(v)`. `nil` is a typed null pointer. Pointer comparisons
  (`= nil`, `<> nil`) → boolean.
* Lowering: `new` → `malloc(sizeof(T))` + bitcast; `dispose` → `free`; dereference
  → load from pointer; address-of → alloca address; `nil` → null pointer constant.

*No pointer arithmetic.* Pointer-typed value parameters (pass-by-address) are already
handled by the existing parameter mode infrastructure.

---

#### L4 — Enumeration types

Depends on type system infrastructure from L2/L3.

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
