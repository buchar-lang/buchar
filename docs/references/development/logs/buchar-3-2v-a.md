<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2V(a) - `@d` over a listing operand: the Jacobian

**Commit:** `1fc13e13` (2026-08-04)

The half of 3-2P that was deliberately left out. 3-2P shipped the gradient — a
listing of *variables* in `wrt`, differentiating a scalar — and declined a
listing *operand* with an explicit comment naming this phase, on the stated
ground that elementwise `@d` is a real feature with consequences for the shape
of `derive` and should not arrive as a side effect of adding a term kind. It
arrives here instead, and it turned out to be one decision plus two guards.

**DG-3-Q - the result shape. Resolved as a LAW, not an ordering convention.**

> `shape(result) = shape(operand) (x) shape(wrt)` - the result mirrors the
> operand's structure, with every scalar leaf replaced by the wrt-shaped
> derivative.

So `J[i][j]` is d(F_i)/d(V_j): rows are functions, columns are variables. The
alternative reading was live and defensible — *the leftmost slot is the outermost
level*, which is the convention `@d[x, y]`, `@table[i, j]` and `@integrate` all
share, and the parameter is written left of the operand — and it gives the
transpose. It lost on two grounds. That convention governs **repeated slots**,
not the rank of a parameter against an operand, so applying it here would have
been an analogy rather than the rule it looks like; and t549 had already pinned
the orientation elsewhere by sizing a Jacobian's storage
`array[float, @length(F), @length(V)]`, which only agrees with rows-are-functions.

**Why a law rather than a decided order is the part worth keeping.** The law is
*total*, so the two cases that already shipped fall out of it instead of becoming
exceptions: a scalar operand drops the operand level and leaves 3-2P's gradient
byte-for-byte, and a scalar `wrt` drops the wrt level and leaves the tangent
vector `@d[x](L)` — which is why the positional spelling maps too, and why
refusing it would have made the two surfaces of one operator accept different
operands for no gain. Nesting then needs no second rule at all: the map recurses
to the leaves, and a ragged listing stays ragged rather than being
rectangularised. One rule, four behaviours, no table of cases.

**The map lives in the operator, not in the algebra, and that was deliberate.**
Mapping inside `differentiate()` is one line and would have been wrong: its other
three callers — the by-parts and verification steps of `@integrate`, and the
L'Hopital and Taylor steps of `@limit` and `@series` — differentiate intermediates
of their own making and would have silently acquired an elementwise reading none
of them asked for. The refusal therefore stays exactly where it was, reworded to
name the callers that can still reach it, and `@series` over a listing was
verified to surface it.

**Two guards, one of which is new work rather than reuse.**

*The bound.* `@d` is the first operator that MULTIPLIES two already-legal
listings. `kMaxListingElements` bounds what one `@table` produces, so 4096
functions in 4096 variables passes every existing check and asks for 16M entries,
each of which is then simplified — a compile that looks like a hang, which is the
failure the 3-2I and 3-2P bounds exist to prevent. The result's leaf count is
checked before any differentiation and the diagnostic reports **both factors**,
because "4096 x 2" identifies the mistake while a bare limit does not.

*The position.* An elementwise operator that declines has to say which element
declined. The leaf mapper threads an index path written the way the value is read
(`element [1]`, matching `@part(F, 1)` and `F[1]`), and it is empty for a scalar
operand so the single-expression diagnostic is unchanged.

**Two findings, both pre-existing and both left alone as out of scope.**

*`@limit` over a listing is inconsistent, and was already.* `@limit[x = 0.](L)`
returns `{0, 0}` — it maps elementwise through substitution and simplification —
but declines the moment a leaf needs L'Hopital, because that path calls
`differentiate`. Neither answer is wrong (the limit of a vector-valued function
*is* the vector of limits); the coverage is what is uneven. The natural repair is
the same leaf mapper applied to `@limit`, which is a separate decision about
which operators distribute.

*A second diagnostic can be suppressed when the first has already fired.* With an
error already reported, a later error from an operator whose operand is a nested
`@` operator does not appear. Confirmed unrelated to this phase and unrelated to
`@d`: `@part(@table[i = 0..2](i), 999)` — a pure 3-2P out-of-range index — is
suppressed the same way. t557 orders its two cases so both report, and that
ordering is the only concession made to it here.

**Files changed:** `languages/buchar/sem/src/symbolic_pass.cpp` (the leaf mapper,
the leaf-count and size guard, both `@d` arms rewritten to route through it),
`languages/buchar/sem/src/symbolic_term.cpp` (the decline reworded for its
remaining callers), `languages/buchar/sem/src/symbolic_ops.cpp` and
`languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_term.hpp`
(the `@d` row and the `TermKind::Listing` contract comment),
`docs/languages/buchar/language_contract.md` and
`docs/languages/buchar/overview/language_ai_guide.md` (`@d` moves out of the
"declined rather than distributed" pair, leaving `@integrate` alone in it), plus
t556 and t557.

**Generated files regenerated:** none, and none required — no grammar, AST,
lowering, pass registration or new translation unit. Idempotence and Dev/Stable
equivalence were run anyway and are unchanged (59 indexed files match).

**Validated:** 538/538 BUCHAR compile cases under full `--strategy parity`, both
modes; BUCHAR frontend parity; both release presets built clean; t556/t557
verified identical under the stable binary as well as dev.

**Remaining risk:** the two findings above are unfixed by choice. Beyond them,
the size guard counts leaves before simplification, so a Jacobian just under the
bound whose entries expand under the product rule is still bounded by nothing but
`simplify` itself — the same exposure every other listing operator has today.
