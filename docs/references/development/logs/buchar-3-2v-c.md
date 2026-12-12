<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2V(c) - DG-3-I stage (ii): materialising a whole listing

**Commit:** `50a986e5` (2026-08-04)

The last consumer 3-2P left out. A listing has no runtime type of its own, so
materialising one means choosing a shape — and the roadmap's three open
decisions (element type, the bare-context default, nesting) all turned out to be
answerable from evidence rather than by fiat, once the right evidence was
gathered by running the compiler instead of reading it.

**Two claims in the original entry were stale before work started.**
`astFromTerm` no longer returned null for a listing — 3-2P's `expr`-body arm
already built a `ListingLiteralASTNode` — so there was no `return nullptr` to
replace. And there were **three** refusal sites, not one: `materialize()` for an
operator result, the walk's containment check for a written literal, and
dimension inference in `json_hooks.cpp` for a listing-valued `expr` reference.
The third was not anticipated at all.

**DG-3-R - how the target is chosen. Resolved: from declared type SYNTAX, with
nested `list` as the default.** The VM runs at `symbolic-eliminate`, before
`build-scopes` and `resolve_types`, so it cannot see a declared *type* — but the
declaration's TYPE **node** is right there, a sibling of VALUE, and it is
enough. The walk classifies it and threads the result into the VALUE subtree.

**The default is a nested `list`, and the developer's counter-example is what
settled it.** The first recommendation here was `array`, argued from "the VM
built the listing, so it knows its shape exactly". That was true about the shape
and wrong about the conclusion — a listing may be **ragged**:

```buchar
expr diagonal_mischmasch(a) = {{a}, {a + 1, a + 2}, {a + 3, a + 4, a + 5}};
```

Rows of length 1, 2, 3. No `array[T, n, m]` holds it; knowing the shape exactly
is precisely what reveals that it is not rectangular. Nested `list` is the only
target general enough to be a default, and re-shaping afterwards is the
programmer's explicit step through the existing conversion constructors
(t389-t401), since BUCHAR has no implicit conversion between collections.

**Routing surface 3 through the VM is what kept the phase sem-only.** Rewriting
`F(a)` at `symbolic-eliminate` removes the call before dimension inference or
`lower_symbolic_call` ever sees it. The alternative — teaching
`lower_symbolic_call` to build an aggregate — would have been a Tier-C lowering
change with the LA5 three-site rule and regeneration behind it. Net cost:
**no `json_hooks.cpp` change, no `lower_ops.cpp` change, no generated product.**

**The price of that route, and the measurement that set it.** `inlineDeclaration`
substitutes *terms*, so a formal occurring n times reproduces its argument n
times. `lower_symbolic_call` instead substitutes a value lowered **once** — and
that is not a reading of the code, it was measured: `expr G(x) = x*x + x;` with
`G(bump())` prints `6` and calls `bump()` exactly **once**, though `x` occurs
three times. A term-substituting route would have called it three times and
changed observable behaviour in silence. So a listing-valued `expr` call admits
only a variable or a numeric literal as an argument, which preserves the
guarantee by construction. The rule lives in **one predicate**
(`callArgumentsAreHoistFree`) because 3-2R's statement splicing is exactly what
lifts it, and that is recorded against 3-2R rather than left as folklore.

**A live segfault was found on the way, and avoided rather than fixed.**
`var o: list[list[int]] = [[1, 2], [3, 4, 5]];` compiles clean and **segfaults**:
the list propagate helper does not recurse into inner literals, where the tuple
helper does, so an inner `ArrayLiteralASTNode` with null `resolvedType` is
validated vacuously and constructed from garbage. Materialising through
`ListConstructorASTNode` — `list[list[int]](list[int](1,2), list[int](3,4,5))`,
verified correct — never touches that path, so the defect does not block this
phase. Recorded as **BUCHAR/1-10** with its other face,
`let bad: float = [1., 2.];` printing `0`, because it is user-reachable in three
lines and has a blast radius across the whole suite that belongs in its own
phase.

**Two things found by running it that reading would not have caught.**

*Nested literals were converted too early.* The walk is child-first, so the inner
`{1, 2}` of `{{1, 2}, {3, 4}}` became an array literal before the outer listing
had been read as a term, and the outer read then failed on a node that was no
longer a listing. Fixed by one more threaded bool — the immediate parent of a
nested listing is a `SequenceItemASTNode`, so it cannot be tested locally, the
same reason `insideSymbolicOperand` is threaded.

*A `float` slot rejected its own contents.* `array[float, 3] = @table[i = 0..2](i)`
produced integral terms, which render as `0` with no `.`, which the
int-versus-real rule downstream types as INTEGER. 3-2T's `realLiterals` already
existed for a different reason and was reused: a declared leaf type now forces
real lexemes.

**One regression was introduced and caught by the suite.** Bundling the walk's
four threaded parameters into a `WalkContext` — justified on its own merits,
since this phase added a fifth and every prior phase had churned the signature —
silently changed `statementSlot` to consult the child's `topLevelChain` instead
of the current node's. Nine `@log`/`@save`/`@snapshot` cases failed immediately.
Worth recording as the cost of the refactor being real but bounded: the suite
found it in one run.

**Files changed:** `languages/buchar/sem/src/symbolic_pass.cpp` (only),
`docs/languages/buchar/language_contract.md`,
`docs/languages/buchar/overview/language_ai_guide.md`, `docs/todo.md`,
t551 (comment plus golden, wording changed), and new t558/t559.

**Generated files regenerated:** none — no grammar, AST JSON, lowering op or
generator input was touched.

**Validated:** 540/540 BUCHAR compile cases under `--strategy parity` (full
hardcoded/dynamic equivalence), clean `clang-cl-release (buchar/dev)` build with
no new warnings, `tests/docs/validate_agent_docs.py` OK.

**Remaining risk:** the argument restriction may refuse cases that are in fact
safe (a pure builtin such as `sin(a)`), because telling a builtin from a user
`def` at `symbolic-eliminate` time needs information the VM's scope tree does not
carry. A nested `tuple` inside a `tuple` drops to the array-literal form, since
the element type is not readable from the outer `TupleTypeASTNode`. Assignment,
call-argument and `return` positions are out of syntactic reach and keep the
previous diagnostic. And the pre-existing leaf-count-not-shape tolerance is
inherited unchanged: `var a: array[float, 4] = [[1., 2.], [3., 4.]];` still
compiles.
