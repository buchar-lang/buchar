<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-12 - documentation contracts: AI-guide authoring, work tracking, and the BUCHAR guide rewrite

**Commit:** `5130ad2c` (2026-08-06)

Two contracts on one branch. Part A is the AI-guide authoring contract and the
BUCHAR guide rewrite. Part B restructures the work-tracking documents.

## Part B - work tracking

`docs/todo.md` had reached **1765 lines** while being mandatory reading before
any code change, so every line was charged to every session. The stated
hypothesis was that completed-phase wrap-ups caused it. Measurement said
otherwise: lines strictly inside a `DONE`/`RESOLVED`-marked bullet or heading
came to **92, about 5%**. The real driver was that `todo.md` carried full phase
*specifications* — one domain, `BUCHAR-3`, was **657 lines, 37% of the file**.
Removing stale entries alone would have left 1673 lines and the file would have
regrown from specification depth.

Result: **1765 → 365 lines (-79%)**, with nothing technical discarded.

Four documents now answer one question each, split by read cost. `todo.md` is
read every session, so it holds capped queue entries only; `done.md` is searched
for a named phase and never read whole, so its 16007 lines are free.
`docs/references/phases/<part>-<code>.md` holds a specification on demand;
`docs/references/development/phase_index.md` answers which codes are taken.

**The phase index is generated, not written.** Git is the authority because a
phase *is* its commit: the last 60 commit subjects follow `PART/CODE:` without
exception, while **230 of 310** `done.md` headings do not follow any single
convention. The hand-maintained alternative was rejected on measured evidence —
**44 of the 179** `done.md` entries carrying a **Commit** field still read
`pending` for work committed long ago. The generator repairs each of those
silently by preferring the commit it finds, which is the property a third
hand-written copy could not have.

DT3 is the rule that took the most care. Three different things accumulate
around a landed phase and only one is disposable: a phase recap (delete —
`done.md` owns it), a resolved decision gate (move to the owning design
document), and a **carried-forward finding**, which is a live constraint wearing
the clothes of closed work. The last is the expensive mistake: "move all
finished phases away", applied literally, would have deleted the standing
constraints that bind open work — that a goal ranks candidates rather than
selecting rewrites, that an operator whose output shape is its product must
impose that shape itself, that adding a builtin needs three core sites. Those
were rewritten as constraints on the open phases they bind, under
*Standing constraints* in `docs/references/phases/buchar-3-2.md`.

Two corrections found on the way, both in the agent policy itself: the
`<codebasepart>` enumeration omitted **BUCHAR**, although every BUCHAR phase
branch and commit uses it; and the branch-naming rule never named the commit
subject form the index depends on. Both are fixed in `AGENTS.md`/`CLAUDE.md`.

**Phase-identity metadata was then exempted from DT5 and repaired.** The first
cut treated every existing entry as immutable, which left the log accurate but
unaddressable: **44** entries said `pending` for committed work, **130** carried
no **Commit** line at all, and only **80 of 310** headings named a phase code.
The distinction that resolves it is that a heading code, a commit hash, and a
commit date are *addressing* — they say which commit an entry describes — while
the body is the record. Git is the authority on the first; nothing is on the
second.

`tests/docs/sync_done_metadata.py` performs that repair. It never reads an entry
body, so DT5's immutability is enforced by construction rather than by care, and
it matches an entry only when its code resolves to exactly one commit.

| | Before | After |
|---|---|---|
| `pending` commits | 44 | 19 |
| Entries with no **Commit** line | 130 | 112 |
| Headings naming a phase code | 80 | 123 |

The 205 entries left alone are genuinely unmatchable — a heading naming no code
(`Fast AI booting documentation revision`), or a code no commit subject carries.
Verified mechanically after the run: **zero non-metadata lines changed**, entry
count 310 → 310, and record order preserved.

Two findings came out of the repair. Registering a code's first token as an
alias recovered `3-2E1` and `1-4B`, whose commit subjects carry a
`follow-up` qualifier the heading omits — but writing that qualified code *into*
the heading broke the heading's own grammar, so the tool keeps the heading's
one-token spelling and repairs only the part prefix. And the tool is idempotent:
a second run reports zero repairs, which is what makes it safe to wire into the
validator.

DT6 is checked only over the newest 10 `done.md` headings; the unbroken
conforming run is now 15. Because the log is prepend-only the window walks
forward by itself.

## Part A - AI-guide authoring

The BUCHAR guide had drifted to **39% prose** against 19% for
PASCALLI and 20% for BUBAS, and carried all the leakage — phase archaeology,
design rationale, implementation internals, roadmap sentences — while the other
two guides measured clean on every check added here. Nothing verified the
guides, so each phase's author annotated BUCHAR's with that phase's story.

The rewrite also closed a defect that had been recorded twice and fixed
neither time: **36 declarations spelled `let <name> = <expr>;`**, which does not
parse — `let_decl_tail` forks on `:` or `:=`, so the bare `=` is a parse error.
BUCHAR/3-2X recorded nine of them as out-of-scope prose cleanup. The count is
now **zero**, verified against the whole guide, so the AG6 grammar-truth rule
landed with the file already conforming rather than as an aspiration.

**Contract.** `docs/references/development/language_ai_guide_authoring.md`
states AG1-AG8 for every BUCLE language: offline self-containment, snippet-first
with a prose ceiling, present tense, no roadmap, no rationale or internals,
grammar truth, fixed skeleton, expected output as snippet comments. It also
names the three sibling documents that own what the guide must not carry.

**Enforcement.** LA7 in `AGENTS.md` / `CLAUDE.md`, and mechanical checks in
`tests/docs/validate_agent_docs.py`: phase and decision-gate code patterns,
roadmap phrases, and the 25% prose ratio. Checks run against prose only —
fenced blocks and inline code spans are stripped first — so quoting a
diagnostic the compiler emits stays legal while the same words in a sentence do
not. The `out of scope` rule is a narrowed regex after a value *going out of
scope* proved a legitimate lifetime phrase.

**Rewrite.** Prose 605 -> 292 lines (39% -> 22%); snippets retained and grown
624 -> 804 lines, four missing feature areas added. Total 1518 -> 1327.

**Grammar-truth defects fixed**, all of the class UPDATE-12 identified. The 36
`let <name> = <expr>;` declarations that do not parse are annotated or `:=`. The
`Range` section taught `for index in 1 ..< 6`, and `..<` is not a terminal —
`buchar_expressions.bgsyn` says so in as many words — so the section is gone and
the `..` closed-bound rule moved into `Principles and rules`. `Keywords` listed
`expression` and `order`, neither a lexer spelling; both removed. Two keywords
were filed under the wrong heading in opposite directions: `expr` sat under
types, where it can never appear, and is now a declaration keyword beside `let`
and `var`; `record` sat under declarations and is a type.

**Coverage gaps closed against the harness.** A scan of the compile cases found
four implemented features the guide never mentioned, and one claim in it that
was false. `with a := 5; b := a + 1:` block scopes (t418, t419), `for v at i, j
in m:` indexed iteration (t354), `for x in xs where p:` filtering (t350), and
`for ref x in xs:` mutating iteration (t361) are all executable and now have
sections. The `ref[T]` type with `ref <lvalue>` (t368), the `ref`/`own`
parameter modes (t376, t386), and the explicit collection-conversion
constructors (t389-t399) were likewise absent. The false claim was this phase's
own: the `for`-header comment in `buchar_statements.bgsyn` still says `at`,
`where` and `ref` are parsed-and-ignored pending later phases, and the guide was
edited to match it. The harness proves that comment stale. **The grammar comment
is the defect that remains**; the guide now follows the cases.

**Symbolic section reduced to examples plus bullets.** Every operator subsection
is a snippet of uses with the result in a trailing comment, followed by short
bullets for behaviour a snippet cannot show. It carries 98 bullet lines and 3
paragraph lines; the paragraphs it replaced ran 6-10 lines each. Unsolicited
instruction ("Copy this shape rather than inventing one") is gone.

**AG9 added after review: show the likely mistake, do not describe it.** A form
a reader would plausibly write, carrying the rejection as a trailing comment,
beats the paragraph that describes the restriction — the worked example is the
fixed-capacity string, where

```buchar
var short: string[3] = "123456789";   # error: exceeds capacity 3
```

replaces three lines of prose about capacity checking, and does it at the exact
spelling that provokes the diagnostic. The guide now carries 42 such lines, 40
of them in the symbolic section. Two limits are stated in the contract: the
rejected form must be one a reader would plausibly write, and the comment says
what the compiler reports, not why the rule exists. AG9 and AG2 pull together,
since a demonstrated error is a snippet line rather than a prose line.

The earlier reading of the same instruction — strip every error demonstration —
was wrong and is reversed here. What was actually unwanted was error spellings
used as *exposition*, such as three variants of one refusal.

**Ceiling tightened 25% -> 23%** now that restriction prose converts to snippet
lines. PASCALLI 19.1% and BUBAS 20.9% pass unchanged; BUCHAR sits at 22.0%.

**Validated.** `python tests/docs/validate_agent_docs.py` passes. The new checks
were calibrated against all three guides before the rewrite: PASCALLI and BUBAS
pass every one unchanged; BUCHAR tripped six phrases, three patterns and the
ratio, and now passes.

**Remaining risk.** AG5 and AG6 are not machine-checkable and rest on review.
Snippet compilation against the real parser is the natural successor and is not
in this cut, so a future non-parsing snippet is still caught only by eye — and
the coverage scan above was manual, so a feature with cases but no guide section
can still appear. The stale `for`-header comment in `buchar_statements.bgsyn` is
uncorrected: this phase is documentation-only and the comment is compiler
source. BUCHAR sits at 24% prose against a 25% ceiling, so the next feature to
need explanation will trip AG2; the contract now states the remedy is to move
behaviour into a snippet, never to delete it.
