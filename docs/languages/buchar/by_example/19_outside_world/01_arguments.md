<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Reading the command line

`argc()` counts the arguments a program was started with, and `argv(i)`
returns each one as a string, which the program converts before computing
with it.

## The program

```buchar
# Started as:  program.exe 5 0.25 "my run"
print("arguments:", argc());
for i in range(1, argc() + 1):
    print("  argv(" + str(i) + ") =", argv(i));
::

# Each argument is a string; convert it before computing with it.
var steps: int = 3;
var step: float = 0.5;
var label: string = "default";
if argc() >= 3:
    steps = int(argv(1));
    step = float(argv(2));
    label = argv(3);
::

print(label + ":", steps, "steps of", step);
for k in range(steps):
    print("  t =", float(k + 1) * step);
::

# An index past the last argument gives an empty string.
print("argv(4) is empty:", argv(4) == "");
```

Started with three arguments:

```powershell
buchar run main.bu -- 5 0.25 "my run"
```

it prints:

```text
arguments: 3
  argv(1) = 5
  argv(2) = 0.25
  argv(3) = my run
my run: 5 steps of 0.25
  t = 0.25
  t = 0.5
  t = 0.75
  t = 1
  t = 1.25
argv(4) is empty: true
```

## How it works

- `argc()` is the number of arguments after the program's name.
- `argv(i)` returns argument `i` as a `string`, for `i` from 1 to `argc()`.
  `argv(0)` is the program's own path, and any other index gives an empty
  string, as the last line shows.
- Quotes on the command line group words into one argument, so `"my run"`
  arrives as one string.
- `int(argv(1))` and `float(argv(2))` turn the text into numbers.
- The program starts from defaults and replaces them only when all three
  arguments are there, so it also runs with none.

## Activity

Run the program with `buchar run main.bu -- 2 1.5 "second run"`: everything
after `--` becomes the program's arguments, and it prints two steps of 1.5.
Then run it with no arguments and read which defaults it used.

## See also

- [Standard input](02_standard_input.md)
- [Using the buchar tool](../20_the_buchar_tool/01_compile_and_run.md)
- [The buchar command](../../../../cli/buchar.md) - `buchar run` and its
  arguments.
- [Builtin lookup](../../reference/builtins.md) - `argc` and `argv`.
