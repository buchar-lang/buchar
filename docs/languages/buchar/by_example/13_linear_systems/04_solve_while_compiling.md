<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A linear system solved while compiling

When the coefficients of a linear system are known while the program compiles,
`@solve` can solve it there. The program then holds the answer, or a formula
for it, and no solver runs.

## The program

```buchar
# The system from the dense-solve page, written as three equations and
# solved by the compiler. The answer is three constants.
var x: array[float, 3] = @solve[x0, x1, x2](
    4.*x0 - x1 == 2.,
    -x0 + 4.*x1 - x2 == 4.,
    -x1 + 4.*x2 == 10.);
print(x[0], x[1], x[2]);

# Leave one right-hand side as a symbol, and the answer is a formula in it.
expr solution(c) = @solve[x0, x1, x2](
    4.*x0 - x1 == c,
    -x0 + 4.*x1 - x2 == 4.,
    -x1 + 4.*x2 == 10.);
print(@text(solution(c)));

# At run time the formula is ordinary arithmetic; nothing is solved.
for c in [2., 9.]:
    let y: array[float, 3] = solution(c);
    print(c, y[0], y[1], y[2]);
::
```

It prints:

```text
1 2 3
{(15 * c + 26) / 56, (4 * c + 104) / 56, (c + 166) / 56}
2 1 2 3
9 2.875 2.5 3.125
```

## How it works

- The equations are the rows of the matrix on the
  [dense-solve page](01_dense_solve.md), written as equations. `@solve` takes
  them in any order and in any arrangement, with `==` or as an expression
  equal to zero.
- The unknowns in brackets are the order of the answer, so `x[0]` is `x0`.
  A listing of numbers initialises an `array[float, 3]` directly.
- `expr solution(c) = ...` leaves `c` as a symbol, and the answer is a
  formula in it. Calling `solution(c)` with a run-time value evaluates that
  formula as ordinary arithmetic.
- The system must have as many equations as unknowns, and be linear in them.
  A singular system, a nonlinear one, or one too large to solve as a formula
  is refused with an error while compiling. A system known only at run time
  belongs to the solvers on the other pages of this chapter.

## Activity

Solve `x + y + z = 9`, `x - y = 1` and `y - z = 1` with `@solve`. Work out the
answer by hand first.

## See also

- [A dense linear system](01_dense_solve.md) - the same system solved at run
  time.
- [Integrals and roots while compiling](../12_symbolic_computation/02_integrals_and_roots.md) -
  `@solve` on one equation.
- [Resistor networks solved by the compiler](../../examples/symbolic/09_resistor_networks.md) -
  a circuit of 26 unknowns, and a bridge solved with every resistance a
  symbol.
