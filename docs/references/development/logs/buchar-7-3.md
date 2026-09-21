<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-3 - advanced iterative Krylov solvers

**Commit:** `3bb18270` (2026-09-03)

Seven Krylov methods added to `languages/buchar/stdlib/sparse.bu` over the
kernels 7-2B already ships: IC(0)-preconditioned CG and MINRES,
ILU(0)-preconditioned BiCGSTAB, right-preconditioned GMRES, flexible GMRES over
an inner Krylov apply, and LSQR/LSMR over the allocation-free transpose product.
No C, no fragment, no ABI symbol, no compiler change, and no regenerated
language product: the phase is BUCHAR source and its tests.

**Decision gate - how a preconditioner reaches a solver.** The phase
specification left the apply surface open ("fixed or variable preconditioner
apply surface"), and the language settled one of the three candidate shapes
before the choice was made: BUCHAR function types exist, but a function type's
parameter list is a bare `<type_expr>` list with no `ref`, so no function value
can write into a caller's vector, and a callback preconditioner would need a
grammar change this phase forbids. Of the two remaining shapes - a
preconditioner-kind enum beside a factor argument, mirroring
`direct_analyze_into(a, dfc_lu, dfp_native, ...)`, or a factor argument with one
checked function name per (method, preconditioner) pair - the maintainer
selected the second: the caller factors once with `ilu0_into`/`ic0_into` and
reuses the factor across right-hand sides, no method is handed a preconditioner
it ignores, and no apply becomes a branch in the inner loop. The cost is that a
preconditioned solver takes five arguments rather than the four of the 7-2A
contract. The maintainer also selected the stronger of the two FGMRES readings:
its apply is a short ILU(0)-preconditioned BiCGSTAB solve, so the preconditioner
genuinely differs from step to step rather than differing from PGMRES only in
storage.

**What each method is, and why it is separate from its neighbour**

* `linsolve_iccg` is `linsolve_pcg` with the IC(0) apply in place of the
  reciprocal diagonal. `<r, M^-1 r> <= 0` is the one place a solver can observe
  a factor that is not positive definite, and it reports
  `ns_not_positive_definite` there.
* `linsolve_icminres` moves the same Lanczos recurrence `linsolve_minres` runs
  into the `M^-1` inner product. Its convergence estimate is consequently the
  residual in the `M^-1` norm; `linalg.relresidual` remains the measurement no
  preconditioner scales.
* `linsolve_ilubicgstab` and `linsolve_pgmres` are right-preconditioned, so the
  recurrence's residual stays the true residual of the original system. Left
  preconditioning would drive `||M^-1 r||` and report a tolerance the caller
  never asked about. Because `M` is fixed, PGMRES pushes the whole correction
  through one apply per restart cycle rather than one per basis vector.
* `linsolve_fgmres` stores the preconditioned basis `Z` and forms the correction
  as `Z*y`, which is what a varying preconditioner requires. Its inner budget
  and tolerance are module constants named in the source, not options fields:
  under the phase rule a different tolerance policy is a different checked
  name, not a knob. An inner outcome of `ns_iteration_limit` is the ordinary
  case; only an inner breakdown falls back to a single fixed apply.
* `linsolve_lsqr` and `linsolve_lsmr` are the first methods here that accept a
  rectangular operator. `_valid_least_squares_input` drops squareness and keeps
  the option checks, so one options record keeps one meaning. Neither forms the
  normal equations: `spmv_transpose_into` supplies `A^T*u` without materialising
  a transpose per iteration, which is what that 7-2B kernel was built for.

**Files changed**

* `languages/buchar/stdlib/sparse.bu` - `_valid_factor`,
  `_valid_least_squares_input`, `linsolve_iccg`, `linsolve_icminres`,
  `linsolve_ilubicgstab`, `linsolve_pgmres`, `linsolve_fgmres`,
  `linsolve_lsqr`, `linsolve_lsmr`, and the two FGMRES inner-solve constants.
* `tests/buchar/cases/compile/t987_solve_iccg/`,
  `t988_solve_icminres/`, `t989_solve_ilubicgstab/`, `t990_solve_pgmres/`,
  `t991_solve_fgmres/`, `t992_solve_lsqr/`, `t993_solve_lsmr/`, and
  `t994_krylov_input_rules/` - eight new cases with native output goldens;
  t987 and t991 also carry `expect_heap_balance`.
* `docs/languages/buchar/overview/language_ai_guide.md` - the preconditioned
  and least-squares surface in the sparse solver section, snippet-first.
* `docs/references/phases/buchar-7-2.md` - 7-3 marked complete in the campaign
  objective list.
* `docs/todo.md`, `docs/done.md`, and
  `docs/references/development/phase_index.md` - closed the tracked phase and
  regenerated its index.

**Generated files regenerated**

None. The phase adds no compiler surface, so no BUCHAR product changed and
nothing was submitted.

**Validated**

* Reconfigured and rebuilt `llvm-mingw-release-stable` before any test ran. The
  binary present in the worktree predated the current `languages/` tree, and
  every 7-2B and 7-2C case failed against it with `'ic0_into' is not callable`
  at baseline; after the rebuild those cases pass unchanged. No test result
  below was measured against the stale binary.
* `python tests/harness/test.py run buchar compile --strategy parity
  --jobs auto` - 973 passed, 0 failed, including the eight new cases in both
  modes and heap balance on t987 and t991.
* Each new golden was produced through `test.py update ... --write-missing`,
  which gates on dynamic/hardcoded parity, and then read line by line against
  the intended meaning rather than accepted because it was written.
* Numerical checks beyond status codes: every method recovers the exact solution
  of a system built as `A*x_exact`; the preconditioned method beats its
  unpreconditioned counterpart from an identical budget; LSQR and LSMR agree on
  the minimiser of an inconsistent overdetermined system and drive `||A^T*r||`
  to zero while `||r||` stays above 0.1; FGMRES reaches a residual over an order
  of magnitude below PGMRES's from three single-vector cycles, which is the
  inner apply doing work rather than a storage difference.
* `python tests/docs/validate_agent_docs.py` and
  `python tests/docs/generate_phase_index.py`.

**Remaining risk**

* The FGMRES fallback path - an inner solve that breaks down rather than merely
  running out of iterations - is argued from the code and never executed by a
  test. No input was found that breaks down the inner method without also
  failing the outer one, and the phase declined to synthesise one.
* The inner budget (4 iterations) and inner tolerance (0.1) are chosen, not
  measured. They are visible constants with a stated rationale - a unit-norm
  Arnoldi vector makes an absolute 0.1 a relative 0.1 - but no workload study
  supports those particular numbers.
* `linsolve_icminres` reports convergence in the `M^-1` norm. On a strong
  preconditioner it can return `ns_success` while the Euclidean residual is
  larger than `tolerance`; the goldens check `relresidual` independently, and
  the guide and the source both say so, but a caller reading only the status
  can be surprised.
* BiCG and QMR were not implemented. The phase specification makes them
  conditional on testing exposing a workload the shipped methods do not serve,
  and none did.
* `bucle run` (the JIT path) fails in this worktree with
  `Symbols not found: [ __main ]` for every program, including a bare
  `print(1);`. It is unrelated to this phase - the harness compiles to an
  executable and passes - but it made JIT unusable for exploration and is worth
  a look.
  
