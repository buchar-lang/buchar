<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-11 - complex numbers in the Symbolic VM

**Commit:** `df649c63` (2026-09-06)

The 1-3 campaign gave BUCHAR a first-class `complex` scalar and none of it
reached the Symbolic VM: `I` was an opaque free symbol, every complex builtin
was an opaque `Call`, and a complex value could not cross an `expr` in either
direction. All three barriers are closed in one phase (DG-3-11-C).

**The term algebra.** `TermKind::Cpx` is a new atom carrying a Gaussian pair
(DG-3-11-A). It never holds a zero imaginary part — `makeCpx` returns a `Num`
when it would — so "a `Num` is a real number" stays true by construction and the
sixty-one pre-existing `->number` reads still see only reals. Adding the
enumerator broke the `static_assert` beside `visitTerm` and then every one of
the twenty-two visitors in the VM until each stated its rule, which is what the
mechanism is for. `sortOf` assigns `Cpx` to `Sort::Number` because sort answers
admissibility, not domain; `isNum` keeps its meaning and `isNumeric` is the new
predicate for a numeric constant of either domain.

The numeric coefficient `simplifyAdd` and `simplifyMul` collect with is now
complex, so `I * x + I * x` collects to `2 * I * x` with no arithmetic special
case. An integer power of a complex constant is computed by repeated complex
multiplication rather than through `std::pow`, so `I^2` is **exactly** -1 — which
is why `I` may fold where `pi` and `e` deliberately may not. The polynomial view
takes a complex constant apart into `re + im * I` over one shared atom, so
`(1 + I) * (1 - I)` expands to `1 - I^2` and folds to 2 rather than to four
monomials that cancel nothing.

`foldBuiltinCall` is domain-aware over `std::complex<double>` with the DG-1-3-A
and DG-1-3-B principal branches. The domain follows the operand and nothing is
promoted: `sqrt(0. - 1.)` still proves `undefined`, in agreement with the
runtime, and only an operand that is already complex takes a branch. The one
boundary of the representation is stated at both sites that could cross it:
`complex(re, 0.)` does not fold to a `Num`, because at runtime it is
complex-typed and `sqrt` of it takes the principal branch, while the VM runs
before types exist and cannot tell that from a real.

**The rules, which cost no new name.** `conj` is a ring automorphism —
distributing over `Add`, `Mul` and integer `Pow`, carried through `exp`, `sin`,
`cos`, `tan` and the hyperbolic family by Schwarz reflection, and **declining**
on `ln`, `sqrt` and `arg` where a branch cut makes the identity false. `real`,
`imag` and `abs2` are each defined from it and gated on a progress test, so
`real(x)` for a free `x` stands rather than becoming `(x + conj(x)) / 2`.
`norm(z)` is `abs(z)`, `abs(z)^2` reduces to `abs2(z)`, and `sqrt(abs2 z)`
reduces to `abs(z)`. `arg` does **not** distribute over a product: that identity
holds only modulo `2*pi`, so the rewrite would be silently off by a full turn.
`@d` keeps refusing the non-holomorphic family, with a message that now says
why.

**New surface: one identifier.** `@expand` gains a `form` slot following
`@simplify[goal = ...]`, and `form = complex` gives the Cartesian normal form
`a + I*b` — Euler, then the polynomial expansion, then rationalisation of what
is left under a bar. `@polar` is the inverse, `r * exp(I * theta)`, and it
reports when the operand is not in a form it can invert rather than answering
`abs(e) * exp(I * arg(e))`, which is true for every `e` and names the polar form
instead of computing it. Its numeric result is deliberately not re-simplified,
or `exp(I * 1.5707963267948966)` would fold straight back to the constant it
came from, less accurately than it started. `@assume` was not needed:
DG-3-11-B makes it deferrable.

**`@solve` returns complex roots.** The negative-discriminant refusal named its
own gap and is gone; `@solve[x](x^2. + 1.)` is `{-I, I}` and every root still
verifies against the original equation. The promotion is written at the operator
rather than loosened in the folder, because the fundamental theorem of algebra
puts the roots of a polynomial in the complex numbers whatever the coefficients
were, while `sqrt` of a real -1 remains a real failure.

**The materialiser vertical.** `inferSymbolicBodyType` gained a `Complex` arm
with the join Integer < Real < Complex, restricted so that a complex base under
anything but a compile-time integer exponent stays uninferable — matching what
the ordinary path admits and what lowering can emit. In
`lower_symbolic_body_with_subst` the domain now travels with each lowered value
rather than being read from a node, because a formal-containing node carries
`SymbolicExpr` resolvedType and says nothing; it enters at the actual argument,
which is the one uncontaminated node in the chain. The arithmetic itself is the
existing `buchar_complex_*` layer, so an inlined `expr` and the same expression
written by hand cannot disagree about a value. `expr h(w) = 1. / (1. + I * w);`
materialised into a `complex` slot — the phase's first consumer — now works.

**Files changed:** `symbolic_term.hpp` (the `Cpx` enumerator, the `imag` field,
the `visitTerm` arm and `static_assert`, the constructors and predicates, and
`complexSurfaceForm`); `symbolic_rewrite.hpp` (`expandFormSpellings`,
`complexExpandForm`, `polarForm`); `symbolic_term.cpp` (construction,
predicates, the surface form, complex coefficients in `simplifyAdd` and
`simplifyMul`, complex powers and the `abs^2` rule in `simplifyPow`, a
domain-aware `foldBuiltinCall`, `conjugateOf` and the component rules, and the
domain-aware `@d` refusal); `symbolic_rewrite.cpp`, `symbolic_poly.cpp`,
`symbolic_match.cpp` and `symbolic_integral.cpp` (visitor arms, and the complex
forms); `symbolic_solve.cpp` (complex quadratic roots); `symbolic_ops.cpp` (the
`form` slot and the `@polar` row); `symbolic_pass.cpp` (visitor arms, the
`complex(re, im)` materialisation and its read-back, the `@expand` and `@polar`
evaluators, and `isCompileTimeValue`); `json_hooks.cpp` (barrier 2);
`lower_ops.cpp` (barrier 3). Twelve new compile cases `t1011`–`t1022`, and two
existing goldens updated: `t557_jacobian_errors` for the domain-aware `@d`
message, and `t571_solve_errors`, whose negative-discriminant refusal is no
longer the behaviour. The completed phase specification was removed, the open
queue entry and its three gate rows were deleted, and the resolved gates moved
to the BUCHAR design rationale.

**Generated files regenerated:** none required — no canonical grammar, JSON,
template or emitter was changed, and every file edited is handwritten source.
Regeneration was run at phase start against the branch baseline, and
`test.py idempotence --language buchar --build dev` reports idempotent (13 files,
cycle 2 equals cycle 1) with all 66 indexed BUCHAR products matching the stable
tree.

**Validated:**

- `cmake --build --preset build-llvm-mingw-release-dev` — clean.
- `test.py run buchar compile --strategy parity --jobs auto --build dev` —
  **1001 passed, 0 failed**, dynamic and hardcoded agreeing on every case.
- `test.py run buchar frontend --strategy parity --jobs auto --build dev` —
  2 passed, 0 failed.
- `test.py idempotence --language buchar --build dev` — OK.
- Every new case was also run directly from a shell rather than only through the
  harness, because `bucle run` can return 139 to a shell and 0 to a subprocess;
  all exited 0, and the three materialiser cases report
  `HEAPTRC-CENSUS: allocs=0 frees=0 live=0` under `--heaptrc`.
- Each of the ten rows of the phase specification's measured baseline table was
  reproduced before the work began and re-measured afterwards. All ten now match
  the specification's "Wanted" column, and the two that already passed —
  `@d[x](I * x * x)` and `@limit[x = 0.](sin(I * x) / x)` — are unchanged.

**Remaining risk:**

- A complex base under a non-integer exponent inside an `expr` body earns the
  generic "cannot determine the type of symbolic expression" diagnostic rather
  than the specific "'^' with a 'complex' base needs an integer exponent" one
  the ordinary path gives. The behaviour is identical — both spellings are
  refused — but `inferSymbolicBodyType` returns a `Type*` with no reason
  channel, so making the message specific would mean threading one through a
  function shared by every symbolic call site. Left as a diagnostic-quality gap.
- `@polar` recognises a numeric constant and the rectangular form
  `cos(u) + I * sin(u)`, and declines everything else. That is deliberate rather
  than partial — the general answer is worth nothing and would invite the wrong
  `arg` rule — but it is a narrower operator than its name suggests.
- The `Poly` coefficient map is still `double`, with a complex constant
  decomposed over the imaginary unit as a shared atom. That is exact, because
  `I` is algebraic over the reals with `I^2 + 1 = 0`, but it means a complex
  coefficient is a degree-one factor in the monomial rather than a scalar, so
  `@factor` and `@collect` see one more variable than a reader might expect.
- Twelve cases were written where the specification listed eleven: the
  real-domain case had to split, because an expected-error case never reaches
  runtime output, so the fold assertions and the `@d` refusal could not share
  one file.
