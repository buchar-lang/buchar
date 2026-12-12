<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-8 - the sparse and linear-algebra type model, resolved; split into 5-8a and 5-8b

**Commit:** `050c203c` (2026-08-11)

A design phase. No compiler change: the deliverable is eight resolved decision
gates and two successor specifications, because the phase as specified could not
have been implemented as written.

**`Matrix[T, storage=S]` was unspellable, and reading the grammar is what showed
it.** Every type constructor in `buchar_types.bgsyn` is lowercase and positional
— `array`, `dynarray`, `view`, `list`, `set`, `tuple`, `ref`, `quantity`. The
specified type would have been the language's only capitalised type *and* its
only named type parameter, and named type parameters are a grammar concept
BUCHAR does not have. Keyword arguments are unimplemented besides (DG-5-D open),
so the concept document's `finalize(format=csr, merge=sum)` and
`solve(A, b, method="cg")` were not writable either.

**The deeper correction is that the 2026-06 analysis predates `dynarray`.** Its
argument — a dense array and a CSR matrix do not support the same efficient
operations — is right, and is why sparse storage earns its own types. But BUCHAR
now *has* the dense one: `dynarray[float, n, m]` is heap, row-major, contiguous,
ARC-managed and resizable, with `.rank`, `.dimensions(i)`, subscripting,
literals, `for`, `view` and `ref` already working and tested. A `storage=dense`
arm would have duplicated the ARC witness (DG-5-L/M), the value-copy path
(DG-5-K), the view-source rules (DG-5-U) and the resize migration (DG-5-P) for
no representational gain.

So the split is by **role and lifecycle**, not by a storage parameter. What is
genuinely new is sparse storage, and it is new twice, because assembly and
computation want opposite things:

```text
sparsearray[T, n1…nN]        COO,  rank-N, append-only, duplicates welcome
sparsematrix[T, n, m, csr]   CSR,  rank-2, sorted, merged, immutable structure
matrix[T, n, m]              -> rank-2 dynarray   (grammar spelling)
vector[T, n]                 -> rank-1 dynarray   (grammar spelling)
```

Two new `TypeKind`s rather than the specified two — but the two that carry new
representation. `vector` and `matrix` desugar in `<type_expr>` to a
`DynArrayTypeASTNode` and add no sem, lowering or ARC code at all.

**Finalisation needed no new mechanism.** BUCHAR already has exactly one spelling
for turning one collection into another — the explicit constructor call, as in
`list[int](tab)` — so `sparsematrix[T,n,m](K)` is the finalisation, and sorting,
merging duplicates by summation, dropping explicit zeros and validating
coordinates become that conversion's *defined semantics* rather than options a
caller can get wrong. This is a better outcome than the keyword-argument form
would have given even if keyword arguments existed.

**The dimensional half was absent from the specification and is the reason the
phase is worth doing at all.** A scalar `PhysicalQuantity` lowers to plain `f64`
(`sem_to_bir`, `lower_ops.cpp`), so `matrix[newton/meter, n, n]` is
representationally identical to `matrix[float, n, n]` and the whole cost is in
sem. `dim(A * x) = dim(A) · dim(x)` and `dim(linsolve(A, b)) = dim(b) / dim(A)`
are the scalar quantity algebra the binary-op hook already computes, so a
dimensionally inconsistent linear system becomes a positioned diagnostic. No
mainstream numerical language checks this.

**Two constraints were found by measurement rather than assumed.** There is no
function overloading anywhere in BUCHAR sem (contract §13 defers it to milestone
2), which means a BUCHAR-written `def dot` is monomorphic in `T` and one serving
both `float` and `quantity` elements does not *exist* — that, not speed, is why
the kernels are builtins, and the builtin table already carries type-directed
returns (`"Abs": "arg0"`). And no test anywhere exercises a `PhysicalQuantity`
element inside any collection, so the dimensional half rests on an unproven
prerequisite; it is Step 0 of 5-8a rather than an assumption buried in 5-8b.

`A[i,j] = v` on a finalised matrix is rejected unconditionally. The visions text
wanted a compile-time rejection of structural insertion, but whether `(i,j)` is
present is data-dependent and can never be decided statically; rejecting the
whole form delivers the intent honestly, with `.update(i,j,v)` for an existing
slot and `sparsearray` for assembly.

## Files changed

- `docs/languages/buchar/design_visions_and_plans.md`: DG-5-C rewritten as
  resolved; DG-5-X, DG-5-Y, DG-5-Z, DG-5-AA, DG-5-AB added; a long-form
  `### DG-5-C (RESOLVED 2026-08-11…)` section carrying the option analysis, the
  storage-tag sub-decision, the deferred set and the budgeted costs. Section 3's
  narrative is kept and marked superseded, following the DG-3-F convention.
- `docs/languages/buchar/language_contract.md`: §11 rewritten to the resolved
  surface; the §13 open item updated.
- `docs/languages/buchar/sparse_arrays_concept.md`: a status header sorting the
  survey into adopted / adopted-with-a-different-spelling / deferred /
  not-adopted, so CSC, BSR and LIL read as future scope rather than as plan.
- `docs/references/phases/buchar-5-8a.md`, `buchar-5-8b.md` (new).
- `docs/references/phases/buchar-5-8.md` (removed — superseded by both).
- `docs/references/phases/buchar-7-1.md`, `buchar-7-2.md`: scope narrowed by
  DG-5-Z, signatures re-spelled, keyword-argument forms marked blocked on DG-5-D
  rather than written as signatures.
- `docs/todo.md`: the 5-8 entry replaced by capped 5-8a and 5-8b entries; work
  order and the BUCHAR-7 blocking updated.

## Generated files regenerated

- `docs/references/development/phase_index.md`. Its diff also carries one line
  that predates this work: commit `e832a97b` regenerated the index before itself
  existed, so the newest DOCS row pointed at `54ffd308`.

## Validated

- `python tests/docs/validate_agent_docs.py`: OK.
- `git diff --check`: clean.
- No build and no harness run. The change is documentation only, which
  `docs/todo.md` exempts from a compiler rebuild.

## Remaining risk

- **DG-5-D (keyword arguments) is on the critical path for 7-2's real
  interface.** Until it lands, solver selection is by distinct function names and
  the `SolverOptions` record stays unwritable. If keyword arguments prove cheap,
  taking them before 5-8b would yield a better `linsolve` surface than the one
  now specified.
- **5-8a Step 0 is a measured unknown, not a verified fact.** No collection has
  ever held a `PhysicalQuantity` element. A scalar quantity lowering to `f64`
  makes a sem-only gap the expected finding, but if collections reject quantity
  elements structurally, DG-5-X's cost estimate is wrong and 5-8b grows.
- **Token-table renumbering is budgeted but not done.** Adding `sparsearray`,
  `sparsematrix`, `matrix`, `vector` and the `csr` tag as terminals will break
  the six `expected.error.txt` goldens carrying `id=NNNN` (t195, t196, t214,
  t219, t220, t221).
- **The phase branch is `claude/BUCHAR/5-8` while the successor codes are `5-8a`
  and `5-8b`**, so the next branch does not inherit this name.
