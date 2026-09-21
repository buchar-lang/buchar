<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-5-6 — Typed record types

**Commit:** pending (2026-06-09)

The `type` keyword introduces named value types into BUCHAR. A type declaration has the form:

```buchar
type Point = record:
    x: float = 0.0;
    y: float = 0.0;
.
```

Records are value types — they live on the stack, copy by value on assignment, and require no heap
allocation or reference counting. Declared with `let`, a record is deeply immutable: any field
write produces a compile error. Declared with `var`, fields are assignable via `p.x = v`.

Construction uses a call-like named-argument form: `Point(x=1.0, y=2.0)`. Named args are
disambiguated at grammar level via an LL(1) fork — `IDENT =` after `(` selects the named-arg
path; a plain expression selects positional. Missing fields receive their declared defaults.

**Key implementation notes:**

- BUCHAR's type annotations share the dimension grammar, so `Point` in `let p: Point` would
  normally enter the physical-dimension resolver and fail. The fix intercepts `DimNameASTNode`
  identifiers that resolve to a `TypeName` symbol before the dimension-eval path runs.
- Default values are stored at lowering time by setting `sym->declNode = TypeDeclASTNode`
  (overwriting the name-identifier pointer left by `collect_decls`) so
  `impl_buchar_lower_record_construct` can walk the field chain and emit defaults for
  unprovided fields via `lowerExprCallback`.
- Field access uses `impl_buchar_lower_member_expr`, which sets both `C.val[node]` (loaded
  value) and `C.addr[node]` (field pointer for LHS use). `impl_lower_assign` uses the address
  for the store — the immutability check was extended to also cover the OBJECT of a
  member-expression LHS so `let p.x = v` is caught at compile time.
- `SymbolKind::TypeName` was already defined in BUCLE but unwired in both the dynamic
  interpreter (`parse_symbol_kind`) and the hardcoded emitter (`emit_symbol_kind`). Both gaps
  were fixed as part of this work.

Tests t101–t107: basic construction, defaults, copy semantics, field mutation, partial
constructor with non-zero defaults, let-write error, unknown-field error.
Full `run_compile.py` parity (hardcoded == dynamic, 108/108 OK).

**Deferred to 5-6 remaining:** field-wise `==`; type-alias form (`type X = Y`); `string`
fields → sem error; physical-dimension fields in records; array-of-records; constructor
type-mismatch error (t108, t109).

---
