<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2W - symbolic expressions as arguments: closed by measurement, not by implementation

**Commit:** `99803541` (2026-08-06)

The phase asked whether a bare, unapplied `expr` name should become passable as
a call argument, and it was carried as *the one thing standing between the
current listing support and a genuinely reusable vector-calculus module*. The
measurement says the premise was wrong, so the phase closes with no compiler
change and the restriction stands.

**The capability the phase existed to unblock is already reachable.** A fully
generic two-parameter gradient — generic in the *function*, not merely in the
coordinates — is writable today, because the refusal is about the *reference*
form and not about arguments at all:

```buchar
expr grad(g, v) = @d[wrt = v](g);
grad(f(p, q, s), {p, q, s})     # {2*p, 2*q, 2*s}
```

Only the unapplied spelling `grad(f, v)` is blocked. Three phases in a row
(3-2P, 3-2V, 3-2X) scoped themselves expecting to need this gate and each
measured that they did not; this is the fourth, and it stops the re-derivation
by recording the applied form as an executable case rather than as a claim.

**The new argument, and the reason this is not merely a deferral.** The gain
from the unapplied form is *negative rather than small*, which had not been
stated before. A bare reference leaves the formals free under **their** declared
names, so `grad(f, v)` would require the caller to know `f`'s formal
**spelling**, where the applied form requires only its **arity** — a tighter
coupling, not a looser one. Its failure mode is `{0, 0, 0}` with no diagnostic
(`@d[wrt = r(p, q, s)](f)`, t554 section 6), not an error. The feature would buy
the weaker of the two available forms and a silent wrong answer with it.

**DG-3-W, resolved as (A).** The gate had been carried unnamed and jointly with
DG-5-J; it is named on resolution so the record has an identifier. (A) close and
re-home to `derive`; (B) admit reference position for call arguments plus a
name-collision check at the call site — rejected because a *non-colliding*
rename keeps the silent `{0, 0, 0}`, so the check does not cover the actual
failure mode; (C) an explicit call-site binding form — rejected because it costs
grammar, AST, and regeneration to deliver exactly what `f(x, y, z)` delivers.
Option analysis in `docs/languages/buchar/design_visions_and_plans.md`.

**DG-5-J is narrowed, not answered.** `derive` still has to define how an `expr`
parameter binds, but it does so for a *typed parameter with a known arity*,
which is a binding construct rather than a relaxation of `Position`. It no
longer inherits a question about bare references in ordinary calls. That
constraint is carried on the 3-3 queue entry.

**One documentation defect found and fixed.** The language contract stated that
"a symbolic expression may be passed only as the whole operand of an operator,
never as a call argument". That is false as written — the new case is a
counterexample — and it is very likely what made the phase look blocking. The
passage now separates the reference form from the argument position.

**Files changed**

- `tests/buchar/cases/compile/t573_symbolic_expr_argument_applied/` — new case
  (`main.bu`, `expected.stdout.txt`)
- `docs/languages/buchar/language_contract.md` — corrected the false claim
- `docs/languages/buchar/design_visions_and_plans.md` — DG-3-W option analysis
- `docs/todo.md` — 3-2W removed from the 3-2 queue entry and its gate line;
  DG-5-J row narrowed to 3-3; the unapplied-argument constraint carried onto 3-3
- `docs/references/phases/buchar-3-2.md` — 3-2W section and header list removed
- `docs/done.md` — this entry

**Generated files regenerated** — none. Sem-only analysis with no compiler
change: no grammar, AST, JSON, lowering op, or manifest record was touched, so
no `bucle gen` / `submit` and no reconfigure.

**Validated**

- `python tests/harness/test.py update buchar compile --case t573_... --write-missing` — OK, parity-gated
- BUCHAR compile suite under `--strategy parity` — see the run recorded below
- `python tests/docs/validate_agent_docs.py` — green

**Remaining risk** — none material. The one judgement carried forward is that an
unapplied symbolic argument is a real need deferred to `derive` rather than a
capability denied; if 3-3 is descoped or dropped, the need returns unowned, and
DG-3-W option (B) or (C) would have to be reopened on its own merits.
