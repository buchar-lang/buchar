<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-5 - compile-time strings in the Symbolic VM

**Commit:** pending (2026-09-05)

A consolidation, and the smallest one the phase admitted. Compile-time strings
already worked at three privileged sites; they simply did not exist as terms, so
a string could not be bound to a name, be an `expr` body, be a listing element,
or be materialised. One `TermKind` closed all of it.

**DG-3-Z resolved as option (a): an inert `Str` atom, `+` folded eagerly.** The
alternatives were rejected on the commutativity hazard and on cost. `Add` is
n-ary and unordered, and concatenation is not, so a deferred concatenation
riding on the arithmetic algebra could canonicalise `"Hello, " + name` into
`name + "Hello, "` - a silent wrong answer - while giving it its own ordered
kind would charge every arithmetic site and the whole polynomial layer a refusal
for a capability no consumer wants. A string as a listing of character codes was
rejected because it makes `@part` sort-changing and stops a string being an atom
`@log` can render. The stated cost of (a): a string expression over an unbound
formal cannot be built, only evaluated once the formal is bound. Full reasoning
in `design_visions_and_plans.md`.

**The `Count_` discipline did exactly what DG-3-Y built it for.** Adding the
enumerator broke the build at `visitTerm`, and routing it there broke twenty-two
visitors across six files until each stated its rule. Two of those rules were
load-bearing rather than ceremonial: `canonicalKey` gives `Str` its own prefix,
so a string and a symbol of the same spelling cannot share a key; and
`toPolyImpl` returns `atomPoly` rather than falling through to an EMPTY
polynomial, which means zero - so `"a" * x` would have simplified to `0` instead
of being refused.

**`Sort` had to separate two questions it had not yet needed to.** `Sort::String`
is not an algebraic operand but *is* materialisable, and a listing is neither -
so admissibility as a summand and compilability into ordinary AST came apart for
the first time. `ResultRule::AlgebraicExpression` accordingly admits
`StringLiteralASTNode`, as it already admitted four listing shapes; the rule
decides which nodes are a legal ordinary-value root, and `Sort` decides
algebraicity.

**`readCompileTimeText` retired, and its goldens did not move.** The parallel
evaluator is now `termFromAst` plus "what came back must be text". Its exact
wording is preserved by carrying the asking operator on `Env::textSite` - one
rule, said two ways, the split `requireAlgebraic` already makes - so t481's and
t619's pinned messages are byte-identical. The three sites gained the algebra
for free: a slot now accepts anything foldable, so
`@save[file = "m_" + run + ".buex"]` works where only a literal did before.

**`let banner: string = <computed>;` was compiling, and was not the feature.**
Measured on the Dev tree before the change: `expr banner = "model_" + 3 +
".buex";` reached the back end as written and emitted two
`bucle_string_view_concat` calls plus an int-to-string conversion, run on every
execution. It produced the right characters, which is why it was never noticed.
The fold now happens in the pass, and the emitted IR carries one literal and
zero concatenations. The applied spelling `labelled(1)` did not merely lower
badly - `inferSymbolicBodyType` has no rule for a string body, so it did not
compile at all - and both spellings route through one
`foldCompileTimeStringReference`, because a fold catching only one would
reintroduce the split `expandBareSymbolicReference` exists to close.

**`@slice[chars = a..b]`, and why not `@slice[a..b]`.** A parameter key is a
single identifier terminal, so a bare range does not parse - the third time this
constraint has been met, after `@part[1]` and DG-3-K. Both earlier answers moved
the value into an operand; unavailable here, because `..` is not an expression
operator and `@slice(s, a, b)` would state the bounds with nothing saying whether
the upper one is included. It has to be said: the range is **closed** per DG-5-W,
so `0..2` is three characters. `at` was the first choice and is a BUCHAR keyword.

**Operator surface: extension, not addition.** `@length` and `@part` were widened
over the new sort rather than duplicated - a string's characters are elements in
the only sense `@length` ever meant. `@part` yields a one-character *string*, not
a code, which keeps the sort closed under selection so slices, parts and joins
compose. `@split`, `@join`, `@format` and the case operators were left out of
scope; `@replace` stays term rewriting, untouched.

**The hygiene boundary is grammatical, not merely absent.** No `@symbol`, no
`@name`, no `@eval`, and a binding key never reaches inside text spelling the
same name - `@substitute[x = 5]("x" + 1)` is `"x1"`.

**Files changed** - `symbolic_term.hpp` (the kind, the sort, `makeStr`/`isStr`,
`Count_` 8 to 9), `symbolic_term.cpp`, `symbolic_pass.cpp`, `symbolic_ops.cpp`,
`symbolic_integral.cpp`, `symbolic_match.cpp`, `symbolic_poly.cpp`,
`symbolic_rewrite.cpp`; `language_contract.md` and `language_ai_guide.md`;
`todo.md`, `done.md`, `design_visions_and_plans.md`; `buchar-3-5.md` deleted
(contract step 6). Six new cases, t1002 to t1007.

**Generated files regenerated** - none. The operator table needs no
regeneration by design, and no canonical grammar, AST or JSON input changed.
`out/generated/` was regenerated for all three languages before the first Dev
build of the phase, per the stale-tree rule.

**Validated** - Dev preset builds clean. BUCHAR compile parity 986 passed, 0
failed, against a 980-case pre-change hardcoded baseline. Goldens for all six
new cases written through `test.py update --case`, which is parity-gated.
PASCALLI compile parity 102, BUBAS frontend 15 and BUBAS compile 17, all
passing, as cross-language insurance. `validate_agent_docs.py` and `git diff --check` clean.
Every snippet added to `language_ai_guide.md` was executed and matches its
trailing comment; every error snippet in it was confirmed to fire.

**Remaining risk** - Two defects were found in this phase's own work by probing
rather than by the suite, which is the honest measure of how much the tests
cover: a listing *of* strings first took the arithmetic-refusal branch, and
`@part` on a string reported "the listing has 1 element(s)". Both are fixed and
covered, but the class - a sort that is right at the root and wrong one level
in - is not exhaustively swept. `@length(true)` is 4, a stated consequence of
representing a boolean literal by its text, which is what the three text sites
already relied on; BUCHAR has no boolean term sort and this phase did not add
one. `renderLatex` emits `\text{...}` verbatim and does not escape LaTeX
specials. A string is not yet a `derive` output, which the specification listed
among the wants; nothing blocks it, but no case exercises it. `expr L = {1, 2};
let xs: list[int] = L;` still fails for numbers and strings alike - a
pre-existing limitation of bare `expr` listing references, unchanged and
unrelated.
