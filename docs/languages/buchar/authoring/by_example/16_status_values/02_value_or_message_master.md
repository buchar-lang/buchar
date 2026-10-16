<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/16_status_values/02_value_or_message.md"} -->
# A value or a message

A function can return a `variant` that holds either its answer or a message
saying why there is none, and the caller asks which of the two it received.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_16_value_or_message/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_16_value_or_message/main.bu"} -->

## How it works

- A `variant` holds one `int`, `float`, `complex` or `string`. `mean` returns
  a `string` when the list is empty and a `float` otherwise; both are a
  `variant` to the caller.
- `match result:` with `case type float m:` runs when the variant holds a
  `float`, and binds that `float` to `m` as an ordinary value. `case type
  string reason:` does the same for the message.
- A type-pattern `match` lists all four alternatives or ends with `else`;
  here `else` covers `int` and `complex`, and `.typename` names the
  alternative held.
- `answer is float` asks which alternative the variant holds, and `answer as
  float` takes it out without converting it.

## Activity

Make `mean` return the message `"a reading is negative"` as soon as its loop
meets a value below zero, then call `report(mean(mixed))` with
`var mixed: list[float] = [1., -2.];`. It prints `error: a reading is
negative`.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_16_value_or_message_activity/main.bu"} -->

## See also

- [Returning a status](01_returning_a_status.md)
- [Solver status](03_solver_status.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - `variant`, `is`,
  `as` and type-patterns.
