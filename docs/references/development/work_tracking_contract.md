# Work Tracking Contract

This page governs the four documents that record engineering work: `docs/todo.md`,
`docs/done.md`, `docs/references/development/phase_index.md`, and the per-phase
specifications under `docs/references/phases/`. It is a contract, not a style
preference: parts of it are enforced by `tests/docs/validate_agent_docs.py`.

Related references:

* `AGENTS.md` / `CLAUDE.md`, section *Work tracking and completion*
* [Git Pipeline](git_pipeline.md)
* [Development References](readme.md)

## The four documents

Each answers one question, and none answers another's.

| Document | Question | Read cost |
| --- | --- | --- |
| `docs/todo.md` | What is open, and what should I pick up? | Every session |
| `docs/references/phases/<part>-<code>.md` | How is one open phase specified? | On demand |
| `docs/references/development/phase_index.md` | Which codes are taken; which commit carried one? | On demand |
| `docs/done.md` | What was built, how, and what was learned? | Search only |

The read costs are the reason the split exists. `docs/todo.md` is mandatory
reading before any code change, so every line in it is charged to every
session. `docs/done.md` is searched for a named phase and never read whole, so
its size is free. Material placed in the wrong one is not merely untidy — it is
either a recurring tax or an invisible record.

## Rules

**DT1 — `todo.md` holds open work only.** Ongoing, blocked, planned, and
optional-but-unscheduled phases belong there. A phase that has shipped is
removed from `todo.md` in the same change that writes its `done.md` entry. A
heading that names a completed phase, a bullet marked `DONE`, and a table row
struck through as landed are all defects.

**DT2 — A `todo.md` entry is a queue entry, not a specification.** Cap it at
roughly 15 lines: objective, dependencies, gate status, and a link. A phase
needing more gets `docs/references/phases/<part>-<code>.md` and is reduced in
`todo.md` to its cap plus that link. This is the rule that keeps `todo.md` flat
over time; without it the file regrows from specification depth alone, which is
what happened before this contract existed. The enforced cap is 20 lines, which
is the slack around "roughly 15".

**What the cap is measured over.** A *queue entry* is a heading that carries an
entry: one with no sub-headings of its own. A heading that groups other
headings is a *part section*, and it is not measured, because its length is
just the sum of entries that are each capped already. The body of an entry runs
to the next heading at its own level or shallower, and the specification link
must be inside that body — an entry does not inherit one from a sibling.

**Depth does not decide which is which**, and reading it as though it did was
this rule's one enforcement defect. `todo.md` nests its parts, so
`### BUCHAR language implementation` is a part section at depth 3 grouping six
`####` phases that are each within the cap; summed, it reported 91 lines
against a section that had nothing to move into a specification file. The same
misreading ran the other way too: over a part section the link search reached a
`Spec:` line belonging to one *child*, so `### Deferred - BUCHAR language` —
the same shape, 104 lines — passed on a link that was not its own. Measuring
leaves fixes both, because a leaf has no children to borrow from or be
charged for.

**DT3 — Completed material is sorted, not deleted.** Three different things
accumulate in `todo.md` around a phase that has landed, and exactly one of them
is disposable. Sort every line before removing it:

| Kind | Example | Destination |
| --- | --- | --- |
| Phase recap | "Done: `@text` (3-2A), `@log` (3-2C) …" | Delete — `done.md` owns it |
| Resolved decision gate | DG-3-F's four options and the reasoning for (C) | The owning design document (DT4) |
| Carried-forward finding | "the goal ranks candidates rather than selecting rewrites" | Stays, rewritten as a constraint on the open phase |

A carried-forward finding is a live constraint wearing the clothes of closed
work. Rewrite it as a statement about the open phase it constrains and drop the
history: not "3-2H found that …", but the rule itself, under the phase that must
obey it. Deleting these is the expensive mistake this rule exists to prevent.

**DT4 — Resolved decision gates live with rationale, not with work.** Move a
gate and its option analysis to
`docs/languages/<lang>/design_visions_and_plans.md` when it concerns one
language, or to `docs/visions.md` when it is cross-cutting. `done.md` keeps the
outcome and the phase that implemented it; the design document keeps the
reasoning. An unresolved gate stays in `todo.md` with its phase, because it is
open work.

**DT5 — `done.md` is prepend-only, and its narrative is immutable.** A completed
phase is prepended as a new `##` entry carrying **Commit** (hash or `pending`),
date, and the structured summary required by the agent policy. The body of an
existing entry is never rewritten, summarised, or pruned, and entries are never
reordered; the file is a log, and its value is that an old entry says what was
believed at the time.

**Phase-identity metadata is exempt**, because it is addressing rather than
record — it says *which commit* an entry describes, and Git is the authority on
that. Three fields may be repaired on an existing entry, plus cosmetic
tidying of the heading text:

1. the phase code in the `##` heading,
2. the commit hash on the `**Commit:**` line,
3. the commit date on the same line.

Repair them with the tool, never by hand:

```powershell
python tests/docs/sync_done_metadata.py --check   # report, write nothing
python tests/docs/sync_done_metadata.py           # apply
```

It matches an entry only when its code resolves to exactly one commit and
leaves anything ambiguous alone. It reads no entry body, so the immutability
above is enforced by construction rather than by care.

**DT6 — A `done.md` heading is `<PART>/<CODE> - <summary>`.** The part is one of
the codebase parts in DT8 and the code matches the phase branch and the commit
subject. `sync_done_metadata.py` repairs a heading whenever Git can identify the
phase; a heading it cannot match — one naming no code at all, or a code no
commit carries — is left alone, so only the newest entries are checked. Because
the log is prepend-only, that window walks forward on its own: unmatchable
headings leave it permanently as conforming entries accumulate above them.

**DT7 — The phase index is generated.** `phase_index.md` is produced by
`tests/docs/generate_phase_index.py` from commit subjects, plus any `done.md`
entry still marked `pending`. Never hand-edit it. Regenerate it whenever a phase
entry is written:

```powershell
python tests/docs/generate_phase_index.py
```

Git is the authority because a phase *is* its commit, so the subject cannot
drift from the work it names. A hand-maintained index would: 44 of the 179
`done.md` entries carrying a **Commit** field still read `pending` for work that
was committed long ago, and the generator repairs each of those silently by
preferring the commit it finds.

**DT8 — One vocabulary for parts and codes.** A codebase part is `BUCLE`,
`BUCHAR`, `PASCALLI`, `BUBAS`, `DOCS`, `MSVSC`, `CLI`, or `OTHER`. The same code
identifies a phase in all four places it appears — the branch
`<agent>/<part>/<code>`, the commit subject `<part>/<code>: <summary>`, the
`done.md` heading, and the `todo.md` entry. Choose a new code by reading
`Codes in use` for that part in `phase_index.md`.

**DT9 — A commit subject is `<part>/<code>: <summary>`.** This is what the index
is built from, so a malformed subject removes a phase from the lookup that
prevents code collisions. Subjects predating the convention are counted in the
index's *Unclassified history* section and are not retrofitted.

## What the validator enforces

`tests/docs/validate_agent_docs.py` checks the mechanical subset. DT3's sorting
and DT4's destination need human judgement and are not machine-checked.

| Rule | Check |
| --- | --- |
| DT1 | `todo.md` contains no `DONE`, `SHIPPED`, or struck-through completion marker |
| DT2 | no `todo.md` queue entry — a heading grouping no other heading — exceeds 20 lines without a `docs/references/phases/` link in its own body |
| DT5 | `done.md` entries are `##`-level and carry a **Commit** field |
| DT5 | `sync_done_metadata.py` reports no outstanding repair |
| DT6 | the newest 10 `done.md` headings parse as `<PART>/<CODE> - <summary>` |
| DT7 | `phase_index.md` matches a freshly generated one |

DT1's marker list is deliberately narrow — `**DONE**`, `~~…~~`, a heading
naming a completed or resolved item, and a `**Status.** Done:` recap. The word
"done" in ordinary prose stays legal, because "string and collection leaves are
done" is a statement about the code, not a phase left behind.

## Working a phase

1. Choose a code from `Codes in use` in `phase_index.md`.
2. Add a capped entry to `docs/todo.md`; if the specification runs long, put it
   in `docs/references/phases/<part>-<code>.md` and link it.
3. Implement. The maintainer creates the branch and the commit
   (see [Git Pipeline](git_pipeline.md)).
4. Prepend the `done.md` entry with **Commit:** `pending` and the date.
5. Remove the phase from `todo.md`, sorting its residue by DT3.
6. Delete the phase specification file if the phase is closed; keep it only if
   a successor phase inherits the specification.
7. Regenerate `phase_index.md` and run the validator.

After the maintainer commits, one pass closes the loop — the `pending` marker
becomes the real hash and the index stops guessing:

```powershell
python tests/docs/sync_done_metadata.py
python tests/docs/generate_phase_index.py
```
