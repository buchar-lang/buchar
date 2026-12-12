<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-9 - the finite-difference module and its first two examples

**Commit:** `f2e90482` (2026-09-15)

A port of the Wolfram packages `FDM/LinearParametric.wl` and
`FDM/NonlinearParametric.wl` to `languages/buchar/stdlib/pde/fdm.bu`, with the
first two examples of a new `examples/buchar/pde/` bundle. The originals compile
a boundary problem into sparse-array generator functions when the notebook is
evaluated; BUCHAR does that compilation while the program is compiled, so the
executable holds straight-line arithmetic and no symbolic machinery at all.

Two mechanisms carry the whole module, and neither is the original's.

**A stencil weight is a derivative of the Lagrange basis.** For a window of
offsets `o`, the weight on `u_j` in the k-th derivative is the k-th derivative
at the point of that window's j-th basis polynomial - `@product` builds it, `@d`
differentiates it, `@init` evaluates it. This replaced the original's
Taylor-expand-and-solve, which BUCHAR cannot run: `@solve` declines a 4x4
although it declares a limit of 6. The replacement is better than a workaround.
It needs no solver, is exact on integer offsets, handles one-sided boundary
windows by the same expression, and produced the textbook fourth-order weights
in 0.2 s.

**A matrix row is a derivative.** Write the equation as a residual R in u, u'
and u''; the entry coupling a point to a neighbour is dR/du_neighbour, which the
chain rule splits into three window-independent partials and the stencil
weights. For a linear equation that is the row; for a nonlinear one it is the
Newton Jacobian. One assembler serves both, and a caller writes no derivative -
the `3 b u^2` a textbook derivation produces by hand comes out of `@d`.

The chain-rule factorisation, rather than substituting stencils into the
operator, is the one design change from the specification. Substituting produces
a residual per window, so a problem needs one instantiation for the centred
window and one for each one-sided window; differentiating with respect to u, u'
and u'' gives three window-independent partials instead, and one model serves
every window. It is also what makes the module's symbolic cost scale with the
number of derivative slots in the equation rather than with the grid.

**No row is special.** A first draft hard-coded Dirichlet ends and the
specification said so. That silently forecloses Neumann, which needs an accurate
derivative AT an endpoint where no centred window fits. Removing the special
case made the module shorter and strictly more capable: derivatives are computed
at every point from that point's own slid window, the stencil table became the
full family of W window positions for a width-W scheme, and a boundary condition
became a row of the same table - Dirichlet falling out of the chain rule as the
identity row it always was, Neumann as the one-sided derivative stencil, Robin
as their combination. This restores what the original had and the port had lost:
its boundary problem is a list of `{predicate, equations}` rules, one of which
happens to match the interior.

**Five limits in the language were found and worked around**, two of them filed
as phases:

- `@solve` declines a 4x4 linear system whose declared limit is 6 - **BUCHAR/3-13**.
- An `expr` formal leaks into the file's value namespace, so `ref` to a `var` of
  the same name is refused with a diagnostic naming a `let` the source never
  wrote - **BUCHAR/3-14**. It cost the examples the names `du` and `d2u`.
- `@select` under a still-free symbol matches nothing and silently takes its
  default, so every structural argument must be a literal at a `derive` replay
  site. This is why a compile-time configuration is a module of `expr`
  constants rather than `let` globals.
- `@d[s:k]` needs a literal derivative order and `@table` a literal window size,
  so each (order, width) pair is its own recipe. Orders 2 and 4 are supported
  and any other is refused rather than reaching a table of the wrong width.
- A function type cannot cross a module boundary, though a record can, so the
  module cannot take the caller's equation and own the iteration. It owns what
  is the same for every problem and the caller fills a four-column table and
  drives the loop - which reads better, since the Newton iteration is then
  visible in the user's own file.

Configuration is split because the engine forces it: structure - the equation,
the scheme order - is compile-time in `config.bu`; numbers are run-time in
`fdm_run.txt`, which seeds itself when absent. Seeding is not a convenience: an
example runs from its output directory, so a file beside the source is
unreachable, and BUCHAR has no door from a string to a file with which to write
one.

Gates DG-FDM-A through DG-FDM-F are resolved; rationale in
`docs/languages/buchar/design_visions_and_plans.md`. DG-FDM-E landed against its
initial choice: no `.buex` weight cache, because a multi-dimensional stencil on
a tensor-product grid is the outer product of the one-dimensional ones and needs
no expensive derivation to cache.

**Files changed**

- `languages/buchar/stdlib/pde/fdm.bu` (new)
- `examples/buchar/pde/01_fdm_linear_static_solver/{main,config}.bu` (new)
- `examples/buchar/pde/02_fdm_nonlinear_static_solver/{main,config}.bu` (new)
- `tests/buchar/cases/compile/t1075..t1082` (new, eight cases)
- `docs/languages/buchar/reference/finite_differences.md` (new)
- `docs/languages/buchar/stdlib_module_tree.md` (new)
- `docs/languages/buchar/readme.md`, `design_visions_and_plans.md`,
  `examples/README.md`, `docs/todo.md`

**Generated files regenerated**

- `docs/references/development/phase_index.md`. No canonical language input
  changed, so no language product was regenerated.

**Validated**

- `python tests/harness/test.py run buchar compile --strategy parity --build dev`:
  **1063 passed, 0 failed** (1055 before, plus the eight new cases).
- `python tests/examples/check_examples.py --build dev`: all 45 examples
  compile and run to a zero exit status.
- Both new executables run to exit 0 **from a shell**, not only under the
  harness, which is blind to a teardown crash.
- Example 01, order 4, Dirichlet left and Neumann right: largest error
  4.86e-15; order 2: 3.64e-15.
- Example 02, order 2, 41 points, b = 2.1: converged in 4 Newton iterations,
  step norms 0.95, 2.5e-3, 6.5e-8, 3.8e-17 - quadratic, which is the observable
  signature of an exact Jacobian. Largest error 1.39e-16.
- Convergence orders on `sin(3x)`, where neither scheme is exact: order 2 falls
  by 4.00, 4.00, 4.00 per doubling of the point count; order 4 by 29, 32, 15.
  The fourth-order rate surviving is the check that the one-sided boundary
  windows carry the right weights - wrong ones there still converge, at second
  order, and only a refinement study shows it.
- The settings file was verified seeding on a clean directory and honouring an
  edited one, header comment included.

**Remaining risk**

- One space dimension, one unknown field, uniform grid, steady problems only.
  Multi-field is BUCHAR/7-10.
- A two-sided interface matching condition cannot be expressed: the module
  offers one derivative per point, from that point's own window, so a flux match
  `k_L u'(x-) = k_R u'(x+)` needs both one-sided derivatives at one node.
  Different bulk equations in different subdomains do work today.
- The spacing is read as `grid[1] - grid[0]` and the derived stencils assume it
  is constant; a non-uniform grid needs weights computed from actual node
  positions, which cannot be a compile-time derivation.
