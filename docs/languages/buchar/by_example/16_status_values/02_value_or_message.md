<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A value or a message

A function can return a `variant` that holds either its answer or a message
saying why there is none, and the caller asks which of the two it received.

## The program

```buchar
# A variant holds an int, a float, a complex or a string. Here a float is
# the answer and a string is the reason there is none.
def mean(values: list[float]) -> variant:
    if values.len == 0:
        return "no values to average";
    ::
    var total: float = 0.;
    for v in values:
        total = total + v;
    ::
    return total / float(values.len);
::

def report(result: variant) -> void:
    match result:
        case type float m:
            print("mean", m);
        case type string reason:
            print("error:", reason);
        else:
            print("unexpected", result.typename);
    ::
::

var readings: list[float] = [2.5, 3.5, 4.5];
var nothing: list[float] = [];

report(mean(readings));
report(mean(nothing));

# `is` asks which alternative a variant holds, and `as` takes it out.
let answer: variant = mean(readings);
if answer is float:
    print("twice the mean", (answer as float) * 2.);
::
```

It prints:

```text
mean 3.5
error: no values to average
twice the mean 7
```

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

## See also

- [Returning a status](01_returning_a_status.md)
- [Solver status](03_solver_status.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - `variant`, `is`,
  `as` and type-patterns.
