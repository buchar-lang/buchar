<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Converting to and from text

`str` turns a value into text, and `int` and `float` read a number back out
of text, which is how a program takes numbers from its command line.

## The program

```buchar
# str turns a number, a bool or a char into text.
let count: int = 42;
let ratio: float = 1. / 3.;
print(str(count) + " | " + str(ratio) + " | " + str(true) + " | " + str('c'));
print(str(count).len, str(2.5e6));

# + joins a string and a number without an explicit str.
let label: string = "count = " + count;
print(label);

# int and float read a number from text, such as a program argument.
let steps: int = int(argv(1));
let width: float = float(argv(2));
print(steps, width, float(steps) * width);

# A char converts to its byte value with ord, and back with chr.
var value: int = 0;
for digit in "2026":
    value = value * 10 + (ord(digit) - ord('0'));
::
print(value + 1, chr(ord('a') + 25));
```

It reads two command-line arguments. Started with:

```powershell
buchar run main.bu -- 12 0.25
```

it prints:

```text
42 | 0.333333 | true | c
2 2.5e+06
count = 42
12 0.25 3
2027 z
```

## How it works

- `str` writes an `int`, a `float`, a `bool` or a `char` as a `string`. A
  `float` gets six significant digits, and a large one, such as `2.5e6`,
  turns to scientific notation.
- `"count = " + count` joins a string and a number with no `str` between
  them.
- `argv(1)` and `argv(2)` are the program's first two arguments, as
  strings. `int(...)` and `float(...)` read the numbers they spell.
- `ord(digit) - ord('0')` is the value of a digit character, which is how the
  loop builds the number 2026 one character at a time.
- `chr` turns a byte value back into a `char`: `ord('a') + 25` is `z`.

## Activity

Run the program with other numbers, for example with
`buchar run main.bu -- 3 1.5`, and check the product on the fourth line.

## See also

- [Converting between numbers](01_numeric.md)
- [Booleans and characters](../02_primitives/02_bool_and_char.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - choosing the
  digits a number is written with.
- [The buchar command](../../../../cli/buchar.md) - passing arguments to
  `buchar run`.
