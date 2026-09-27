<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-41 - element-wise `+=` across the collection kinds

**Commit:** `f2c150da` (2026-09-27)

DG-1-41-A is resolved as option (B): `+`, `-` and scaling by a scalar apply at
any rank; `*` and `/` between two collections stay at rank 1 and rank 2. The
reasoning is in `docs/languages/buchar/design_visions_and_plans.md` under
DG-1-41-A; this log records what the survey measured and what was built.

## What the survey found

The phase was scheduled to find out where the augmented spelling and the binary
spelling disagree across the collection kinds. **They do not disagree anywhere.**
Every row below was measured on the Dev tree, regenerated and rebuilt first, in
both spellings; acceptance, result and diagnostic text were identical in every
one.

| kind | `coll op coll` | `coll op scalar` |
| --- | --- | --- |
| `dynarray`/`vector` rank 1 | `+ - *` (inner product); `/` refused | `* /` scale; `+ -` refused |
| `dynarray`/`matrix` rank 2 | `+ - *` (matmul) | `* /` scale; `+ -` refused |
| `sparsematrix` | `+ -` merge; `*` SpMV and spmm | `* /` scale |
| `dynarray` rank >= 3 | all refused | all refused |
| `array[T, n]` | all refused | all refused |
| `list`, `set`, `assoc` | all refused | all refused |
| `sparsearray` | all refused | all refused |

Mixed rank, extent mismatch, mixed storage, `%` and `^` refuse identically from
both spellings too. BUCHAR/1-40's rule holds without exception, which is the
result the phase existed to establish and is the reason it became a coverage and
diagnostics phase rather than a repair.

The queue entry's own prediction was right on both counts: the scalar-on-the-right
refusals are DG-5-Y's decision rather than gaps, and the one surviving defect was
the diagnostic naming.

## The rank bound nobody decided

`buchar_is_linalg_collection` admitted DynArray rank 1 and rank 2 only, so
`dynarray[int, 2, 2, 2] + dynarray[int, 2, 2, 2]` reported *no operator '+'*, and
scaling one by an `int` reported the same. Three measurements made that a defect
rather than a decision:

* Section 6 of the language contract promises `dynarray[T, ...]` at any rank and
  lists elementwise arithmetic among the dense numerical operations with no rank
  qualifier.
* The lowering had no bound. `buchar_linalg_alloc_result` takes extents of any
  length, the elementwise arm folds every axis into one flat element count, and
  the kernels take a base pointer, a stride and a length whatever shape produced
  them.
* The bound appeared in exactly two predicates - the semantic one and its
  lowering twin - and in nothing underneath either.

Lifting it cost two predicates and no kernel work. Rank 3 and rank 4 now add,
subtract and scale, carry a dimension, and honour the runtime conformance trap,
in both spellings.

`*` does not follow, and the refusal says so by name. DG-5-Y chose "the left
operand's last axis against the right operand's first" against rank 1 and rank 2,
where that one rule reproduces the inner product, both matrix-vector products and
the matrix product. Above rank 2 it is one convention among several, so letting
the rank-2 arm run there would have adopted one by accident.

**The rank arm names its operators rather than excluding the rank-free ones.**
The first draft was written the other way - refuse everything that is not `+`,
`-` or scaling - on the reasoning that an operator added later should then be
refused above rank 2 until its author states what it means there. That default is
attractive and it over-claims: `%` has no collection arm at ANY rank, so the
message told a reader `%` "is defined over rank 1 and rank 2" and sent them to a
spelling refused there too. `%` now falls through to the same *no operator* it
gets at rank 1, which is the true answer.

Two neighbouring messages needed the same correction, and both are the phase's
own subject rather than scope creep - a diagnostic that offers a fix must offer
one that can be taken. `^` is deferred at every rank, but its advice is *write the
repeated product*, and above rank 2 that product is refused; it now names the rank
instead. And `cannot divide a scalar by ...` offered `linsolve(A, b)`, a rank-1/2
operation, at every rank; the advice is now attached only where it can be taken.

## The naming defect

`buchar_linalg_what` answered "vector" for a rank-1 DynArray and "matrix" for a
rank-2 one, so `var v: dynarray[int, 3]; v += 1;` reported *no operator '+'
between vector and int* - naming a type the program never wrote. `vector[T, n]`
and `dynarray[T, n]` intern to one type (DG-5-C), so the spelling is gone by the
time a diagnostic is written and no amount of care in this function could recover
it.

It was never uniform even here: a View operand already fell through to `t->name`,
so `col >< row` reported *view<float>[3] and view<float>[4] are not vectors*
while a `dynarray` in the same sentence reported "vector".

It now answers the quoted interned name, which is what
`hook_buchar_operand_type_error` prints for the same question, and which carries
rank and sparsity anyway - `dynarray<int>[3]` against `dynarray<int>[2,2]`
against `sparsematrix<float>[3,3,csr]`. Six call sites lost the articles an
interned name does not take.

## The refused kinds now say what to write instead

`array[T, n]`, `sparsearray` and `list[T]` are outside the algebra for reasons
that are right but invisible from a refusal, and each has a real operation to
name: `dynarray[T, n](a)`, `sparsematrix[T, r, c](k)`, and `a.extend(b)`. Each
now carries that in its diagnostic.

`set` and `assoc` deliberately do not. Neither has a bulk operation to point at,
so they keep the generic message - advice with nowhere to send the reader is
worse than the message it replaces. The new arm is guarded on an Error result, so
it can only ever replace a refusal that was going to happen anyway.

## Files changed

* `languages/buchar/sem/src/json_hooks.cpp` - `buchar_is_linalg_collection` rank
  bound lifted; contraction rank gate added; `buchar_linalg_what` rewritten and
  its six call sites reworded; near-miss refusal arm added.
* `languages/buchar/lowering/src/lower_ops.cpp` - `buchar_linalg_is_collection`
  rank bound lifted.
* `tests/buchar/cases/compile/t1145_aug_assign_higher_rank/` (new) - rank 3 and
  rank 4 elementwise and scaling, each augmented spelling beside its binary one,
  integer, real and dimensioned; carries the guide's `rank_any` snippet region.
* `tests/buchar/cases/compile/t1146_linalg_rank_bound/` (new) - `*`, `/` and `><`
  above rank 2 in both spellings; `%`, `^` and scalar-over-collection, each of
  which is refused for a reason that is not the bound; and the three operators
  that do carry over. Carries the guide's `rank_bound` snippet region.
* `tests/buchar/cases/compile/t1147_aug_assign_collection_kind_refusals/` (new) -
  `array`, `sparsearray`, `list`, `set`, `assoc` and `view` refusals.
* Goldens reworded by the naming change: `t1137`, `t645`, `t646`, `t650`, `t668`,
  `t824`, `ai091`, `ai094`.
* `ai091_linear_algebra/main.bu`, `ai094_linear_algebra/main.bu` - trailing
  comments brought back into agreement with the messages they quote.
* `docs/languages/buchar/authoring/buchar_ai_guide_master.md` - the "one rule
  covers every rank" claim for `*` corrected, and the two new snippet regions
  referenced.
* `docs/languages/buchar/design_visions_and_plans.md` - DG-1-41-A recorded;
  the DG-5-X..AB rank claim qualified.
* `docs/todo.md`, this log.

## Generated files regenerated

* `bucle gen --language buchar` and `bucle submit --language buchar --what all`
  (66 records promoted, byte-identical - both edited files are handwritten, so
  the generated products did not move).
* `python tests/docs/render_snippet_docs.py` - `buchar_ai_guide.md` and the three
  BUCHAR user guides; PASCALLI and BUBAS guides unchanged.

## Validated

* BUCHAR compile, `--strategy parity`, Dev: **1221 passed, 0 failed**.
* BUCHAR compile, `--strategy parity`, Stable: **1221 passed, 0 failed**.
* BUCHAR frontend, `--strategy parity`, Dev: **198 passed, 0 failed**.
* PASCALLI compile parity: **259 passed**. BUBAS frontend parity: **30 passed**.
  BUBAS compile parity: **142 passed**.
* `tests/examples/check_examples.py`: **55 examples passed**.
* `tests/harness/test.py idempotence --language buchar`: idempotent over two
  cycles, and 66 indexed files match the stable tree.
* `python tests/docs/validate_agent_docs.py`: OK.
* Both release presets build clean, with no warnings.

No failures at any point after the change was complete.

## Remaining risk

* **`*` above rank 2 is refused, not decided.** The phase deliberately left the
  contraction convention open. A program that wants a tensor product must wait
  for a gate that chooses one, and the refusal is what holds the place.
* **`array[T, n]` stays outside the algebra** (DG-1-41-A option C, rejected). It
  is the most convincing of the refused kinds and now has a diagnostic naming the
  conversion, but a reader who expects `array` to add is still refused.
* **The naming change is a diagnostic-text break.** Eight goldens moved. Anything
  outside this repository matching on *vector* or *matrix* in a linear-algebra
  diagnostic will not match now.
* **`2 / a` above rank 2 now refuses without advice**, because the advice it had
  was rank-bounded. A reader at rank 3 is told the operation is wrong but not what
  to write; there may be nothing to write, which is why the message says less
  rather than something untrue.
* **Rank above 4 is untested.** Nothing in the implementation distinguishes ranks
  and the runtime carries the rank as data, but the goldens stop at 4.
* **The `assoc` and `dynarray` member-expression pair that class L carries was
  not taken on**, following the precedent of `1-39`, `5-32`, `5-33` and `5-34`:
  its subject is member expressions and this phase's was operator coverage. It
  still needs re-homing deliberately.
