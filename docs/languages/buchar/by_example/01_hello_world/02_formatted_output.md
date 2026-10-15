<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Formatted output

`print` shows a float to six significant digits; the standard module
`io.text.format` spells a number to the precision you choose and pads text to
a column, which is what a table needs.

## The program

```buchar
import io.text.format;

let ratio: float = 355. / 113.;
print(ratio);                          # str's six significant digits
print(fmt_fixed(ratio, 10));           # ten digits after the point
print(fmt_sci(6.02214076e23, 4));      # scientific, four after the point

# A table lines up when every cell is one shape padded to one width.
print(fmt_left("n", 4) + fmt_right("n^2", 6) + fmt_right("sqrt(n)", 10));
print(fmt_repeat("-", 20));
for n in range(1, 6):
    let root: float = sqrt(float(n));
    print(fmt_left(str(n), 4) + fmt_right(str(n * n), 6)
          + fmt_right(fmt_fixed(root, 4), 10));
::
```

It prints:

```text
3.14159
3.1415929204
6.0221e+23
n      n^2   sqrt(n)
--------------------
1        1    1.0000
2        4    1.4142
3        9    1.7321
4       16    2.0000
5       25    2.2361
```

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

## See also

- [Builtin lookup](../../reference/builtins.md) - `print`, `str`, `sqrt` and
  the other built-in names.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - the syntax in full.
