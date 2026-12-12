<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2P - compile-time listings: `{...}`, `@table`, `@sum`, `@product`, `@part`, `@length`

**Commit:** `2d554e11` (2026-08-04)

Landed at the scope the developer selected: the substrate plus the five
operators, stage (i) containment, and deliberately no `@d`-over-a-listing and no
`@solve`-over-listings (both carried to 3-2V). Three gates were resolved before
any edit, and three defects were found by running the result rather than by
reading it.

**DG-3-O — what it is called. Resolved: not a type at all.** The requirement was
that a compile-time listing must not be interchangeable with the runtime
`list[T]`. Naming it something else would have made that a convention; making it
a `TermKind` makes it structural — a listing is a *shape of `expr`*, it never
enters the runtime type grammar, and there is consequently nothing to confuse it
with. `derive` will spell it `expr` exactly as it spells a scalar, which is what
lets an arity-polymorphic symbolic procedure exist without an arity-polymorphic
type. The user-visible word is **listing**; `table` was rejected because BUCHAR's
`set[T]` is literally a hash table, and `sequence` because `SequenceItemASTNode`
is the AST spine of every comma-separated list in the grammar.

**DG-3-P — operator or constructor. Resolved: the idea is right about the term
algebra and wrong about the grammar.** The proposal was a lowest-precedence
binary operator lining two subexpressions into a listing. Its *internal* claim
was adopted in full: `Listing` is one more n-ary node beside `Add`/`Mul`/`Pow`/
`Call`, and every generic mechanism gains one switch case. Its *grammatical*
claim was refused, and the reason is not the grammar edit: a new level below
`<expr_tail>` would make `f(a ⋄ b)` (one listing argument) and `f(a, b)` (two
arguments) two spellings that look interchangeable and are not, in a language
where the comma already separates in five constructs. The obvious spelling was
unavailable for that same reason — `,` is taken and the grammar is LL(1) — so any
operator spelling would have been unfamiliar notation for an idea whose entire
appeal was familiarity. One objection was checked and found **not** real, and is
recorded so it is not raised again: `@` operators are self-delimiting
parenthesised primaries, so a new precedence level cannot disturb them.

Spelled `{a, b, c}`, not `[a, b, c]`. The bracket form was free (it already
parses as `ArrayLiteralASTNode`, zero lexer cost) and was rejected on the stated
requirement: it is the runtime array literal, so one surface would have meant two
things distinguished only by whether the VM happened to be looking. `{` and `}`
were verified absent from the entire BUCHAR terminal set, and
`terminal_catalog.cpp` already canonicalised them to `LBRACE`/`RBRACE` — the
braces were anticipated.

**DG-3-I — resolved as stage (i), with stage (ii) explicitly unblocked.** A
listing is legal inside the VM and nowhere else. `astFromTerm` returns null for
one and `materialize` turns that into a positioned error, so "no symbolic node
reaches BIR" cannot be broken by accident. Whole-listing materialisation is
3-2V(c), and nothing built here blocks it — that was checked as it was built.

**Three defects found by running it, none of which reading would have caught.**

*The first is the one that mattered.* Composition did not work at all. The
rewrite walk evaluates children before parents, so in
`@length(@table[i = 0..2](i))` the inner operator was materialised while the only
consumer that could accept its listing had not run yet — every composition was
rejected, and `@table` could produce a value nothing was allowed to read. The fix
is one threaded bool: a listing standing *in another operator's operand* is not
escaping, it is being passed, so it is left standing and the parent picks it up
through `termFromAst` → `evaluateToTerm`. The fact had to be threaded rather than
tested locally, because the immediate parent of a nested `@` node is a
`SequenceItemASTNode`, not the operator — the same reason `enclosingDecl` is
threaded.

*The second:* `@table`, `@sum` and `@product` **bind** their index, so the walk
must not descend into their operand at all. `@table[i = 0..2](@part(F, i))`
reported `i` as a non-constant, because the inner `@part` was evaluated against
an unbound index before the binder ever ran. Scoped to those three by name: for
every other operator the child-first order is what makes nesting compose.

*The third was a silent wrong answer.* `let bad: float = {1., 2.};` compiled
clean and printed `0` — the node reached lowering as an unhandled expression and
the declaration kept its zero value. That is 3-2T's shape arriving by a different
route. The check could not be a semantic hook: the rule is "is this inside
something that consumes listings", AST nodes carry no parent pointer, and the
only place both enclosing facts exist is the VM walk. It lives there.

**Two roadmap predictions that did not hold.** The compiler does **not**
enumerate `TermKind` switches — no `-W` flags reach the build at all — so all
eighteen sites were found and fixed by hand, and three of them
(`rewriteBottomUp`, `applyRules`, `toPolyImpl`) fell through to a *silently
wrong* default rather than to a decline: the first two would have discarded
rewritten children, and the third returns an empty `Poly`, which means zero. The
note under 3-2U that "a new kind is a compile error" should be read as an
intention, not a mechanism. Separately, `@table` needed a **repeatable** index
slot, which the roadmap did not anticipate: nesting `@table` inside `@table`
cannot express a Jacobian, because the inner operator is reached while the outer
index is unbound — one operator with several indices builds the nested value
directly and never creates the intermediate that could not exist.

**`@length` in an array extent works with no grammar change**, which was the
headline claim of the refinement and was verified on four independent points
before a line was written: `<sym_op>` is a `<primary_expr>` alternative, extents
are read with `<primary_expr>`, `symbolic-eliminate` runs before `build-scopes`,
and an integral value materialises as `3` rather than `3.`. One inherited
assumption turned out to be wrong in the *helpful* direction: the grammar comment
says an array extent is "the maximum zero-based index, not the element count",
and it is not — `array[int, 3]` holds three elements, verified by running one. So
`array[float, @length(F)]` has no off-by-one. The stale comment was left alone as
unrelated.

## Follow-up landed in the same change: `r[i]` — selecting from a listing argument

Requested immediately after the phase, and it exposed a limitation the phase had
shipped without noticing. The proposal was subscript notation as a cheaper
spelling of `@part`, to avoid boilerplate in

```buchar
expr potential_energy(r) = g * @part(r, 3);
```

**That line does not work, and could not.** `@part(...)` is a `SymbolicASTNode`,
so the rewrite walk evaluates it where it stands — inside an `expr` body, that is
at *declaration* time, when the formals are still free symbols. `r` is not a
listing there and never will be. So the boilerplate the request wanted to remove
was not merely verbose, it was non-functional, and the phase as shipped had **no
way at all** to write a symbolic procedure over a vector argument. That is the
motivating use case for the whole listing substrate, so this was a gap rather
than a refinement.

**A subscript fixes it for a structural reason, not a cosmetic one.** It is an
ordinary node the walk does not evaluate, so the body is left alone until a
reference inlines it — and `inlineDeclaration` binds the formals *before*
re-reading the body, so by the time the subscript is read `r` IS the listing that
was passed. The surface is therefore **not sugar for `@part`**: it resolves at a
different time, and the different time is the entire value. Recorded in the
contract in those terms, because a reader who assumes they are interchangeable
will write the broken line.

Cost was one arm in `termFromAst` — genuinely surgical, as predicted. No grammar,
no lexer, no AST, no new terminal, no regeneration: `SubscriptASTNode` already
parses and was previously rejected by the catch-all "cannot appear inside a
symbolic expression". Indices apply left to right, so `u[1][0]` and `u[1, 0]`
both mean `@part(u, 1, 0)`.

One diagnostic had to be reworded on contact. A formal and a runtime variable are
deliberately indistinguishable inside a symbolic expression — both are plain
symbols — so the first wording ("a formal is only bound when applied") was simply
wrong for `@d[x](f(a[0]))` where `a` is a runtime array. The message now names
both routes instead of asserting which one applies. Runtime array indexing
outside a symbolic operand is untouched, verified by running one.

Tests t552 (the vector-argument pattern, nesting, composition with `@d`) and t553
(the four refusals).

## Second follow-up: `@d[wrt = ...]`, the gradient, and templates

Prompted by a natural gradient construction that did not compile:

```buchar
expr grad_f(x, y, z) = @table[i = 0..2](@d[r(x, y, z)[i]](f));
```

It is a **parse** error. `@d`'s variable is a parameter KEY, and a key is a
single identifier terminal, so an expression cannot stand there — the same
constraint DG-3-K hit with `@replace[sin(A) = A]` and 3-2P hit with `@part[1]`,
now for the third time. Two things were checked before designing anything:
`@d[wrt = <expr>]` **already parses** (only the signature table refused it), and
`@d[r](f)` silently yields `0`, which rules out overloading the bare-name slot to
mean "a listing of variables" — that would change the meaning of a valid program
in silence.

**`wrt` is a named slot, and a listing value makes it the gradient.** Deciding on
the VALUE rather than on a second parameter is what lets one surface serve both,
and it subsumes 3-2V(a). The positional slot is untouched, so `@d[x = a]` stays
rejected (t451 unmoved).

**The real work was evaluation time, not surface.** An `expr` body is a
**template**: never lowered, only instantiated. The rewrite walk evaluates `@`
operators where they stand, at *declaration* time — which is right for
`expr force(xx) = @simplify(@d[xx](energy));`, because `@d[xx]` differentiates by
the NAME `xx` and must run while `xx` is free. Defer that and the reference binds
`xx` first, leaving `@d[xx]` to differentiate by a symbol no longer present. But
`@d[wrt = v]` needs `v`'s VALUE, and at declaration time `v` is a lone free
symbol — so

```buchar
expr grad_of_f(v) = @d[wrt = v](f);
grad_of_f({x, y, z})            # printed 0
```

differentiated by a variable named `v` and returned **0, silently**. That is the
3-2T class of defect, and it was found by running the thing rather than by
reading it. The two cases want *opposite* evaluation times, and the fix is the
predicate that separates them: an operator whose `wrt` is an **unbound formal of
the enclosing template** is postponed to instantiation.

**A first attempt at deferral was built and thrown away**, which is worth
recording because the discarded design looked more general. It deferred any
operator whose parameter values mentioned a formal, decided by scanning the AST.
Two things killed it: it deferred cases that evaluate correctly and better
eagerly (`@d[wrt = r(x,y,z)]` inside a body where `r` is built from that body's
own formals), and a deferred `@table` left its index `i` standing in the AST,
where name resolution reported `unknown identifier 'i'`. The narrow predicate has
neither problem because it fires only where the eager answer is *wrong*.

**The listing-as-`expr`-body gap, found on the way, is fixed differently.**
`expr g(x) = @table[i = 0..2](i * x);` was rejected while the identical
`{0, x, 2*x}` literal was accepted. A body must persist as AST for later
instantiation, so unlike the operand case it cannot be left standing — it
**materialises back into the `{...}` surface**. Containment is preserved by the
literal's own rule (a `ListingLiteralASTNode` is legal only in a symbolic operand
or an `expr` body), so this does not open stage (ii): no runtime aggregate is
produced, and no element type or `tuple`/`array`/`dynarray` choice is implied.
Two contexts, two mechanisms, one rule about where a listing may be.

**What this delivers and what it does not.** A gradient declaration is now
dimension-free — `expr grad3(v) = @d[wrt = v](f);` used at any arity, the same
late binding `expr` already performs for physical dimensions applied to *count*.
A fully generic `grad(f, v)` taking the **function** as an argument remains out of
reach, and deliberately so: a symbolic expression may be passed only as the whole
operand of an operator, never as a call argument, because splicing a body into a
surrounding expression would let its formals be captured silently. Lifting that
is `derive` (3-3), and it is a gate rather than an omission. Recorded as 3-2W.

One rule users will meet: a bare reference leaves formals free under *their*
declared names, so `@d[wrt = r(p,q,s)](f)` is `{0, 0, 0}` — correct, since `f` has
no `p` — while `@d[wrt = r(p,q,s)](f(p,q,s))` is `{2p, 2q, 2s}`. Documented in
both the contract and the guide rather than left to be discovered.

Marked nodes keep the "no `@` node reaches semantic analysis" backstop an
assertion: a deferred survivor carries `deferred = "true"` and is skipped by
name, so an *unmarked* node arriving there is still the internal defect it always
was. That cost one scalar AST field and therefore a regeneration.

Tests t554 (computed scalar variable, gradient, dimension-free declaration,
composition, renamed coordinates, listing-valued body) and t555 (the four
refusals).

**Files changed** — `languages/buchar/grammar/modules/buchar_expressions.bgsyn`
(listing literal + `<listing_literal_rest>`);
`languages/buchar/ast/buchar_ast.json` (`ListingLiteralASTNode`);
`sem/include/.../symbolic_term.hpp` (`TermKind::Listing`, `makeListing`,
`isListing`, `containsListing`); `sem/src/symbolic_term.cpp`,
`symbolic_rewrite.cpp`, `symbolic_poly.cpp`, `symbolic_match.cpp`,
`symbolic_integral.cpp` (18 switch sites); `sem/src/symbolic_ops.cpp` (5 listing rows + the `wrt` slot on `@d`);
`languages/buchar/ast/buchar_ast.json` also gains `SymbolicASTNode.deferred`;
`sem/src/json_hooks.cpp` (the marked-survivor exception in the backstop);
`sem/src/symbolic_pass.cpp` (index-range helpers, 5 evaluator arms,
`insideSymbolicOperand` threaded through `rewrite`/`evaluate`/`materialize`, the
listing-literal check, the `termFromAst` listing and subscript arms, the
`astFromTerm` listing materialisation, the `wrt` arm, the template deferral);
tests t546-t555 new, t195/t196/t214/t219/t220/t221 refreshed for token renumbering;
`language_contract.md`, `language_ai_guide.md`, `todo.md`, `done.md`.

**Generated files regenerated** — `bucle gen --language buchar` +
`submit --what all` (59 files). The lexer and parser genuinely changed this time
(two new terminals, one new rule, one new AST node), unlike the sem-only phases
before it. Idempotence (2 cycles) and Dev/Stable equivalence verified.

**Validated** — BUCHAR compile 536/536 under `--strategy parity` (hardcoded and
dynamic); BUCHAR frontend 2/2, PASCALLI compile 91/91, BUBAS compile 15/15, all
parity; both release presets rebuilt clean with no warnings; regeneration
idempotent and Dev/Stable equivalent; `validate_agent_docs.py` OK.

**Remaining risk** — adding `{`/`}` renumbered the token table, which is why six
error goldens moved; any future terminal will move them again, and those six are
the only cases that pin an `id=NNNN`. The `kMaxListingElements` cap of 4096 is a
compile-time resource guard rather than a correctness bound, and it is the first
one this VM has needed — an operator whose output size is set by a *parameter* is
a new shape here. Index values are accumulated as `lower + k*step` rather than by
repeated addition, so a non-integer step does not drift, but the values do land
in the emitted expression as doubles. A listing left standing inside a *deferred*
`@text[mode = units]` operand would reach the typed stage; that combination is
not reachable today, because a plain `@text` materialises in stage 1, but it is
the one path on which the two deferral mechanisms could interact. `@d` and
`@integrate` decline a listing rather than distributing, by design — 3-2V(a) is
where that is reconsidered.
