<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Language AI Guide Authoring

This page governs every BUCLE language AI guide: BUCHAR's is
`docs/languages/buchar/overview/buchar_ai_guide.md`, PASCALLI's is
`docs/languages/pascalli/overview/pascalli_ai_guide.md`, and BUBAS retains
`docs/languages/bubas/overview/language_ai_guide.md`. It is a
contract, not a style preference: parts of it are enforced by
`tests/docs/validate_agent_docs.py`.

Related references:

* `AGENTS.md` / `CLAUDE.md`, rule LA7
* [Reference Authoring Workflow](reference_authoring_workflow.md)
* [Development References](readme.md)

## Purpose

A language AI guide has exactly one reader: an agent that must write correct
source in that language **with no access to this repository**. No grammar file,
no test case, no compiler, no other document.

Everything follows from that reader. The guide is a dense syntax reference made
of self-explanatory snippets, plus a terse repository of keywords, built-ins,
operators, and types. It is not a tutorial, not a design record, not a status
page, and not a changelog.

Every guide is generated. `docs/languages/<language>/authoring/` holds its
handwritten master: BUCHAR uses `buchar_ai_guide_master.md`, and PASCALLI and
BUBAS use `<language>_ai_guide_master.md`. The master owns prose, headings, and
snippet placement. Active frontend and compile harness cases own source text
and expected outcomes. `tests/docs/render_snippet_docs.py` combines the two;
the generated guide is never edited directly.

Three sibling documents own what the guide does not:

| Content | Owner |
| --- | --- |
| Why the language is shaped this way | `design_visions_and_plans.md` |
| Guarantees, contracts, layer rules | `language_contract.md` |
| What is built, what is planned | `implementation_status.md`, `docs/todo.md` |

If a sentence belongs in one of those three, it does not belong in the guide.

## Rules

**AG1 — Offline self-containment.** No repository path, filename, directory,
build command, test case name, tool name, or harness reference. A reader who
cannot open this repository must lose nothing. Example file paths inside
snippets are plain names (`force.buex`), never repository-shaped ones.

**AG2 — Snippet-first, with a prose ceiling.** Every construct is introduced by
a snippet a reader could paste. Prose appears only where a snippet cannot carry
the point. **Non-blank prose lines outside fenced blocks must not exceed 23% of
the file.** The smaller guides sit at 19-21%; treat 23% as the failure
threshold, not the target.

Prefer a few short bullets to a paragraph. The ratio counts lines, so three
one-line bullets cost half of the six-line paragraph that says the same thing,
and read faster.

When a guide reaches the ceiling, the remedy is to demonstrate the behaviour in
a snippet (AG8, AG9) or to shorten a paragraph to the sentence carrying the
rule. Deleting behaviour a reader needs, in order to satisfy the ratio, defeats
the purpose of the guide and of this rule.

**AG3 — Present tense, no history.** Describe what the language does now. No
phase codes, no decision-gate codes, no "added by", no "before X this did Y",
no comparison to an earlier release. A reader with no repository cannot use
history, and history is what dates a guide fastest.

**AG4 — No roadmap.** No "planned", "not yet", "out of scope", "will be", "for
now", "in this cut". One exception, narrowly drawn: a surface that **parses but
does not work** must be named, because the reader will otherwise write it. State
it as observable behaviour, in the terms the compiler reports, and keep it to a
line. Do not schedule it.

**AG5 — No rationale and no internals.** Delete anything that argues for a
design, defends a choice against an alternative, or describes how the compiler
achieves a result. A reader writing source cannot act on any of it. "`@factor`
declines rather than returning the operand unchanged" is behaviour. "Full
multivariate factorisation is out of scope because the coefficients are
`double`" is rationale.

**AG6 — Grammar truth.** Everything shown must parse, and nothing may be
mentioned that the grammar does not accept. This cuts both ways: a construct
invented in prose is a defect of the same severity as a snippet that fails to
compile. Verify against the canonical grammar and lexer spelling table, not
against another document.

**AG7 — Fixed skeleton, one subsection level.** The required sections are
`Principles and rules`, `Control flow`, `Procedures`, `Data types`,
`Operators`, `Keywords`, `Built-ins`, in that order; a language may add further
`##` sections after them. Headings never go deeper than `###`.

**AG8 — Expected output belongs in the snippet.** Show a result as a trailing
comment on the line that produces it, not as a sentence underneath. A snippet
that carries its own output is checkable by eye and survives editing.

**AG9 — Show the likely mistake; do not describe it.** Where a reader is likely
to write a form the language rejects, put that form in the snippet with the
rejection as a trailing comment. This is shorter than the prose it replaces and
lands the rule at the exact spelling that provokes it:

```buchar
var short: string[3] = "123456789";   # error: exceeds capacity 3
```

is worth more than a paragraph about capacity checking, and costs one line
instead of three. Two limits on it. A rejected form earns its place only when a
reader would plausibly write it — do not enumerate every diagnostic, and do not
show three spellings of the same refusal. And the comment states what the
compiler reports, not why the rule exists; the reason is AG5's territory.

AG9 and AG2 pull the same way: a demonstrated error is a snippet line, so
replacing restriction prose with it lowers the prose ratio.

**AG10 — Generated snippets have one executable outcome.** A master imports a
snippet with a JSON directive naming an active `main.bu` and one of
`frontend-pass`, `compile-pass`, `compile-error`, or `runtime-error`. The
declared outcome must agree with the harness directory and marker files. A
positive example and its likely mistake therefore occupy separate cases and
separate generated fences; setup that should not be rendered stays outside an
optional named source region. When one displayed PASCALLI fragment spans
declaration and statement positions, `regions` names its ordered source regions
as a whitespace-separated string and the renderer concatenates them.

The renderer validates ownership and case markers without requiring a build.
For a named compile-error region it also requires an expected source-located
diagnostic on a line inside that region; a parser or semantic error elsewhere
in the file cannot make the displayed rejection pass accidentally.
The frontend or compile harness proves the declared behavior in both modes.
This separation keeps ordinary documentation validation fast while making a
snippet change participate in the language suites that own its meaning.

## What the validator enforces

`tests/docs/validate_agent_docs.py` checks the mechanical subset. AG5 and AG6
need human judgement and are not machine-checked.

| Rule | Check |
| --- | --- |
| AG1 | banned substrings: repository directories, shell and tool invocations |
| AG2 | prose-line ratio ceiling |
| AG3 | banned pattern: `<PART>-<n>` and `<PART>/<n>` phase codes, `DG-` codes |
| AG4 | banned phrases: roadmap and scheduling language |
| AG7 | required section headings, heading depth |
| AG9 | banned phrases: harness and test-suite framing |
| AG10 | every generated snippet points to an active case whose markers agree with its declared outcome; each named compile-error region owns a diagnostic |
| — | every lexer keyword spelling appears somewhere in the guide |

Banned-phrase checks run against **prose only**: fenced blocks and inline code
spans are removed before matching. Quoting a diagnostic the compiler actually
emits is therefore legal — `` `recognised but not implemented yet` `` passes,
while the same words in a sentence do not. This is the mechanism behind AG4's
exception, so use a code span when naming an inert surface. The same stripping
is why an AG9 error comment inside a snippet is never matched by any of these
checks: it is code, not prose.

The AG9 check catches prose that defers to the test suite rather than stating
behaviour — "according to the tested operation", "for the tested cases". Such a
sentence is unusable by a reader with no repository and normally marks a place
where the behaviour should have been shown in a snippet instead.

## Editing an existing guide

When the guide has a master, edit the master and referenced case, then run:

```powershell
python tests/docs/render_snippet_docs.py
python tests/docs/render_snippet_docs.py --check
```

The renderer supports `region` and `regions` fields. Mark boundaries with the
language's line comment: `# snippet-doc:begin <name>` in `main.bu`,
`// snippet-doc:begin <name>` in `main.pas`, or
`REM snippet-doc:begin <name>` in `main.bas`, with a matching `end` marker.
Those marker lines and any setup outside them remain in the case and are absent
from the guide. `regions` contains two or more whitespace-separated names and
concatenates them in that order. Do not use line numbers, which silently select
different text after an unrelated edit.

Run the validator after any edit:

```powershell
python tests/docs/validate_agent_docs.py
```

When adding a language feature, add the snippet and, if the feature introduces
a keyword, extend the `Keywords` section. Resist adding a paragraph explaining
why the feature works the way it does — that is the exact drift this contract
exists to stop, and it accumulates one reasonable-looking paragraph at a time.

When a phase changes behaviour the guide already describes, rewrite the
existing sentence in the present tense. Never append the new behaviour beside
the old one with a note about which came first.
