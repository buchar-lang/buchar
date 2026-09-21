<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2E - `@substitute[<specs>](<expr>)`: explicit symbolic substitution

**Commit:** `d2d22bd1` (2026-07-30)

`@substitute[a = x + 1, b = y](expr)` replaces named free symbols by arbitrary
expressions at compile time. Gates DG-3-E1..E4 were presented and resolved as
option A / simultaneous / error / `@substitute` only.

**The phase's acceptance criterion was reparameterisation**, not the general
notation:

```buchar
let energy(k, x)            = 1/2*k*x^2;
let energy_polar(k, R, phi) = @substitute[x = R*phi](energy);   # 1/2*k*(R*phi)^2
let torque(k, R, phi)       = -@d[phi](energy_polar);           # -k*R^2*phi
```

That shape works with no new mechanism because three existing decisions already
lined up. The operand root is read in `Position::Reference` — the one position
where a bare declaration name means the whole expression with its formals free —
so this is literally the position `-@d[x](energy)` already used. Spec values are
read in the **site's** `Env`, so `R` and `phi` resolve as ordinary free symbols
(`buildScopeTree` binds `FormalParamASTNode` as `BindingKind::Other`). And the
result is materialised as ordinary AST, so `energy_polar` is thereafter
indistinguishable from a hand-written declaration: `torque` differentiates it
through the composite base `(R*phi)^2` via `differentiate`'s existing `Pow` chain
rule, and t497 dimension-checks a substituted body at its materialization site
(10 N/m × (5 m)² = 250 J, asserted).

**Substitution may introduce free symbols the operand never had, and that is the
feature.** `x` leaves, `R` and `phi` arrive, and the result's free set is exactly
the enclosing declaration's formal list. It stays safe because a spec value is
read in `Position::Value`: a bare symbolic-declaration name there is refused with
3-2B's existing reference-position message, which is the one way names could have
arrived *unintentionally* (formal capture). Reusing that diagnostic verbatim
rather than writing a second one is deliberate — the mistake is the same mistake.

**Simultaneous, single-pass (DG-3-E2).** The whole map is built before anything
is replaced, and `substituteSymbols` never walks a replacement it just installed.
So `[a = b, b = a]` is a swap (sequential rewriting would give `a - a`), key order
provably cannot matter — t499 asserts both spellings — and `[x = x + 1]` applied
to `x^2` is `(x + 1)^2` rather than a non-terminating rewrite. Termination is
structural: each input node is visited once, so no occurs-check is needed.

**Four rules the operator enforces, none of which live in the algebra.** A key
that binds nothing is an error listing the symbols actually present (DG-3-E3); a
key matching only a `Call` head gets its own message, because "not present" and
"present, but as a function" are different mistakes; a duplicate key is an error,
which generic shape validation *cannot* catch since the slot is `repeatable`
(that is what admits several keys at all); and no implicit simplification —
`@simplify` composes, the division of labour `@text` already observes.

**`substituteSymbols` is policy-free on purpose (DG-3-E4).** `@eval`'s signature
row already declares the identical parameter surface and differs only in its
result contract: `@eval` *is* `@substitute` plus numeric folding plus a
value-vs-expression result. So the substitution core landed in `symbolic_term` as
a public entry point taking a map — no occurrence check, no diagnostics, no error
channel, no simplification — with all six rules above in `symbolic_pass.cpp`.
`@eval` must be able to call it unchanged. `collectSymbols`/`collectCallNames`
are its inspection companions; `referencesSymbol` already existed but answers one
name at a time.

**No stage guard.** Unlike `@log` and the persistence operators the evaluation
has no observable effect, and unlike `@text[mode=units]` it needs no resolved
type, so it is correct in whichever stage reaches it. Declaration order is
likewise irrelevant (t500): reached through inlining, `env.subst` already holds
the caller's arguments, so a spec value is read with those substituted — which is
what the call means. A nested `@` in a spec value needs no case at all, because
the rewrite walk descends into `PARAMS` before evaluating the parent.

**The phase cost almost nothing structurally**, and that was verified rather than
assumed: the signature row already existed, the grammar already binds `'=' <expr>`
(so a spec value is a full BUCHAR expression and `<sym_op>` being a
`<primary_expr>` makes a nested operator free), and `algebraicResult()` meant
`materialize()`, `rootIsLegal()` and `astFromTerm()` were untouched. No lexer
terminal, no AST node, no `buchar_sem.json` rule, no pass-plan entry, no new
pass, no lowering op — therefore no `bucle gen` and no `bucle submit`.

**t455 changed meaning, not just its golden.** It is the ledger of operators still
awaiting evaluation, and its `s8` was a shape-only spelling
(`@substitute[x = a, y = b](f)`) that now evaluates. Since a key binding nothing
is refused, the shape-only form is no longer valid there; `s8` became
`@substitute[x = a, y = b](x + y)`, which binds symbols that occur and joins the
silently-eliminated group.

**Found on the way, not fixed (out of scope):** a `module <name>;` line in a
*program* (as opposed to a unit) segfaults the compiler. Reproduced at HEAD with
the pre-change binary on `module v;` + `print("hi");`, so it predates this phase
and is unrelated to the Symbolic VM.

**Files changed** — `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_term.hpp`,
`languages/buchar/sem/src/symbolic_term.cpp` (`substituteSymbols`,
`collectSymbols`, `collectCallNames`), `languages/buchar/sem/src/symbolic_pass.cpp`
(`symbolListText`, `readSubstitutions`, the `substitute` evaluator branch);
tests t496–t505 (new) and t455 (case + golden); language contract §7, AI guide,
`todo.md`, `done.md`.

**Generated files regenerated** — none, and none required (no canonical grammar,
AST, semantic-JSON or lowering input changed).

**Validated** — dev + stable presets build clean. BUCHAR harness 486/486
(476 + 10 new), no skips, dynamic == hardcoded for every case. PASCALLI sem,
BUBAS frontend + compile, and `validate_agent_docs.py` all green; no pre-existing
golden moved except t455, whose change is explained above. Every new golden was
hand-checked rather than accepted from `--write-golden`: `1/2*k*(R*phi)^2` and its
simplification `0.5*R^2*phi^2*k`, `torque` = `-R^2*k*phi`, the prompt's
`x + 1 + (x + 1)*y + y^2`, the `[a = b, b = a]` swap in both spellings, the
three-way rotation, `(x + 1)^2`, and t497's `250 [joule]`.

**Remaining risk** — low. The unused-key error (DG-3-E3) is the rule most likely
to be revisited for generated or parameterised code; it is one call site, so
relaxing it is a deletion. An expression substituted into a `Pow` exponent can
reach `differentiate`'s pre-existing "exponent must be a numeric constant" limit
by a new route — a known limit, not new behaviour.
