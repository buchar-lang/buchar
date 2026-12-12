<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-8a - `sparsearray` and `sparsematrix`: types, assembly, finalisation, access

**Commit:** `007f2716` (2026-08-13)

The sparse half of DG-5-C, end to end: two new `TypeKind`s, a COO assembly buffer,
a CSR compute matrix, the conversion between them, element access, and the
cross-module path that closes the last 5-11 residual (G6).

```buchar
var k: sparsearray[float, 4, 4];
k.add(0, 0, 1.5);
k.add(0, 0, 4.0);          # duplicate contribution
k.add(1, 1, 3.0);
k.add(1, 1, -3.0);         # cancels
let a: sparsematrix[float, 4, 4] = sparsematrix[float, 4, 4](k);
print(a[0, 0]);            # 5.5 — merged
print(a[1, 1]);            # 0   — dropped, then read as the implicit zero
```

**Dense needed no new representation, and that is the load-bearing claim.**
`vector[T, n]` and `matrix[T, n, m]` are grammar spellings that build rank-1 and
rank-2 `DynArrayTypeASTNode`: no `TypeKind`, no sem type, no lowering, no ARC. They
worked end to end the moment the grammar fork existed, which is the evidence
DG-5-C's split-by-role model wanted. A `spelling` scalar on the node carries which
keyword was written, because without it `vector[float, 3, 4]` would silently be a
rank-2 array under a rank-1 name.

**The storage tag has no grammar position of its own.** A tag and an extent are
both identifiers, so no LL(1) fork separates them; the parser hands over a flat
list and semantics reads "exactly two extents, optional third naming a format".
Reserving `csr`/`csc`/`bsr` as lexer keywords was rejected — it would burn
plausible identifiers language-wide to disambiguate one bracket. The payoff is the
better diagnostic: a third item that is not a format is reported as such, not as a
parse failure, and `csc` (a roadmap format) reads differently from `bogus` (a typo).

**Finalisation is the existing collection-conversion constructor**, so sorting,
merging duplicates by summation, dropping explicit zeros and validating
coordinates are its *defined semantics* rather than keyword arguments nobody can
spell yet. Counting-sort by row, prefix sum, scatter, then per-row insertion sort
with in-place compaction — the write cursor can never overtake the read cursor,
because merging and zero-dropping only remove entries. `isFloat` is passed rather
than inferred: merging *adds*, and `i64`/`f64` are both eight bytes, so width
cannot tell `add` from `fadd`.

**DG-5-AB lands in two halves.** Statically, `A[i, j] = v` on a finalised matrix is
rejected *unconditionally* — whether a coordinate is stored is a property of the
data, so no analysis separates "overwrite" from "insert", and the second changes a
structure CSR does not change. Dynamically, `.update` faults on an absent
coordinate. There is deliberately **no address-producing form** of the sparse
subscript: an unstored coordinate has no address, and handing one out is exactly
how a read becomes a silent structural insert.

**Four things measurement contradicted, each recorded because each was a claim
about behaviour rather than a guess.**

- *Quantity elements already work in-file, and do not cross a module boundary.*
  Step 0 proved `dynarray[newton, 3]` handles declaration, literal init, subscript
  with dimension checking, `for`, and deep copy — but `materialize_type_spec`
  resolves the element `newton` through `lookup_named_type`, and a dimension is not
  a named type. Cross-module dimension materialisation is a sub-project, not the
  "sem-only gap" the phase spec assumed; it is left as a residual (below).
- *`arraySize` is not the quantity-array field.* DG-5-AA said to "remove the
  `arraySize > 0` array case"; `ensureStaticArrayType` sets that same field as the
  product of dimensions and lowering reads it to size buffers. Following the gate
  literally would have broken static arrays. What retires is only the sem hook that
  stamps `arraySize` onto a *PhysicalQuantity*.
- *The sem→BIR mapping is duplicated, and only one copy was obvious.* Core's
  `bir_type` is a second parallel table whose `default:` arm returns i64, so a
  missing kind is not an error but an integer — surfacing far downstream as
  `call @…clone(i64 %3)`. Three core sites needed the kinds, not one: `bir_type`,
  `is_arc_pointer_global`, `ensure_slot`.
- *There are two cross-module storability allowlists, in different layers.*
  `is_global_storable` (sem) and `storage_class` (lowering). Missing either rejects
  the global; the second only surfaced once the first was fixed. The spec also named
  `is_unit_var_storable`, which is PASCALLI's and unreachable from a BUCHAR type.

A fifth measurement became its own phase. After both allowlists, a sparse module
global still segfaulted, and the same three-line program with `dynarray` — untouched
code — segfaulted identically. That is a pre-existing defect of the class-1 global
path, filed as **5-24**; this phase worked around it for its own two kinds with a
`sparseSemTy` slot that fires ahead of the no-initializer early return, and left
`dynarray`, `list` and `set` byte-identical to before.

## Files changed

- `include/bucle/compiler/sem/type.hpp`: `TypeKind::SparseArray`,
  `TypeKind::SparseMatrix`, and one field, `sparseStorage` — an opaque tag core
  stores and never interprets (LA1).
- `include/bucle/compiler/sem/helpers.hpp`, `src/compiler/sem/helpers.cpp`:
  `ensureSparseArrayType` / `ensureSparseMatrixType` beside the other Tier-A
  builders, so the in-file resolver and the module pass cannot drift; plus the two
  kinds in `isArcOwning`.
- `src/compiler/lowering/ops/lower_ops.cpp`: the three sites above.
- `languages/buchar/grammar/modules/buchar_types.bgsyn`,
  `buchar_expressions.bgsyn`: four `<type_expr>` alternatives, two size-opt rules,
  and the finalisation constructor.
- `languages/buchar/ast/buchar_ast.json`: `SparseArrayTypeASTNode`,
  `SparseMatrixTypeASTNode`, `SparseMatrixConstructorASTNode`, and `spelling` on
  `DynArrayTypeASTNode`.
- `languages/buchar/sem/buchar_sem.json`, `sem/src/json_hooks.cpp`,
  `sem/include/.../json_hooks.hpp`: three resolvers, the member surface
  (`.add` / `.nnz` / `.rank` / `.dimensions` / `.clear` / `.update`), subscript,
  compatibility, the structural-assignment rejection, the numeric-element gate,
  and the `quantity[D, n]` retirement.
- `languages/buchar/sem/src/module_resolution_pass.cpp`: two
  `materialize_type_spec` arms and `is_global_storable`.
- `languages/buchar/lowering/src/buchar_runtime.cpp`: both payloads, ARC
  descriptors and destructors, allocation, `set_extent`, `nnz`, `extent`, `add`,
  `clear`, both clones, `finalize`, `find`, `get`, `update`, and three fault paths.
- `languages/buchar/lowering/src/lower_ops.cpp`, `lower_ops.hpp`,
  `dynamic_lowerer.cpp`, `lowering/buchar_lower.json`, `src/gen/emit_lower_package.cpp`:
  declaration lowering, the member and subscript arms, the deferred-global slot,
  and the Tier-C constructor op across all five LA5 sites.
- `docs/todo.md`, `docs/references/phases/buchar-5-24.md` (new).
- Tests: `t620`–`t629` (new); `t51` converted from compile-only to an
  expected-error case; `t195`, `t196`, `t214`, `t219`–`t221`, `t522`, `t592`
  goldens regenerated.

## Generated files regenerated

- `bucle gen --language buchar` + `bucle submit --language buchar` (66 indexed
  files) — parser rules, lexer spec and token ids, AST classes, sem passes,
  lowering engine/package/registry.
- `docs/references/development/phase_index.md`.

## Validated

- `cmake --build --preset "build-clang-cl-release-(buchar/dev)"`: clean.
- BUCHAR compile **parity** (dynamic == hardcoded): **607 passed, 0 failed**.
- BUCHAR frontend 2/2; PASCALLI compile 99/99, frontend 36/36; BUBAS compile
  15/15, frontend 15/15 — run because core `sem/helpers.cpp` and
  `lowering/ops/lower_ops.cpp` are shared.
- `check_regen_idempotence.py`: idempotent, and Dev/Stable equivalent across all
  66 indexed BUCHAR files.

## Remaining risk

- **Cross-module quantity elements are still rejected**, unchanged from before this
  phase: `dynarray[newton, 3]` cannot cross a module boundary because dimensions do
  not materialise in the importing context. In-file dimension work (5-8b) is
  unaffected, but a stdlib exposing dimensioned collections will hit it.
- **5-24 is open and is a segfault.** This phase routed around it; `list`, `set`
  and `dynarray` module globals declared without an initializer still crash on
  first use.
- **Storage is `csr` only.** `csc`/`bsr`/`dia` parse and are declined. Transpose is
  therefore not yet the zero-work relabel that motivated putting storage in the
  type.
- **Per-row insertion sort is O(nnz_r²).** Right for FEM-shaped rows of tens of
  entries; a pathological row (thousands of entries in one row) will be slow. No
  guard, by choice — a guard would need a second sort path this phase does not have.
- **Indices are i64 throughout**, at the memory cost §8 of the sparse survey
  describes. Not measured against a 32-bit index build.
- **The `.add` value argument rejects a bare literal for a quantity element**, the
  general missing expected-type channel — `k.add(i, j, 2.5)` on a dimensioned
  sparse array needs a typed value. Not sparse-specific and not fixed here.
  
