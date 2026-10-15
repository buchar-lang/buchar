<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Standard input

`input()` reads one line of standard input as a string, so a program can take
its data from the keyboard or from a file given to it.

## The program

```buchar
import io.text.format;

# input() reads one line of standard input, without its line ending.
let name: string = input();

# The first line says how many readings follow, one per line.
let count: int = int(input());
var total: float = 0.;
var largest: float = 0.;
for i in range(count):
    let reading: float = float(input());
    total = total + reading;
    if i == 0 or reading > largest:
        largest = reading;
    ::
::

print(name + ":", count, "readings");
print("mean    ", fmt_fixed(total / float(count), 3));
print("largest ", fmt_fixed(largest, 3));
```

Given these lines on standard input:

```text
copper wire
4
1.25
2.5
0.75
3.125
```

it prints:

```text
copper wire: 4 readings
mean     1.906
largest  3.125
```

## How it works

- `input()` waits for one line and returns it as a `string`, without its line
  ending. The first call reads the sample's name.
- `int(input())` reads the second line and turns it into the number of
  readings that follow; `float(input())` reads each reading.
- A line that is not wholly one number stops the program with a runtime error
  that quotes it. So does reading past the last line, where `input()` returns
  the empty string.
- Saying first how many lines follow lets the `for` loop read exactly that
  many.
- Run from a console, the program waits for you to type each line. Saved in a
  file such as `readings.txt`, the same lines reach it with
  `buchar run main.bu < readings.txt`.

## Activity

Keep the smallest reading as well, the way the loop keeps the largest, and
print it after `largest`. It prints `smallest 0.750`.

## See also

- [Reading the command line](01_arguments.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - `fmt_fixed`.
- [Builtin lookup](../../reference/builtins.md) - `input`.
