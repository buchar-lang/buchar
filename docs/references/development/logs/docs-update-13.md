<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-13 - retire implemented plans and consolidate BUCHAR contracts

**Commit:** `eecd8c75` (2026-08-16)

Completed the documentation lifecycle cleanup under the approved direct-deletion
policy. Current language meaning now has one owner: the BUCHAR contract. The
design page retains compact rationale and resolved alternatives, open phase
files contain open work only, and Git plus this log retain history.

The BUCHAR contract now reflects implemented `::` block closure, fixed strings,
physical-unit systems and display/conversion scopes, cross-module `expr` and
`derive`, definition-time `@dimcheck`, uniform collection initialization and
numeric widening, dense arrays and borrowed views, sparse COO-to-CSR lifecycle,
and dense/sparse linear algebra. It also records the retirement of
`quantity[D,n]`, generic dimension-polymorphic `quantity`, exported symbolic
`block`, `@dimension`, and `@units`.

`docs/references/phases/buchar-3-2.md` now specifies only open 3-2Z
`@dimcheck` coverage. The term-sort findings needed by open 3-5 were moved into
that phase's specification. Every remaining file under `docs/references/phases/`
is linked from an open `docs/todo.md` entry.

**Files changed** — consolidated `docs/languages/buchar/language_contract.md`;
reduced `docs/languages/buchar/design_visions_and_plans.md` to design rationale;
corrected `docs/visions.md`, the BUCHAR AI guide, language/reference indexes,
`docs/todo.md`, and the two retained open symbolic phase specs. Deleted the five
superseded BUCHAR concept documents, all three language materialization
roadmaps, the completed repository documentation-materialization roadmap, and
the completed BUCHAR/1-12, 3-3, 3-4, 3-6, and 3-7 phase specifications.

**Generated files regenerated** —
`docs/references/development/phase_index.md` with
`python tests/docs/generate_phase_index.py`.

**Validated** — `python tests/docs/validate_agent_docs.py` passed;
`python tests/docs/sync_done_metadata.py --check` reported no repair;
`git diff --check` passed; repository-wide stale-path searches found no inbound
reference to a deleted document outside immutable historical `done.md` entries.
No compiler build or language harness was run because the change is
documentation-only; disputed support claims were checked against canonical
grammar/source and active BUCHAR compile cases.

**Remaining risk** — the condensed rationale deliberately omits historical
prose and detailed measurements recoverable from Git and `docs/done.md`.
Historical `done.md` bodies still name some deleted files in backticks; DT5
requires those entries to remain immutable. No executable behavior changed.
