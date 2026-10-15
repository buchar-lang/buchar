<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Variants

A `variant` holds one value that is an `int`, a `float`, a `complex` or a
`string`, and knows which, so one variable or one list can carry values of
different types.

## The program

```buchar
# A variant holds one int, float, complex or string, and knows which.
# A match with one `case type` per alternative binds the value as that type.
def describe(reading: variant) -> string:
    match reading:
        case type int n:
            return "count " + str(n + 1);
        case type float x:
            return "level " + str(x / 2.);
        case type complex z:
            return "magnitude " + str(abs(z));
        case type string s:
            return "note " + s;
    ::
::

var reading: variant;
print(reading, reading.typename);

# Assigning a value of another type switches the alternative.
reading = 2.5;
print(reading, reading.typename, reading is float, reading is int);
print((reading as float) * 4.);

# A list may hold variants of different alternatives.
var log: list[variant] = [];
log.append(41);
log.append(3.);
log.append(complex(3., 4.));
log.append("calibrate");
for entry in log:
    print(describe(entry));
::
```

It prints:

```text
0 int
2.5 float true false
10
count 42
level 1.5
magnitude 5
note calibrate
```

## How it works

- `var reading: variant;` starts as the `int` 0, and `.typename` names the
  type it holds.
- Assigning `2.5` makes it hold a `float`.
- `reading is float` tests which type it holds, and `reading as float` reads
  the value as that type.
- `match reading:` with one `case type int n:` arm per type picks the arm for
  the type held, and binds the value to the name, `n` here, with that type.
  The arms cover all four types and each one returns, so `describe` needs
  nothing after the `match`; an `else:` arm would take the types no arm
  names.
- `list[variant]` holds a mix of types; `append` adds each in turn.

## Activity

Delete the `case type string s:` arm and its line from `describe`, and read
what the compiler says.

## See also

- [Enumerations](02_enums.md)
- [Working with complex numbers](../02_primitives/03_complex.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - which collections
  may hold a `variant`.
