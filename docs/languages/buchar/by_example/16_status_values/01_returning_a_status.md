<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Returning a status

A BUCHAR function reports how it ended by returning a value: an enumeration
names every outcome, and the results travel back through `ref` parameters.

## The program

```buchar
# Every way the function can end is one value of this enumeration.
type root_status = enum[rs_two_roots, rs_double_root, rs_no_real_roots,
                        rs_not_quadratic];

# The roots go out through `ref`; the return value says what they mean.
def solve_quadratic(a: float, b: float, c: float,
                    ref low: float, ref high: float) -> root_status:
    if a == 0.:
        return rs_not_quadratic;
    ::
    let discriminant: float = b * b - 4. * a * c;
    if discriminant < 0.:
        return rs_no_real_roots;
    ::
    let root: float = sqrt(discriminant);
    low = (-b - root) / (2. * a);
    high = (-b + root) / (2. * a);
    if discriminant == 0.:
        return rs_double_root;
    ::
    return rs_two_roots;
::

def report(a: float, b: float, c: float) -> void:
    var low: float = 0.;
    var high: float = 0.;
    let status: root_status = solve_quadratic(a, b, c, ref low, ref high);
    match status:
        case rs_two_roots:
            print("roots", low, "and", high);
        case rs_double_root:
            print("double root", low);
        case rs_no_real_roots:
            print("no real roots");
        case rs_not_quadratic:
            print("not a quadratic");
    ::
::

report(1., -3., 2.);
report(1., 2., 1.);
report(1., 0., 1.);
report(0., 2., 1.);
```

It prints:

```text
roots 1 and 2
double root -1
no real roots
not a quadratic
```

## How it works

- `type root_status = enum[...]` lists the four ways `solve_quadratic` can
  end. Enumeration values are used without the type's name, so each one starts
  with `rs_`, the initials of `root_status`.
- `ref low: float, ref high: float` are parameters the function writes into
  the caller's own variables. The call writes `ref` too:
  `solve_quadratic(a, b, c, ref low, ref high)`.
- Each `return` hands back one status. Nothing stops the program when there
  are no real roots: the function says so, and the caller decides what to do.
- `match status:` runs the arm whose `case` names the value. `report` reads
  `low` and `high` only in the two arms where they hold roots.

## Activity

Add a fifth value, `rs_linear`, for `a == 0.` with `b != 0.`: set both `low`
and `high` to `-c / b` and return it before the `rs_not_quadratic` test. Give
`report` a `case rs_linear:` arm, and the last call then prints `linear, root
-0.5`.

## See also

- [A value or a message](02_value_or_message.md)
- [Solver status](03_solver_status.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - how enumeration
  values are named.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - enumerations, `ref`
  parameters and `match`.
