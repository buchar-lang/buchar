<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Solver status

The standard library's iterative solvers report through a returned
`numerical_status`: the solution goes into a vector the caller owns, and the
status says whether it can be used.

## The program

```buchar
import math.sparse;
import io.text.format;

# A small symmetric positive-definite system: the second-difference matrix.
let n: int = 5;
var build: sparsearray[float, n, n];
for i in range(n):
    build.add(i, i, 2.);
    if i > 0:
        build.add(i, i - 1, -1.);
        build.add(i - 1, i, -1.);
    ::
::
let a: sparsematrix[float, n, n] = sparsematrix[float, n, n](build);
var b: vector[float, n] = [1., 1., 1., 1., 1.];
var solution: vector[float, n];

def describe(status: numerical_status) -> string:
    match status:
        case ns_success:
            return "converged";
        case ns_iteration_limit:
            return "ran out of iterations";
        case ns_invalid_input:
            return "invalid input";
        else:
            return "failed, status " + str(ord(status));
    ::
::

# Two iterations are not enough for five unknowns.
let short_run: numerical_status =
    linsolve_cg(a, b, ref solution, solver_options(max_iterations=2));
print("2 iterations  :", describe(short_run));

# The defaults allow 100, and the answer is used only on success.
let full_run: numerical_status =
    linsolve_cg(a, b, ref solution, solver_options());
print("100 iterations:", describe(full_run));
if full_run == ns_success:
    for i in range(n):
        print("  x[" + str(i) + "] =", fmt_fixed(solution[i], 6));
    ::
::

# A tolerance must be positive; the solver says so instead of guessing.
let bad_run: numerical_status =
    linsolve_cg(a, b, ref solution, solver_options(tolerance=0.));
print("tolerance 0   :", describe(bad_run));
```

It prints:

```text
2 iterations  : ran out of iterations
100 iterations: converged
  x[0] = 2.500000
  x[1] = 4.000000
  x[2] = 4.500000
  x[3] = 4.000000
  x[4] = 2.500000
tolerance 0   : invalid input
```

## How it works

- `import math.sparse;` brings in the solvers, the enumeration
  `numerical_status` and the record `solver_options`.
- The matrix is assembled in a `sparsearray`, one `add` per entry, and
  converted to a `sparsematrix` for computing. It has 2 on the diagonal and
  -1 beside it.
- Every sparse iterative solver takes its arguments in one order: the matrix,
  the right-hand side, `ref solution`, and the options. It writes the solution
  into the caller's vector and returns the status.
- `solver_options(max_iterations=2)` names the one field it changes; the
  others keep their defaults. `solver_options()` changes none, and its default
  of 100 iterations is enough here.
- `ns_success`, `ns_iteration_limit` and `ns_invalid_input` are values of
  `numerical_status`; `ns_success` is the one whose ordinal is zero. A
  tolerance of `0.` is invalid input, and the solver says so.
- `describe` matches three values and sends the rest to `else`, where
  `ord(status)` gives the value's number. The program prints `solution` only
  after `full_run == ns_success`.

## Activity

Replace every `linsolve_cg` with `linsolve_jacobi`. The run with
`solver_options()` now ends with `ran out of iterations`. Give that run
`solver_options(max_iterations=1000)` and it converges to the same five values.

## See also

- [Returning a status](01_returning_a_status.md)
- [Linear algebra](../../reference/linear_algebra.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - the numerical
  solver interface.
- [Formatted output](../01_hello_world/02_formatted_output.md) - `fmt_fixed`.
