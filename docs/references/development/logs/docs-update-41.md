<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-41 - `ROADMAP.md` becomes a status page

**Commit:** `3f679a17` (2026-11-09)

`ROADMAP.md` was written on 2026-09-22 by `OTHER/LICENCE-6` as the public
projection of the withheld queue: what works, what is missing before the
release, what is deferred after it. Seven weeks later it had drifted on both
sides. *Before the first release* named magnitude builtins over a dimensioned
quantity and exact rational constants in the symbolic VM, neither of which the
queue still holds; *What works today* did not mention plotting, which had
shipped; *After the first release* omitted the deferred builtin `bigint` and
fill-reducing ordering in the native direct solver. That log had predicted the
drift: a hand-derived snapshot with no checker, restating a queue that changes
every phase and a language guide that is regenerated from the test corpus.

The maintainer asked whether the file is needed at all. It stays, because the
public tree has no other statement of status - `docs/todo.md` is withheld -
and because `README.md`, `docs/readme.md` and the legal set in the
`OTHER/IP-1` specification name it. What leaves is what drifts. The page now
states only what changes at a milestone: the pre-release status, the BUCHAR
compiler release it converges on, the place of PASCALLI and BUBAS, and how the
work is run. For the current state it points at the generated BUCHAR guide,
whose every snippet is a live case, at `examples/`, whose every program has a
checker, at the phase logs, and at issues.

The same session asked whether `third_party/nlohmann` is needed, given the
`bglab` starter `examples/bglab/03_json`. The finding: about 40 compiler
sources and every generated `package.cpp` use it, the latter as
`json::parse` of embedded tables; the starter is a teaching subset that
produces a generic tree, so a reader built on it would still need a value type
and a writer, would put the grammar engine on its own bootstrap path, and would
run interpreted at every compiler start. The maintainer chose to keep the
library and record no follow-up. Nothing in the tree changed for it.

## Files changed

- `ROADMAP.md`: reduced to status, milestone, where the current state is kept,
  the other two languages, and how the work is run. The feature inventory and
  both lists of open work are removed.
- `docs/references/development/release_constraints.md`: the standing rule
  *`ROADMAP.md` goes stale unless a phase updates it* becomes *`ROADMAP.md`
  states milestones, not features*.
- `README.md`, `docs/readme.md`: the one-line description of `ROADMAP.md`.
- `docs/references/phases/other-ip-1.md`: the working-rhythm paragraph no
  longer names `ROADMAP.md` as the derived file a withheld queue must feed.
- `docs/todo.md`: the phase's queue entry, added and removed; no net change.
- `docs/references/development/logs/docs-update-41.md`: this record.

## Generated files regenerated

- `out/docs/phase_index.md`, with `python tests/docs/generate_phase_index.py`.
  No language products require regeneration.

## Validated

- `python tests/docs/validate_agent_docs.py`: passed.
- `python tests/docs/check_doc_closure.py`: every reference in 260 shipped
  pages resolves.
- `python tests/docs/check_license_headers.py`: passed; the new log carries
  the header its directory takes.
- `git diff --check`: clean; `ROADMAP.md` and this log are LF.
- No build or harness run: no source, grammar, JSON or generated product
  changed.

## Remaining risk

- The public tree now carries no statement of open work. That is the question
  `DG-IP-G` already asks - whether `docs/todo.md` stays withheld - and this
  phase leaves it open.
- The milestone text still needs a human edit when the release happens; no
  checker ties it to the release tag.
