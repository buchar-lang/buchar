<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/01_hello_world/02_formatted_output.md"} -->
# Formatted output

`print` shows a float to six significant digits; the standard module
`io.text.format` spells a number to the precision you choose and pads text to
a column, which is what a table needs.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_01_formatted_output/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_01_formatted_output/main.bu"} -->

## How it works

- `import io.text.format;` brings in five functions that return a `string`:
  - `fmt_fixed(x, d)` writes `x` with `d` digits after the point;
  - `fmt_sci(x, d)` writes it in scientific notation, `d` digits after the
    point;
  - `fmt_left(s, w)` and `fmt_right(s, w)` pad `s` to `w` columns;
  - `fmt_repeat(s, k)` writes `s` `k` times, which makes a rule.
- Strings join with `+`, and `str` turns an integer into text.
- A statement may continue on the next line while a parenthesis is open, as
  the `print` inside the loop does.
- `for n in range(1, 6)` runs `n` from 1 to 5: the upper bound is not
  included. `::` closes the loop's block.

## Activity

Add a fourth column with `n` cubed, eight characters wide, and widen the rule
under the header to match.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_01_formatted_output_activity/main.bu"} -->

## See also

- [Builtin lookup](../../reference/builtins.md) - `print`, `str`, `sqrt` and
  the other built-in names.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - the syntax in full.
