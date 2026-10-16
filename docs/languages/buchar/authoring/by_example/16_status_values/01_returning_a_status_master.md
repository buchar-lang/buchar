<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/16_status_values/01_returning_a_status.md"} -->
# Returning a status

A BUCHAR function reports how it ended by returning a value: an enumeration
names every outcome, and the results travel back through `ref` parameters.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_16_returning_a_status/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_16_returning_a_status/main.bu"} -->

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

<!-- activity {"source":"tests/buchar/cases/compile/rbe_16_returning_a_status_activity/main.bu"} -->

## See also

- [A value or a message](02_value_or_message.md)
- [Solver status](03_solver_status.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - how enumeration
  values are named.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - enumerations, `ref`
  parameters and `match`.
