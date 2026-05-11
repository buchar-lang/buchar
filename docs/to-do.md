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

#### MDA — Multi-dimensional arrays

Extends the existing 1D array infrastructure. All four phases must complete
before multi-dim arrays are usable end-to-end. MDA-2 and MDA-3 are done
jointly: grammar without lowering compiles but produces wrong BIR.

**Confirmed current state** (verified by compilation):
- `var m: array[1..3] of array[1..4] of integer;` — parses and resolves
  semantically; the nested `ArrayTypeSpecificationASTNode` is the ELEMENT_TYPE
  of the outer, resolved post-order. Alloca and GEP not yet correct for the
  nested case (depends on MDA-0 completing first).
- `m[i][j]` — parse error at the second `[`; the grammar has no rule for
  subscripting a non-identifier expression.

---

**MDA-1 — Verify nested array variable declarations**

After MDA-0, confirm that `var m: array[1..3] of array[1..4] of integer;`
allocates correctly. The alloca for `m` must use
`alloca_array(elemTy, outerCount)` where `elemTy` is the inner array type
(`array[1..4] of integer`, which is itself an array type in BIR). The existing
`ensure_slot` in the lowering calls `alloca_array` for `TypeKind::Array`; for
nested arrays `elemTy` would be the inner array's BIR struct type. Verify the
BIR is well-formed and the LLVM output produces a flat memory block of the
correct total size (3 × 4 × 8 bytes for `array[1..3] of array[1..4] of integer`).

---

**MDA-2 + MDA-3 — Multi-dim subscript access: grammar + lowering** (joint)

*Grammar (`pascalli_arithmetics.bgsyn`, `pascalli_statements.bgsyn`):*

After any `[index]` subscript is parsed and the `ArrayAccessASTNode` is on
the stack, allow another `[` to continue. The continuation grammar:

```
<subscript_continuation> =
    '[' <expression> ']' : {
        POP RA;                           // RA = index
        POP RB;                           // RB = array_access node (current base)
        SETB role 'array_element_rhs';
        CREATE RC ArrayAccessASTNode;
        SETNODEC ARRAY_VAR RB;
        SETNODEC INDEX RA;
        PUSH RC
    }
    ;
```

For assignment context the outermost subscript's role must be
`array_assignment_lhs`; all inner ones remain `array_element_rhs`.
The repeating `[ <subscript_continuation> ]` is added after the initial
`[index]` in both grammar rules.

*Semantic (`pascalli_sem.json`, `resolve_types`):*

`resolve_array_access_type` already handles `ArrayAccessASTNode` by reading
ARRAY_VAR's element type. For nested access, ARRAY_VAR is itself an
`ArrayAccessASTNode` whose resolved type is the inner array type. The same
opcode applies unchanged — it reads `resolvedType[ARRAY_VAR]` and extracts
the element type. No semantic opcode change needed.

*Lowering (`lower_ops.cpp`, `lower_ops.hpp`):*

`lower_array_access` currently gets the base pointer from the ARRAY_VAR
symbol's slot. For nested access, ARRAY_VAR is another `ArrayAccessASTNode`
(not a symbol). The fix: when ARRAY_VAR has no resolved symbol, fall back to
`C.addr[ARRAY_VAR]` (the address computed by the inner subscript). Concretely:
- For `array_assignment_lhs` role: the inner subscript puts its element pointer
  in `C.addr[innerNode]`; the outer subscript reads `C.addr[innerNode]` as
  its base and applies a second GEP.
- For `array_element_rhs` role: similar, but load from the resulting pointer.
No new BIR instruction needed — GEP is already available.

*Validation:*

```pascal
var m: array[1..3] of array[1..4] of integer;
m[2][3] := 42;
writeln(m[2][3])  { expected: 42 }
```

---

**MDA-4 — Tests**

Golden tests covering:
- Array type alias + subscript.
- 2D array declaration, write, read, row-sum pattern.
- `type Matrix = array[1..3] of array[1..4] of integer;` with type alias
  (depends on MDA-0).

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
