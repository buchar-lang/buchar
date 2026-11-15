<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-94 - Wrong results and a misplaced diagnostic from downstream use

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Kind:** fix. Three defects reported by a downstream project
(`buchar-feedback`, reports `2026-11-13-pump-probe-complex-tan-pole-nan`,
`-fmt-sci-last-digits` and `-char-backslash-diagnostic`). Each reproduces
at `e7cbe59f8` (Stable build) at `-O 0` and `-O 2`. They share no
file; they are bundled because each is small and none needs a class.

## D1 - complex `tan` of a real argument at a pole is `inf+nan`

```buchar
import io.text.format;
let x: float = pi / 2.;
let z := tan(complex(x, 0.));
print(fmt_sci(real(z), 6), fmt_sci(imag(z), 6));   # inf nan
let s := sin(complex(x, 0.)) / cos(complex(x, 0.));
print(fmt_sci(real(s), 6), fmt_sci(imag(s), 6));   # 1.633124e+16 0.000000e+00
```

Expected `1.633124e+16 0` - real `tan(x)` and C99 `ctan` both give it, because
`cos` of the double nearest `pi/2` is about 6.1e-17, not 0. `3*pi/2` fails the
same way. Any imaginary part away from 0 is correct.

**Cause.** `buchar_complex_tan` in `languages/buchar/runtime/buchar_complex_rt.c`
divides by `cos(2a) + cosh(2b)`. At `b = 0` and `a` the double nearest an odd
multiple of `pi/2`, `cos(2a)` rounds to exactly `-1`, the denominator cancels to
`0`, and the imaginary part is `0/0`.

**Fix direction.** A cancellation-free form, Kahan's (`tan(z) = -i tanh(iz)`):
with `t = tan(a)`, `beta = 1 + t*t`, `s = sinh(b)`, `rho = sqrt(1 + s*s)` and
`den = 1 + beta*s*s`, `tan(a + ib) = t/den + i*(beta*rho*s/den)`. It subtracts
no two near-equal numbers, and at `b = 0` it is exactly the real `tan(a)`. Keep
the `|b| > 350` overflow guard. Audit the
other complex bodies in the file for the same cancellation (`sin`, `cos`, `exp`,
`ln`, `sqrt`, `div`, `pow_int`); none uses this denominator, but the audit is
the phase's to record.

**Case.** A compile case printing `tan` at `pi/2`, `3pi/2`, `-pi/2`, a small
imaginary part, and `|b| > 350`, against values computed independently.

## D2 - `fmt_sci` and `fmt_fixed` print wrong last digits at full precision

```buchar
import io.text.format;
print(fmt_sci(4.9997607019409725e-11, 16));  # 4.9997607019409728e-11, expected ...725e-11
print(fmt_sci(9.999521403881945e-11, 16));   # 9.9995214038819456e-11, expected ...451e-11
print(fmt_sci(0.4759206910362423, 16));      # 4.7592069103624224e-01, expected ...229e-01
print(fmt_fixed(0.4759206910362423, 17));    # 0.47592069103624232,    expected ...229
```

Expected values are the exact binary values correctly rounded (Python
`decimal.Decimal(x)`). `languages/buchar/stdlib/io/text/format.bu` promises "the
last digit is correctly rounded from the double, and no digit comes from a
second rounding"; the promise is false above about 15 significant digits.

**Cause.** `fmt_sci` computes `m = magnitude / 10^exponent` and then
`round(m * scale)` - two roundings - and at 16 decimals `m * 1e16` exceeds 2^53,
where consecutive integers are no longer doubles. `fmt_fixed` multiplies by
`10^d` the same way. `textwriter` and `savetxt` already write these doubles
exactly (17 significant digits), so a correct conversion exists in the runtime.

**Workaround downstream.** `fmt_sci(x, 14)`, which is correct.

**Gate DG-1-94-A - where the correct digits come from.** Route:
`docs/languages/buchar/decisions.md` (governing path
`languages/buchar/stdlib/io/text/format.bu`).

1. **Exact decimal expansion in the library with `bigint`** (recommended). A
   double is `mantissa * 2^e` exactly; scaling by a power of ten in `bigint` and
   rounding once is exact for every digit count, stays in BUCHAR source, adds no
   builtin, and keeps the library's existing fast path for counts where the
   `int64` path is already exact (at most 15 significant digits).
2. **Expose the runtime's correct conversion as a builtin** (a
   `%.*e`/`%.*f`-shaped formatter). Cheapest at run time, but a new builtin
   costs the builtin addition sites and class H, and makes the library promise
   depend on the CRT's `printf` rounding.
3. **Cap the digit count** at 15 significant digits and document it. No
   compiler or library mechanism changes, but it narrows a shipped surface.

**Case.** Both functions at 15, 16 and 17 significant digits on the four values
above plus subnormals, powers of ten and halfway-looking values, checked
against values computed independently.

## D3 - an unterminated `'\'` is reported at the next literal, as a token

```buchar
let slash: char = '\';
let bar: char = '|';
```

```
main.bu:3:18: error: Unexpected token. Expected ';', got 'Unexpected character '|''. While matching rule: top_decl.
  got token: id=3, lexeme='Unexpected character '|''
```

Expected: the refusal names line 2, says the character literal is not closed,
and suggests `'\\'`. In a longer file the reported position was several
statements below the mistake.

**Cause.** BUCHAR's `TK_CHARLIT` is a core `DelimiterDef`
(`include/bucle/compiler/frontend/lexer/lexer_config.hpp`) with escapes on. The
backslash protects the closing quote, and a delimiter may span lines, so the
literal runs on to the next `'`, after which `|` is an unexpected character.
Then `lexer_engine.cpp:935` builds an error token whose lexeme is the error
text, and the parser prints that text as if it were source (`got token:
id=3, lexeme='Unexpected character '|''`). Both halves are core: the second
reaches PASCALLI and BUBAS as well.

**Gate DG-1-94-B - how a quote delimiter stops at a line end.** Route:
`docs/decisions/frontend.md` (governing path
`src/compiler/frontend/lexer/lexer_engine.cpp`).

1. **A `DelimiterDef` flag for single-line delimiters** (recommended): a quote
   delimiter that meets a newline before its close is an error at its opening
   position, "character literal is not closed". The flag goes through the
   lexer-spec DTO, the INI round trip and the lexspec emitter, so every
   language's lexspec is regenerated and each language opts in per delimiter.
2. **A BUCHAR semantic check only** - a `char` literal longer than one character
   is refused at its own position. Cheaper, but it fires only when the runaway
   literal happens to close cleanly, which in D3 it does not.
3. **Leave the lexer alone; fix only the error-token display** so the parser
   reports "unexpected character '|'" without the token framing. Smallest, but
   the position stays wrong.

Independently of the option, the error-token display is corrected: the parser
reports a lexer error token by its message and position, never as `got
'<message>'` with the message as lexeme.

**Validation owed.** A core lexer change owes the frontend suites of all three
languages under `parity`, not only BUCHAR's; a moved frontend golden is
expected only where an error token was printed, and each one is inspected.
Expected-error cases for `'\'`, an unterminated string literal, and the same
in PASCALLI and BUBAS where their grammars have quote delimiters.

## Not in scope

Short-circuit evaluation, new builtins, and the other reports from the same
project: they are `BUCHAR/1-95` and `BUCHAR/1-96`.
