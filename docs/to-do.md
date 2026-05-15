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

#### L2 — Record types (foundational investment)

Prerequisite for L3 (pointers). Everything interesting done with pointers in Pascal
is done through records.

Decisions locked in:
- `record ... end` is valid as an inline `<type_specification>` everywhere (var, params, type aliases).
- BIR struct field access uses a new `Op::GEPStruct` instruction (not reusing `Op::GEP`).
- Chained field access `p.inner.x` (for nested records) is included in this phase,
  via a `<field_access_continuation>` grammar rule mirroring `<subscript_continuation>`.

**R2-0 — BIR struct body + `Op::GEPStruct` (BUCLE infrastructure)**
- `include/bucle/compiler/bir/instruction.hpp`: add `Op::GEPStruct` enum value
- `include/bucle/compiler/bir/builder.hpp`: declare `typeStruct(name, fieldTypes)`,
  `gep_struct(structTy, ptr, fieldIdx)`
- `src/compiler/bir/builder.cpp`: implement both; `gep_struct` emits `Op::GEPStruct`
  with `immI64 = fieldIdx`
- `src/compiler/lowering/bir_to_llvm.cpp`: complete `TK::Struct` case (set body
  from `T->params`); add `Op::GEPStruct` case emitting two-index `CreateInBoundsGEP`
  `{i32 0, i32 fieldIdx}`

**R2-1 — `TypeKind::Record` in sem (BUCLE infrastructure)**
- `include/bucle/compiler/sem/type.hpp`: add `TypeKind::Record`; add
  `std::vector<std::string> fieldNames` and `std::vector<const Type*> fieldTypes`
  to `sem::Type`
- `include/bucle/compiler/sem/helpers.hpp` + `src/compiler/sem/helpers.cpp`:
  add `createRecordType`, `getRecordFieldType`, `getRecordFieldIndex`

**R2-2 — Grammar + AST**
- `pascalli_types.bgsyn`: new `<field_declaration_item>` rule
  (`<identifier> ':' <type_specification> ';'` → `FieldDeclarationItemASTNode(IDENT, TYPE)`
  with role `field_name_declaration`); new `<record_type_spec>` rule
  (`'record' <field_declaration_item>+ 'end'` → `RecordTypeSpecificationASTNode(FIELDS)`);
  add `record` alternative to `<type_specification>`
- `pascalli_arithmetics.bgsyn` (`<after_ident_operand_forking>`): add `'.'` alternative
  for expression field access; new `<field_access_continuation>` rule for chained `.x.y`
- `pascalli_statements.bgsyn` (`<after_ident_statement_forking>`): add `'.'` alternative
  for assignment LHS with optional continuation chain
- `pascalli_ast.json` `pascalli_types` batch: `RecordTypeSpecificationASTNode (FIELDS)`,
  `FieldDeclarationItemASTNode (IDENT, TYPE)`
- `pascalli_ast.json` `pascalli_values` batch: `FieldAccessASTNode (RECORD_VAR, FIELD_NAME, role)`
- Add `TK_RECORD` keyword to lexer spec; regenerate and submit lexer, parser, AST

**R2-3 — Semantic passes**
- `pascalli_sem.json`: add `"field_name_declaration"` to `declarationRoles`; add
  `record_type_specification` rule in `resolve_types` pass (opcode
  `resolve_record_type_spec(fieldsField)`) and `field_access_type` rule (opcode
  `resolve_field_access_type(recordVarField, fieldNameField, roleField)`)
- `sem_ops.hpp` / `sem_ops.cpp`: `impl_sem_resolve_record_type_spec`,
  `impl_sem_resolve_field_access_type`
- `interpreter.cpp`, `validator.cpp`, `emit_sem_passes.cpp`: dispatch for both new opcodes
- Regenerate and submit sem passes

**R2-4 — Lowering**
- `lower_ops.cpp`: `bir_type()` handles `TypeKind::Record` → build BIR struct;
  `ensure_slot()` handles `TypeKind::Record` → `alloca_ty(structBirType)`;
  new `impl_lower_field_access(...)`: get base ptr from slot or `C.addr` (for chains),
  call `gep_struct`, store in `C.addr[&node]`, load to `C.val` for scalar RHS only
- `src/compiler/dyn-lower/validator.cpp`: add `"lower_field_access"` to allowed ops
- `pascalli_lower.json`: add `FieldAccessASTNode` hook with `lower_field_access` opcode
- Regenerate and submit lowering engine

**R2-5 — Tests**
- `tests/pascalli/sem/record_basic/`: Point record, assign/read x and y, print
- `tests/pascalli/sem/record_alias/`: type alias for record, use as var type and param
- `tests/pascalli/sem/record_nested/`: record field of record type, chained `p.inner.v`
- `tests/pascalli/sem/record_param/`: record as value param and `var` param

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
