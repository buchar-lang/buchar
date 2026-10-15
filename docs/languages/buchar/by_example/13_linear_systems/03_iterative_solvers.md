<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Iterative solvers

The standard module `math.sparse` solves a sparse system with an iterative
method such as conjugate gradients, and reports how it went as a
`numerical_status` rather than as a special number in the answer.

## The program

```buchar
import math.sparse;

# The second-difference matrix: 2 on the diagonal, -1 beside it.
let n: int = 9;
var build: sparsearray[float, n, n];
for i in range(n):
    build.add(i, i, 2.);
    if i > 0:
        build.add(i, i - 1, -1.);
        build.add(i - 1, i, -1.);
    ::
::
let a: sparsematrix[float, n, n] = sparsematrix[float, n, n](build);

var b: vector[float, n];
fill_into(1., ref b);

# The caller owns the solution; the solver overwrites it.
var x: vector[float, n];
let options: solver_options = solver_options(max_iterations=50,
    tolerance=1.e-12);
let status: numerical_status = linsolve_cg(a, b, ref x, options);
print(status == ns_success, ord(status));

# For this matrix the exact answer is x[i] = (i + 1) (n - i) / 2.
var worst: float = 0.;
for i in range(n):
    let exact: float = float((i + 1) * (n - i)) / 2.;
    worst = max(worst, abs(x[i] - exact));
::
print(x[0], x[4], x[8]);
print(worst < 1.e-10);

# A budget too small to converge is reported, not hidden.
let short: solver_options = solver_options(max_iterations=2);
print(linsolve_cg(a, b, ref x, short) == ns_iteration_limit);
```

It prints:

```text
true 0
4.5 12.5 4.5
true
true
```

## How it works

- `import math.sparse;` brings in the solvers and the two types they use,
  `solver_options` and `numerical_status`.
- The matrix is the second-difference matrix, 2 on the diagonal and -1 on
  each side of it. It is symmetric and positive definite, which is what
  `linsolve_cg` requires.
- `fill_into(1., ref b)` sets every element of the right-hand side to 1.
- `solver_options(max_iterations=50, tolerance=1.e-12)` names the arguments
  it sets; `restart`, which conjugate gradients does not use, keeps its
  default.
- `linsolve_cg(a, b, ref x, options)` overwrites `x`, which the caller owns,
  and returns a `numerical_status`. `ns_success` is its first value, so
  `ord(status)` is 0.
- The loop compares `x` with the exact solution of this system and prints
  whether the largest difference is below `1.e-10`.
- Two iterations are not enough for this system, and the second call says so:
  it returns `ns_iteration_limit`.

## Activity

Replace the first `linsolve_cg` with `linsolve_gmres`, then with
`linsolve_bicgstab`. Both solve general systems; check whether the output
changes.

## See also

- [Sparse matrices](02_sparse_matrices.md)
- [Linear algebra](../../reference/linear_algebra.md) - every solver, what it
  requires of the matrix, and every status value.
- [A boundary-value problem](../14_finite_differences/01_boundary_value_problem.md) -
  where a system like this one comes from.
