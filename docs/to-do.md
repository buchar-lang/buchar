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

#### L3 — Pointer types *(complete — see `done.md`)*

---

#### L4 — Enumeration types + ordinal integer subtypes + char

Depends on L2/L3. Adds `TypeKind::Enum`, `TypeKind::Char`, `TypeKind::Byte`,
`TypeKind::Shortint`, `TypeKind::Word`, `TypeKind::Longword` (`cardinal` = alias).
All ordinal types map to `typeI64()` in BIR; range enforcement is L5.
`pred`/`succ`/`ord` are already implemented in the lowering layer.
Char literals deferred; use `chr(n)` in tests.

##### E4-0 — Type system + BIR infrastructure *(done)*

* `TypeKind::Enum/Char/Byte/Shortint/Word/Longword` in `sem::TypeKind`.
* `Type::enumValues` field.
* `builtin_type_kind()`: 6 new entries; `cardinal` → `TypeKind::Longword`.
* `type_matches_name`: add `"ordinal"` wildcard (matches all 7 ordinal TypeKinds).
* Helpers: `createEnumType`, `getEnumOrdinal`, `getEnumValueCount`.
* `bir_type()`: 6 new cases, all `typeI64()`.
* `impl_load_symbol_value` fix: fall back to `constValue[sym->declNode]` for `Constant`
  symbols when use-site lookup misses (enables enum value lowering).
* `impl_lower_call_stmt` fix: fall back to `write_i64` when `ty->kind == Enum` and
  name-table lookup misses (user-named enum types).

##### E4-1 — Grammar + AST nodes *(done)*

* `pascalli_types.bgsyn`: `'char'`/`'byte'`/`'shortint'`/`'word'`/`'longword'`/`'cardinal'`
  alternatives (same `TypeSpecificationItemASTNode` pattern as `'integer'`).
* `<enum_type_spec>` rule: `'(' ident [',' ident]* ')'` → `EnumTypeASTNode(VALUES)`;
  each value wrapped in `SequenceItemASTNode { ITEM: EnumValueASTNode { IDENT } }`.
* AST JSON: `EnumTypeASTNode` (VALUES), `EnumValueASTNode` (IDENT).

##### E4-2 — Semantic passes *(done)*

* `declare_enum_values`: runs in `collect_decls` on `EnumTypeASTNode`; registers each
  value as `SymbolKind::Constant` in scope before `resolve_names` runs.
* `resolve_enum_type_spec`: post-order in `resolve_types`; creates `TypeKind::Enum`;
  fills `sym->declaredType` and `constValue[declNode]` with ordinal for each value.
* `builtinTypes` + `builtinReturnTypes`: add 6 type names; add `chr` → `Chr` → `"char"`.
* `BuiltinKind::Chr` added to `builtin.hpp`.
* `declarationRoles` + `none` list: add `"enum_value_declaration"`.
* `binaryOperatorTyping`: add `"ordinal" × "ordinal"` entries for arithmetic (+,-,*,div,mod)
  and comparison (=,<>,<,<=,>,>=) operators, replacing the integer cross-product.

##### E4-3 — Lowering *(done)*

* Runtime: add `write_char_i64(i64)` → `putchar((int)(char)v)`.
* `pascalli_lower.json` `writeFns`: add `char`/`byte`/`shortint`/`word`/`longword`/`cardinal`
  entries (`char` → `write_char_i64`; others → `write_i64`).
* `emit_std_function`: add `Chr` case → `C.val[&node] = argV` (identity; char is i64).
* `BuiltinKind::Chr` kind-name mapping in interpreter.

##### E4-4 — Tests

* `enum_basic`, `enum_compare`, `enum_pred_succ`, `enum_arith` — enum declarations,
  ordinal operations, pred/succ via ord().
* `char_chr_ord` — `chr(65)` write as char + `ord(c)` roundtrip.
* `subint_ops` — `byte`/`word` arithmetic, comparison, pred/succ.
* Target: `run_sem.py` → OK (54 tests, up from 48).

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
