<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2F - The algebraic decision layer: `@simplify` cancellation and `@canonical`

**Commit:** `51a7adc0` (2026-07-30)

Resolves **DG-3-F as option C**. `@simplify` now decides cancellation correctly,
and `@canonical` is evaluated: two algebraically equal expressions render as the
same string.

**The defect was the absence of a decision procedure, not a missing rule.**
`simplify()` collected summands by their *syntactic* key. It flattened a nested
`Add` into its parent sum but left `(-1) * (x + y)` intact, so the two sides of a
subtraction were filed under different keys and never met. Measured before the
change:

| Input | Was | Now |
|---|---|---|
| `(x+y) - (x+y)` | `-(x + y) + x + y` | `0` |
| `x*(y+1) - x*y` | `(y + 1) * x - x * y` | `x` |
| `2*(x+y) - 2*(x+y)` | `0` (by luck — neither side flattened) | `0` |
| `(x+y)^2 - (x+y)^2` | `0` (same luck) | `0` |
| `(x+y) + (x+y)` | `2 * x + 2 * y` | `2 * x + 2 * y` |
| `3*(x+y)` | `3 * (x + y)` | `3 * (x + y)` |

The last two rows were the diagnosis: the same kind of expression reached two
structurally different answers, which is what having no normal form looks like.
Patching `simplifyAdd` to distribute a numeric coefficient would have fixed rows
1 and 5 and left row 2 wrong forever, because deciding `A - A' = 0` for two
differently shaped `A` requires expansion, not a better key.

**Two layers, because expansion is the decision procedure and not the answer.**
The Symbolic VM prepares expressions for *numerical evaluation*, ranked by speed
and floating-point accuracy. The expanded form is usually the worst answer by
both measures — `(x + y)^2` is one add and one multiply and is cancellation-safe,
`x^2 + 2*x*y + y^2` is two adds, three multiplies and a catastrophic cancellation
at `x ≈ -y`. So:

- `@canonical` = the canonical form, always. Deciding equality is what it is for.
- `@simplify` = generate two candidates (structural `simplify()` and the
  canonical form), rank by `operationCount`, keep the cheaper, ties to the
  structural form. Expansion that *cancels* always wins; expansion that merely
  redistributes always loses.

That is why rows 5 and 6 above are byte-identical before and after, and why
**not one existing `@simplify` golden moved** — the only two goldens that changed
carry the reworded "recognised but not implemented yet" message. The cost model
is provisional and is meant to be replaced by 3-2H's cost-directed rewriter; the
*shape* — generate candidates, rank by cost — is the part meant to survive.

**Representation.** New `symbolic_poly.{hpp,cpp}`: a distributed sparse
multivariate polynomial, `map<Monomial, double>` with
`Monomial = map<Atom, double>`, where an `Atom` is any subterm the polynomial
view cannot look inside (a `Sym`, a `Call`, an unlicensed `Pow`) carrying its
cached `canonicalKey`. Deliberate choices:

- **The atom is stored in the monomial, not in a side table.** An earlier sketch
  keyed monomials by an atom-id or key string with a `key → TermPtr` table
  beside them; that introduces a lookup that can fail and an invariant to
  maintain. Storing the `Atom` makes reconstruction total.
- **Ordering is content-determined** — atom keys, then `std::map`'s lexicographic
  compare — never pointers or insertion order. Rule P6 requires dynamic and
  hardcoded mode to synthesise byte-identical trees.
- **Cancellation is one line**: `addInto` erases a coefficient that reaches zero
  rather than storing it, so a cancelled monomial leaves the sum entirely.
- **`fromPoly` ends with `simplify()`**, so the rebuilt term obeys the engine's
  existing ordering and placement conventions (coefficient first, constant
  summand last) rather than a second set invented in the new file. The two paths
  cannot disagree about where a coefficient goes.
- **Atoms are canonicalised inside** — a call's arguments, a power's base and
  exponent — so `sin(x + x)` and `sin(2*x)` share a key and cancel. Termination
  is structural: only strictly smaller subterms re-enter `canonicalForm`.
- **Domain assumptions are exactly `simplify()`'s**, deliberately not one more:
  exponents of a common base add, `(b^p)^q = b^(p*q)`. `raiseMonomial` licenses a
  fractional exponent only for a lone atom with unit coefficient, which is
  precisely `simplifyPow`'s existing rule; `(2*x)^0.5` stays an atom rather than
  being distributed under a weaker precondition. No new unsoundness.
- **Budget** (512 monomials, expansion exponent 12): an oversized subexpression
  becomes an atom, leaving the result *equal* to the input and merely less
  normalised. The failure mode degrades normalisation, never meaning.

**Not in this phase, and stated so it is not mistaken for a defect.**
`sin(x)^2 + cos(x)^2` is unchanged: recognising a functional identity needs a
pattern matcher over the monomial map, which is BUCHAR-3-2I. `sqrt(x)*sqrt(x)` is
`sqrt(x)^2` rather than `x`, because `sqrt` is an opaque call and rewriting it
into a power would be a new domain assumption.

**Diagnostic reworded.** The "recognised but not implemented yet" message no
longer names which operators *are* evaluated — that list changed every phase and
had already rotted. The set of cases still emitting the diagnostic is the ledger;
the wording is not.

**Files changed** — new `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_poly.hpp`
and `languages/buchar/sem/src/symbolic_poly.cpp`; `symbolic_pass.cpp` (dispatch
for `@simplify`/`@canonical`, reworded deferral message); `symbolic_ops.cpp` (two
summaries); `languages/buchar/manifest.json` (ownership: sources, headers,
handwrittenBuildFiles); tests t507, t508, and the t455/t460 goldens; language
contract §7 (operator table, new `@simplify`/`@canonical` rule section), AI guide,
`docs/todo.md`, `docs/done.md`.

**Generated files regenerated** — `languages/buchar/cmake/buchar_init.cmake` only
(`bucle gen --language buchar` + `bucle submit --language buchar --what all`);
regen/submit confirmed idempotent, no other indexed record moved.

**Validated** — dev and stable presets reconfigure and build clean, no warnings;
BUCHAR compile harness 487/487 with no skips; PASCALLI sem, BUBAS frontend and
BUBAS compile all green; `python tests/docs/validate_agent_docs.py` green. No
pre-existing `@simplify` golden moved.

**Remaining risk** — the cost model is two-candidate and provisional: an
expression where neither candidate is good (a deeply nested product that wants
Horner form) gets the better of two mediocre answers rather than a good one.
That is 3-2H's job and is scoped there, not a defect here.
