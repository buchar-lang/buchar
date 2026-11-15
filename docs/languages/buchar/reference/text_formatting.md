<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Text Formatting Reference

`io/text/format.bu` spells a number in a fixed shape and pads text to a
column, which is what a console table needs and `str` does not give. Import it
with `import io.text.format;`.

## Why `str` is not enough

`str` on a float is six significant digits in `%g` form with no digit count,
so a column printed with it changes width from row to row:

```buchar
print(str(0.25), str(0.09375), str(-1.37933e-14));   # 0.25 0.09375 -1.37933e-14
```

## The five functions

```buchar
import io.text.format;

print(fmt_fixed(0.09375, 6));        # 0.093750    - like %.6f
print(fmt_sci(1.37933e-14, 3));      # 1.379e-14   - like %.3e
print("[" + fmt_right("0.25", 8) + "]");   # [    0.25]
print("[" + fmt_left("ab", 4) + "]");      # [ab  ]
print(fmt_repeat("-", 12));          # ------------
```

A table lines up when every cell is one shape padded to one width:

```buchar
print(fmt_right("x", 6) + fmt_right("u", 12));
print(fmt_repeat("-", 18));
print(fmt_right(fmt_fixed(0.25, 2), 6) + fmt_right(fmt_sci(0.09375, 3), 12));
#      x           u
# ------------------
#   0.25   9.375e-02
```

## Rules

- **The digits are the double's own.** The double's exact value is scaled,
  rounded once and split at the point, so the last digit is correctly rounded
  at every digit count. `2.675` is the double 2.67499999..., so
  `fmt_fixed(2.675, 2)` is `2.67`.
- **A tie goes to the even digit**, as in C's `printf`: a double exactly
  halfway rounds to the even last digit. `fmt_fixed(2.5, 0)` is `2`,
  `fmt_fixed(3.5, 0)` is `4`, and `fmt_fixed(0.125, 2)` is `0.12`.
- **A value that rounds to zero has no sign.** `fmt_fixed(-1.e-14, 3)` is
  `0.000`, so a column of converged errors does not flicker to `-0.000`.
- **What is not a number is a word:** `nan`, `inf`, `-inf`, from either
  function.
- **Fixed notation falls back to scientific** when the scaled value would not
  fit an integer - past about `9e18` - since a fixed spelling would need more
  digits than a double holds.
- **Precision is clamped** to 17 digits for `fmt_fixed` and 16 for `fmt_sci`;
  a negative count is zero. The exponent has at least two digits.
- **Padding never cuts.** Text wider than its column is returned whole, so an
  overfull cell makes a ragged edge rather than losing a digit.

## See also

- [Plotting](plotting.md) - the other half of presenting a result.
- `examples/buchar/pde/` - every example prints its tables through this module.
