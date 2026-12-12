<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2E1 - Follow-up: `@substitute` accepts a vacuous key (DG-3-E3 reversed)

**Commit:** `23ea4906` (2026-07-30)

A behaviour-only follow-up to BUCHAR/3-2E, which shipped DG-3-E3 as *error*. A key
that binds nothing is now **accepted and does nothing**. The `Call`-head and
duplicate-key errors are unchanged; nothing else about the operator changed.

**What forced it — the multivariate chain rule.** `main18.bu` in the playground
writes du/dx for `u(A, B) = A + B^2` with `A = a(x,y)`, `B = b(x,y)` by applying
one **uniform** substitution map to every partial derivative:

```buchar
let ux2(x, y) =
    @substitute[A = a(x, y), B = b(x, y)](@d[A](u))*@d[x](a(x, y)) +
    @substitute[A = a(x, y), B = b(x, y)](@d[B](u))*@d[x](b(x, y));
```

Under 3-2E this failed with two errors, because differentiation erases variables:

| term | operand after the inner `@d` | symbols left | vacuous keys |
|---|---|---|---|
| `@d[A](u)` | `1` | *none* | both `A` and `B` |
| `@d[B](u)` | `2*B` | `B` | `A` |

The map has to stay uniform — varying it per term is precisely the error the
technique exists to prevent — so vacuity is unavoidable and carries no meaning.

**Why the old rule was unsound, not merely strict.** DG-3-E3 rested on an
assumption stated in 3-2E and not examined: that the programmer knows at the site
which symbols the operand has. That holds when the operand is a bare declaration
reference; it fails whenever the operand is *produced by another operator*, where
which symbols survive is a **computed result**. The check therefore could not
distinguish a typo from a correct computation. The obvious weakening — "at least
one key must bind" — fails on the same case, and this is the non-obvious part: the
`@d[A](u)` term binds **none**.

**What survives, and why that line is principled.** The presence check asked *"is
this key present?"* — a property of the computation. The `Call`-head check asks
*"could this key ever be a symbol?"* — a property of the key's **kind**. A name
used as a function is never a symbol leaf, whatever operand it meets, so that one
stays sound and stays useful. Retained on that basis, confirmed by the developer.

**Cost accepted.** `@substitute[z = 1](x + y)` is a silent no-op, as in every CAS.
`@text` makes the result inspectable, so it is visible rather than hidden.

**Not in scope, found while validating.** `@simplify` does not distribute a
numeric factor over a sum, so `@simplify(ux1 - ux2)` does not reduce to `0` even
though the two sides are equal: `@simplify((x + 1) - (x + 1))` gives
`-(x + 1) + x + 1`, with no `@substitute` involved. `Mul(-1, Add(…))` cannot flatten
into the enclosing `Add`, so the like terms never meet, while
`2*(x+1) - 2*(x+1)` *does* reduce to `0` because both summands share a canonical
key. Pre-existing, unrelated to this change, and the reason t502 asserts the
identity by **canonical form** — both sides simplify to the identical string —
rather than by subtracting them.

**Files changed** — `languages/buchar/sem/src/symbolic_pass.cpp` (the presence
check and its now-unused `symbolListText` helper deleted; the surviving check
re-expressed as one condition); `tests/buchar/sem/t502_substitute_unused_key_error`
→ `t502_substitute_vacuous_key_accepted` (expected-error case repurposed into an
accepted one carrying the chain-rule shape); language contract §7, AI guide.

**Generated files regenerated** — none, and none required.

**Validated** — dev preset clean, no unused-function warning. BUCHAR harness
487/487, no skips, dynamic == hardcoded; only t502's goldens moved. t502's four
asserted lines hand-checked: both chain-rule sides canonicalise to
`2 * (-y + x) + 1`, a fully vacuous map leaves `x + y` unchanged, and
`[z = 1., y = 3.]` gives `x + 3`. `main18.bu` compiles and runs.

**Remaining risk** — none for the operator. The typo that a misspelled key
represents is no longer caught, by decision; that is the accepted cost above, not
an open defect.
