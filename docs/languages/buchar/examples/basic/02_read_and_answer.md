<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

```buchar
# Reads three answers from the keyboard and replies to them.
#
# Demonstrates: `input` with a prompt, the `int` and `float` conversions that
# turn a typed line into a number, string joining with `+`, and `if`/`else`.
#
# Two spellings are worth noticing. A block opens with `:` and closes with
# `::`, and indentation is conventional only - the `::` is what ends the block.
# And `print` separates its arguments with one space, so punctuation that has
# to sit tight against a value is joined onto it with `+` instead of passed as
# another argument.
#
# EACH PROMPT ENDS THE LINE. No escape is decoded in a BUCHAR string, so a
# newline is named `chr(10)` and joined on with `+`. A prompt that ends the
# line reads the same at a keyboard, where the answer is typed on the line
# below it, and from `stdin.txt`, where nothing is echoed and prompts that did
# not end their lines would run together into one.
#
# THE FIGURE. The share is the one answer with a shape: a fraction of a whole
# pizza. Given a prefix as its only argument, the program draws it as a slice,
# `<prefix>.share.svg` - which works only because `float` turned the typed text
# into a number the program can compute an angle from.

import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

let newline: char = chr(10);

print("Example 02 - reading three answers and replying to them");
print(fmt_repeat("=", 72));
print("");

print("The questions");
let name: string = input("  What is your name?" + newline);
let age: int = int(input("  How old are you?" + newline));
let share: float =
    float(input("  How much of a pizza would you like?" + newline));
print("");

# Every answer arrives as text. `name` stays text; the other two are converted
# once, where they are read, and are numbers from then on.
print("What was read");
print("  " + fmt_left("answer", 9) + fmt_left("value", 9) + "type");
print("  " + fmt_repeat("-", 43));
print("  " + fmt_left("name", 9) + fmt_left(name, 9)
      + "string, the line as typed");
print("  " + fmt_left("age", 9) + fmt_left(str(age), 9) + "int, by int(...)");
print("  " + fmt_left("share", 9) + fmt_left(str(share), 9)
      + "float, by float(...)");
print("");

print("The reply");
print("  Hello, " + name + "!");

if age >= 18:
    print("  You are old enough to order for yourself.");
else:
    print("  Please ask someone older to confirm the order.");
::

print("  Ordering", share, "of a pizza for", name + ".");

# A number can be computed with: the slice's angle is the share of 360 degrees.
let degrees: float = 360.0 * share;
print("  That is a slice of " + fmt_fixed(degrees, 1) + " degrees.");

# THE FIGURE, only when a prefix is given. The whole pizza is a circle sampled
# at 201 points; the slice is its outline, starting at twelve o'clock and going
# clockwise, as a pizza is cut. The plot is square so the circle stays round.
if argc() >= 1:
    let stem: string = argv(1);
    let fine: int = 201;
    var cx: vector[float, fine];
    var cy: vector[float, fine];
    for i in range(fine):
        let t: float = 2.0 * pi * float(i) / float(fine - 1);
        cx[i] = sin(t);
        cy[i] = cos(t);
    ::
    # The slice: the centre, out along the arc, and back to the centre.
    let arc: int = 101;
    var sx: vector[float, arc + 2];
    var sy: vector[float, arc + 2];
    sx[0] = 0.0;
    sy[0] = 0.0;
    sx[arc + 1] = 0.0;
    sy[arc + 1] = 0.0;
    for i in range(arc):
        let t: float = 2.0 * pi * share * float(i) / float(arc - 1);
        sx[i + 1] = sin(t);
        sy[i + 1] = cos(t);
    ::
    var p: plot = plot_new(plot_options(
        width = 440., height = 440., margin_left = 48., margin_right = 48.,
        title = "a slice of " + fmt_fixed(degrees, 1)
                + " degrees for " + name + ",  the whole pizza dashed",
        xmin = -1.25, xmax = 1.25, ymin = -1.25, ymax = 1.25,
        xticks = 5, yticks = 5, grid = false, legend = false,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, cx, cy,
             curve_style(colour = "#999999", width = 1., dash = "3,3"), "");
    plot_add(ref p, sx, sy,
             curve_style(colour = "#3b6ea5", width = 2.5), "");
    # The share itself, written inside the slice halfway round its arc.
    plot_epilog_text(ref p, 0.55 * sin(pi * share), 0.55 * cos(pi * share),
                     str(share), "#3b6ea5", 14.);
    let s1: canvas_status = plot_write_svg(p, stem + ".share.svg");

    print("");
    print("Files");
    if plot_ok(s1):
        print("  " + fmt_left(stem + ".share.svg", 54) + "the slice ordered");
    else:
        print("  could not write the figure under " + stem);
    ::
::

# Output:
#
#   Example 02 - reading three answers and replying to them
#   ========================================================================
#
#   The questions
#     What is your name?
#     How old are you?
#     How much of a pizza would you like?
#
#   What was read
#     answer   value    type
#     -------------------------------------------
#     name     Ada      string, the line as typed
#     age      36       int, by int(...)
#     share    0.25     float, by float(...)
#
#   The reply
#     Hello, Ada!
#     You are old enough to order for yourself.
#     Ordering 0.25 of a pizza for Ada.
#     That is a slice of 90.0 degrees.
#
# The run above is the unattended one, fed `stdin.txt`: nothing is echoed, so
# the answers appear only where the program repeats them. At a keyboard each
# answer - Ada, 36, 0.25 - sits on the line below its question instead.
#
# The table is the lesson in small. All three answers were read as text; `age`
# and `share` became an `int` and a `float` where they were read, and from then
# on `age >= 18` is a comparison of numbers and `360.0 * share` is arithmetic -
# the 90-degree slice the figure draws. `print` put one space between
# "Ordering", 0.25 and "of a pizza for", and the full stop was joined onto the
# name with `+` so that no space came before it.
```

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

```text
Example 02 - reading three answers and replying to them
========================================================================

The questions
  What is your name?
  How old are you?
  How much of a pizza would you like?

What was read
  answer   value    type
  -------------------------------------------
  name     Ada      string, the line as typed
  age      36       int, by int(...)
  share    0.25     float, by float(...)

The reply
  Hello, Ada!
  You are old enough to order for yourself.
  Ordering 0.25 of a pizza for Ada.
  That is a slice of 90.0 degrees.

Files
  results/main.share.svg                                the slice ordered
```

Nothing is echoed from a file, so the answers appear only where the program
repeats them in its table.

## Results

The share is the one answer with a shape. The program draws it as a slice of
the whole pizza, starting at twelve o'clock and going clockwise, which works
only because `float` turned the typed text into a number an angle can be
computed from.

![A slice of 90 degrees for a share of 0.25, with the whole pizza dashed.](../../../../../examples/buchar/basic/02_read_and_answer/results/main.share.svg)

*Figure 1.* A slice of 90 degrees for a share of 0.25, with the whole pizza dashed.

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
