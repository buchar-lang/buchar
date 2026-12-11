<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How This Project Is Developed

One human maintainer develops this repository with AI coding agents. This page
says how the work is divided, how a change moves from idea to `main`, and where
each kind of record is kept, so that the files a reader meets (`AGENTS.md`,
`docs/todo.md`, the phase logs, the decision record) make sense together.

The policy on AI assistance and how to read the tool attributions in the
history is [`AI_USAGE.md`](../AI_USAGE.md).

## Who does what

**The maintainer** holds architectural and strategic authority and every
operation that writes Git history: creating branches, staging, committing,
merging, and pushing. Every accepted change is reviewed, tested, integrated and
maintained by the maintainer.

**An agent** works on one assigned phase, in its own worktree, on its own phase
branch, and changes working-tree content only. It never commits. It stops at
every architectural choice and asks; this is the decision-gate protocol below.
The rules an agent follows are checked in at the root as
[`AGENTS.md`](../AGENTS.md); `CLAUDE.md` and `GEMINI.md` only import it, for
the two tools that read those names.

## How a change moves

```text
docs/todo.md          a queue entry: objective, kind, gates, link to a specification
     │
     ▼
phase branch          <agent>/<part>/<code>, in the agent's own worktree
     │  the agent implements, validates, writes the phase log,
     │  and leaves the change uncommitted for review
     ▼
integration           the maintainer commits, merges with --no-ff, and validates
     │                the whole tree in the integration worktree
     ▼
main                  fast-forwarded from integration only
```

The worktree layout and the promotion rules are in
[Git Pipeline](references/development/git_pipeline.md).

## What each record holds

| Record | Question it answers | Changes how |
| --- | --- | --- |
| [`docs/todo.md`](todo.md) | What is open, and what should be picked up next? | Entries are added when a phase opens and removed when it closes |
| `docs/references/phases/<part>-<code>.md` | How is one open phase specified? | Written before the work; moved beside the log when the phase closes |
| `docs/references/development/logs/<part>-<code>.md` | What did a phase build and validate, and what risk remained? | Written once, when the phase completes, then never rewritten |
| [The decision record](decisions/readme.md) | Why is something the way it is, and what was rejected? | A resolved gate is appended to its home; its reasoning is never rewritten |
| [Design principles](design_principles.md) | What does every decision answer to? | Edited rarely |
| `docs/languages/<lang>/overview/implementation_status.md` | What does a language support today, and which cases prove it? | Generated from the language's feature catalogue |

The rules for the first three are the
[Work Tracking Contract](references/development/work_tracking_contract.md);
the decision record's are the
[Decision Record Contract](references/development/decision_record_contract.md).
A generated index, `out/docs/phase_index.md`, lists every phase code with its
commit and log, and `out/docs/decision_index.md` lists every gate code with
its home. Both are rebuilt by `python tests/docs/generate_phase_index.py`.

## Phases

A **phase** is one unit of work with one code, `<PART>/<CODE>`, where the part
is `BUCLE`, `BUCHAR`, `PASCALLI`, `BUBAS`, `DOCS`, `MSVSC`, `CLI` or `OTHER`.
The code names the branch, the commit subject, the log file and the queue
entry, so any one of them finds the others.

Every phase has a **kind**, stated when it opens:

* `feature-implementation` adds or extends something a user reaches. It updates
  the feature catalogue of each language it changes, which regenerates that
  language's status page.
* `fix` makes existing behaviour match its contract.
* `refactor` restructures something that already works, without changing
  what it does, because its present shape blocks larger future development.
* `other-maintenance` is everything else: documentation, tooling, build,
  release.

A phase is complete only when its change is at the canonical source,
regenerated output is regenerated, the release build is valid, the narrowest
meaningful tests pass in both compilation modes, and its log reports what
changed, what was validated, with every failure, and what risk remains.

## Decision gates

An agent does not choose architecture, layer boundaries, contracts or shared
infrastructure. When work reaches such a choice, it stops at a **decision
gate**:

1. state the decision and why it matters;
2. present two to four concrete options with their trade-offs;
3. recommend one, with reasons;
4. wait for the maintainer's explicit choice.

The gate is named `DG-<phase code>-<letter>`. Once resolved, it is recorded with
its rejected options in one home of the decision record, chosen by where the
answer lives, so the reasoning for any part of the code is found in one place.

## Validation

Every language is compiled two ways, by interpreting its description and from
the C++ generated from it, and the harness refuses a case on which they differ.
The commands and which ones each kind of change requires are in
[Python Tooling Reference](references/development/python_tooling_reference.md) and the
build and validation section of [`AGENTS.md`](../AGENTS.md).
