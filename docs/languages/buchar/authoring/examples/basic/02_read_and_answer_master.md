<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/basic/02_read_and_answer.md","example":"examples/buchar/basic/02_read_and_answer"} -->
# Reading answers from the keyboard

The program asks three questions - a name, an age and a share of a pizza - and
replies. Every answer arrives as text. The name stays text; the other two are
converted where they are read, and from then on `age >= 18` compares numbers and
`360.0 * share` is arithmetic.

## What it demonstrates

- `input` with a prompt.
- The `int` and `float` conversions that turn a typed line into a number.
- Joining strings with `+`, and `if` / `else`.
- A block that opens with `:` and closes with `::`. Indentation is conventional
  only; the `::` is what ends the block.

## Two spellings worth noticing

`print` separates its arguments with one space. Punctuation that has to sit
against a value is therefore joined onto it with `+` rather than passed as
another argument: the full stop after the name in `Ordering 0.25 of a pizza for
Ada.` has no space before it.

No escape is decoded in a BUCHAR string, so a newline is named `chr(10)` and
joined on with `+`. Each prompt ends its line that way. At a keyboard the answer
is then typed on the line below its question, and when the answers come from a
file, where nothing is echoed, the prompts do not run together into one line.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

Type the three answers when asked. The argument is the prefix the figure is
named from; without it the program replies and draws nothing. The folder also
holds `stdin.txt` with the answers Ada, 36 and 0.25, which can be piped in
instead of typed:

```powershell
Get-Content stdin.txt | buchar run main.bu -- results/main
```

That unattended run prints:

<!-- example-console {"file":"results/main.console.txt"} -->

Nothing is echoed from a file, so the answers appear only where the program
repeats them in its table.

## Results

The share is the one answer with a shape. The program draws it as a slice of
the whole pizza, starting at twelve o'clock and going clockwise, which works
only because `float` turned the typed text into a number an angle can be
computed from.

<!-- example-figure {"file":"results/main.share.svg","caption":"A slice of 90 degrees for a share of 0.25, with the whole pizza dashed."} -->

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
