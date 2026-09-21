<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-7 - `math/`, five programs of real numerical work

**Commit:** `da580b42` (2026-09-12)

Five programs under `examples/buchar/math/`, each computing a number checkable
against a closed form and asserting nothing about its own output: Newton's
method driven by function values, three quadrature rules against two
integrands, a dense Cholesky solve measured with `relresidual`, the 5-point
Laplacian solved by conjugate gradients, and one structural analysis reused
across three factorisations and seventy solves. No compiler source changed, as
the phase contract said it would not.

The bundle answers *can it do real numerical work*, which means every example
has to reach for the standard library rather than stay inside the language:
`01` and `02` need function values, `03` and `04` need `math.linalg`, and `04`
and `05` need `math.sparse` and the direct-factor builtins.

**Three specification rows were written from expectation and are corrected in
the specification file**, each because the library does not offer what the row
assumed.

- **`linalg` has no dense solve.** Row 03 asked for "a small SPD system through
  `linalg`", and `linalg` ships `zeros`, `ones`, `zeros_matrix`, `to_dense`,
  `residual` and `relresidual` - materialisation and measurement, no
  factorisation. So the Cholesky and its two substitutions are written in the
  example, which is the better outcome for the row's other requirement: the
  rank-marker convention is carried by signatures the reader reads rather than
  by ones they are told about. `relresidual` takes a `sparsematrix`, which is
  why the tridiagonal operator is assembled sparse and densified through
  `to_dense` rather than written out dense - the representation a
  second-difference operator actually has, and the crossover `04` then takes
  the other way.
- **`linsolve_pcg` has nowhere to report an iteration count.** Row 04 asked for
  one, and every solver in `math.sparse` returns a `numerical_status` and
  nothing else, by the interface contract in the style document. The recurrence
  is therefore written out in the example over the same kernels - `spmv_into`,
  `dot`, `axpy`, `axpby_into`, `hadamard_into` - and `linsolve_pcg` runs once
  beside it on the same system, reaching the same relative residual.
- **A Jacobi preconditioner does nothing to the uniform 5-point Laplacian.**
  Row 04 specified CG "with a Jacobi preconditioner", and every row of that
  matrix has the same diagonal, 4, so `M` is `4I`, `M^-1 A` is `A/4`, and CG is
  invariant under the scaling: 31 steps with it and 31 without. Demonstrating a
  preconditioner by showing it change nothing teaches the opposite of the
  intended lesson, so the example adds a second operator on the same grid - a
  finite-volume assembly whose coefficient jumps from 1 to 1000 across the
  middle, giving diagonals from 4 to 4000 - where the same preconditioner takes
  365 steps down to 53. The pair is the actual lesson: a preconditioner is
  chosen for an operator, not for a method.

**One integrand hides the very order it was chosen to show.** Row 02's
`4/(1+x^2)` was picked because Simpson is fourth-order and the trapezoid rule
second-order, so halving `h` should divide their errors by 16 and 4. It divides
the trapezoid error by 4 and Simpson's by **64**, and composite Gauss-2 behaves
the same way. That is not a defect in either rule: both rules' fourth-order
term is proportional to the third derivative's boundary difference,
`f'''(1) - f'''(0)`, and for this integrand

    f'''(x) = 96x/(1+x^2)^3 - 192x^3/(1+x^2)^4

is zero at 0 and at 1 alike, since `96/8 - 192/16 = 12 - 12`. The leading term
is absent and the sixth-order term leads. The example prints the ratios rather
than asserting the orders, and tabulates `exp` beside the arctangent integrand,
where no such cancellation occurs and the textbook 4 and 16 appear to four
figures. An example whose header contradicted its own output would have been
worse than no example.

**Two authoring constraints `7-8` inherits.**

- **An extent is a rank marker only in a signature.** `vector[float, 1]` in a
  parameter means "some rank-1 vector", but a `let`/`var` declaration is
  checked at the extents it literally writes. So
  `let a: sparsematrix[float, 1, 1] = build(3); a * v;` is refused - *the
  contracted axis is 1 on the left but 9 on the right* - and the declaration
  has to name the real extents, which are ordinary integer expressions. The
  distinction is invisible until an operator is applied to the result.
- **`print` shows six significant figures.** A reference value carrying sixteen
  is printed as a string literal beside the computed one; printing the constant
  itself would render `2.09455` next to `2.09455` and assert nothing. `01`
  instead shows `f(root) = -8.88178e-16`, one unit in the last place, which is
  evidence the printed digits do not carry.

## Files changed

- `examples/buchar/math/` - five new example directories: `01_newton_raphson`,
  `02_quadrature_compare`, `03_dense_solve`, `04_sparse_laplacian_cg`, and
  `05_direct_factor_reuse`. Each is one `main.bu`; none needs a second file or
  a `stdin.txt`.
- `examples/README.md` - `math/` added to the tree and the bundle's question
  stated.
- `docs/references/phases/buchar-examples.md` - status; `7-7` marked landed
  with the two constraints `7-8` inherits; rows 02, 03, 04 and 05 corrected
  where the phase found the specification wrong or incomplete.
- `docs/todo.md` - the queue entry reduced to `7-8`; `7-7` removed from the
  release-path table, the wave table, the third-worktree note, and the
  collision paragraph; the rank-marker rule added as a carried-forward
  constraint on `7-8`.

## Generated files regenerated

None. The phase adds no C++, no canonical grammar or JSON, and nothing under
`out/generated/` is derived from an example, so no `bucle gen` and no
`bucle submit` is implicated. Both release trees were already built at this
branch's baseline and were used as they stood.

## Validated

- `python tests/examples/check_examples.py --build dev`: **31 of 31 passed**
  (21 BUCHAR, 5 PASCALLI, 5 BUBAS), up from 26 before the phase.
- `python tests/examples/check_examples.py --build stable --filter math`: 5 of
  5 passed, so the bundle is not Dev-only.
- **The checker was shown failing on this bundle, on both of its arms.**
  Compiling `cholesky_factor(a)` instead of `cholesky_factor(dense)` in `03`
  reported `FAILED (1 of 5)` and quoted the argument-type error; making `05`
  update an unstored coordinate reported the run-time arm, `exit status 1` with
  *no stored entry there*. Both files were restored and re-verified. A checker
  that has only ever passed has not been shown to gate anything.
- **Every example's printed output was compared line for line with the trailing
  comment it promises**, by running the native executable and matching each
  printed line against the `# Output:` block in order: 5 of 5 match, exit 0.
  The checker asserts nothing about output, so this is a separate check.
- All five executables were also run directly from a shell, each exiting 0.
  `bucle run` reports a teardown crash to a parent process as a clean exit, so
  a result collected only through `subprocess` would not have ruled one out.
- **All five run leak-free under `--heaptrc`**: 58/58, 140/140, 76/76, 351/351
  and 265/265 allocations freed, `live=0`. `05` factors three times into one
  live `direct_factor` without releasing first, which is where a leak would
  have been, and there is none.
- Every printed number checked against its reference: the cubic root
  2.0945514815423265 and the Dottie number 0.7390851332151607, each reached in
  five steps with the error squaring at every step; quadrature errors and their
  ratios reproduced independently in Python before the header was written;
  `x_i = i(n+1-i)/2` and column 3 of the inverse of the second-difference
  matrix, both printed exactly, with `det(A) = 6 = n + 1`; CG step counts 31,
  66, 132 doubling with the grid as the square root of the condition number
  requires; and backward Euler's amplitude at 0.393028, 0.384555 and 0.380190
  with the error halving as the step halves, against a discrete eigenvalue of
  9.7887 for `pi^2`.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`.
- No compiler build and no language harness run: the phase adds no C++ and
  touches no language tree, which is what the specification says these phases
  cost.

## Remaining risk

None to the compiler, which is unchanged. Two notes for a reader of the corpus.

The `04` step counts and the `02` error tables are floating-point measurements
printed to six figures, so a future change to the reduction order in a kernel
could move a last digit and make a trailing comment stale without making any
example wrong. The checker will not catch that, by design; the comparison above
is how it is caught, and it has to be re-run rather than assumed.

`03` and `04` assemble an operator whose dense form they never need at the
sizes used, so both would be worth revisiting if `to_dense` ever grows a banded
or blocked alternative - not a defect, just the one place in the bundle where
the representation is chosen for the reader rather than for the machine.
