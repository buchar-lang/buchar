<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Process decisions

Resolved decision gates whose answer lives in the agent policy, work tracking
and the development contracts. A record is appended and never rewritten; only
its **Status** changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## Validation commands are named, runnable contracts

**Governs:** `docs/references/development/validation_commands.md` · **Status:** in force

A checked-in command is part of the repository interface: it must select a
build whose provenance is known and it must name an entry point that still
exists. A command that silently finds whichever build happens to be present is
not reproducible validation, while a command naming a deleted tree is not
documentation at all.

## A decision has one home, and the home is computed

### DG-UPDATE-42-A - where a resolved decision gate is recorded

**Governs:** `docs/references/development/decision_record_contract.md` · **Phase:** `DOCS/UPDATE-42` · **Resolved:** 2026-11-10 · **Status:** in force

Resolved: **(A) split the old design document by purpose, and route every
record by a computed rule.** `docs/visions.md` held two documents with
opposite lifecycles: a vision, which must be edited to stay true, and a
decision log, which must never be rewritten. Its first part had gone stale and
contradicted itself on where the Symbolic VM runs; its second had grown to some
150 records across every subject. The principles moved to
`docs/design_principles.md`, with no status markers. The records moved to
eighteen topic homes under `docs/decisions/` and to
`docs/languages/<lang>/decisions.md`. The maintainer required the destination
of a new record to be unambiguous, so a record's home is the row of a routing
table whose prefix is the longest one matching its **governing path**, the
path a later change would edit to reverse the decision. `decision_routes.py` is
the one implementation, and the validator checks every record that names its
governing path.

Rejected: **(B) one renamed file**, which fixes the name and keeps a
5,000-line document that cannot be browsed. Rejected: **(C) one file per gate**,
the classic ADR shape, which means several hundred files across core and the
languages, and splits grouped gates such as DG-WEB-1-K..N awkwardly. Rejected:
**(D) a preamble only**, which fixes neither the name nor the contradictions.

## Policy states what the tree does

### DG-UPDATE-42-C - P6's statement of which artefacts each harness compares

**Governs:** `AGENTS.md` · **Phase:** `DOCS/UPDATE-42` · **Resolved:** 2026-11-10 · **Status:** in force

Resolved: **correct the rule.** P6 said that PASCALLI checks
sem/BIR/LLVM/stdout and that this artefact set must not be attributed to BUBAS
or BUCHAR. Since then the BUCHAR adapter gained `--deep`, and BUCHAR and BUBAS
cases carry semantic, BIR and LLVM IR goldens of their own. P6 now says that
every language's compile harness compares diagnostics, runtime exit and stdout
between the modes, that `--deep` adds the three dumps for every language, and
that how many cases pin a deep golden differs by language.

Rejected: **delete the sentence**, which would drop the warning that one
language's golden coverage says nothing about another's, the part of it that
stays true.
