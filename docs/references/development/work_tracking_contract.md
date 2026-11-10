<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Work Tracking Contract

This page governs the four documents that record engineering work: `docs/todo.md`,
the per-phase logs under `docs/references/development/logs/`, the generated
`out/docs/phase_index.md`, and the per-phase specifications under
`docs/references/phases/`. It is a contract, not a style preference: parts of it
are enforced by `tests/docs/validate_agent_docs.py`.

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
| `out/docs/phase_index.md` | Which codes are taken; which commit carried one; where is its log? | On demand, after regenerating |
| `docs/references/development/logs/<part>-<code>.md` | What was built, how, and what was learned? | Search only |

The read costs are the reason the split exists. `docs/todo.md` is mandatory
reading before any code change, so every line in it is charged to every
session. A phase log is searched for a named phase and never read whole, so its
size is free. Material placed in the wrong one is not merely untidy — it is
either a recurring tax or an invisible record.

**The log is one file per phase, and the write cost is why.** It was one
prepend-only document until it reached 34,369 lines across 474 entries, every
one of them inserted at the same line. Two phases finishing in parallel
therefore always edited one hunk with unrelated blocks — a conflict Git cannot
auto-resolve, and one that cost more to settle than the work it recorded. It
also produced the failure it looks like: `BUCLE/TOOLCHAIN+` survived in the file
twice, byte-identical, from a merge nobody caught. Two phases now write two
files and merge without a conflict to resolve.

## Rules

**DT1 — `todo.md` holds open work only.** Ongoing, blocked, planned, and
optional-but-unscheduled phases belong there. A phase that has shipped is
removed from `todo.md` in the same change that writes its phase log. A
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

**DT3 — Completed material is sorted, not deleted.** Four different things
accumulate in `todo.md` around a phase that has landed, and exactly one of them
is disposable. Sort every line before removing it:

| Kind | Example | Destination |
| --- | --- | --- |
| Phase recap | "Done: `@text` (3-2A), `@log` (3-2C) …" | Delete — the phase log owns it |
| Resolved decision gate | DG-3-F's four options and the reasoning for (C) | The home its route names (DT4) |
| Carried-forward finding | "the goal ranks candidates rather than selecting rewrites" | Stays, rewritten as a constraint on the open phase |
| Standing constraint | "an allocation result is never stored unchecked" - binds whoever touches a layer, owned by no open phase | `engineering_constraints.md`, `docs/languages/<lang>/implementation_constraints.md`, or `release_constraints.md` |

A carried-forward finding is a live constraint wearing the clothes of closed
work. Rewrite it as a statement about the open phase it constrains and drop the
history: not "3-2H found that …", but the rule itself, under the phase that must
obey it. Deleting these is the expensive mistake this rule exists to prevent.

**DT4 — Resolved decision gates live with rationale, not with work.** Record a
resolved gate and its option analysis in the home its governing path routes
to, as the [Decision Record Contract](decision_record_contract.md) computes it.
The phase log keeps the outcome and the phase that implemented it; the home
keeps the reasoning. An unresolved gate stays in `todo.md` or in its phase
specification, because it is open work, and carries its forecast route.

**DT5 — one log file per phase, and its narrative is immutable.** A completed
phase writes `docs/references/development/logs/<part>-<code>.md`, titled
`# <PART>/<CODE> - <summary>` and carrying **Commit** (hash or `pending`), date,
and the structured summary required by the agent policy. The file is never
rewritten, summarised, or pruned after the phase closes; it is a log, and its
value is that an old one says what was believed at the time.

**The name is the address.** It is derived from the phase identity alone —
lowercased, with anything but a letter or digit becoming `-`, so `BUCLE/RUNTIME-14`
is `bucle-runtime-14.md` and `BUCLE/TOOLCHAIN+` is `bucle-toolchain-plus.md`.
`generate_phase_index.log_name` is the one implementation, and every link and
freshness check looks a file up through it. Nothing that Git can restate — a
date, a commit hash — belongs in the name: it would be a copy no tool can repair
without renaming files and breaking the links to them, which is the drift DT7
exists to prevent. Chronology is in the index, sourced from Git.

A file is therefore never renamed once written. The one case that could ask for
it — a title repaired onto an identity the name does not match — is reported by
`sync_log_metadata.py` for the author to decide, never applied.

**A log that predates this contract keeps the name the split gave it.** 174
entries carrying no phase code became `unclassified-<title>.md`, and 24 are
named `<part>-<code>-<summary>.md` because twelve codes each carry two unrelated
entries, inherited from headings repaired onto one commit before the split.
Neither shape is available to new work.

**Phase-identity metadata is exempt**, because it is addressing rather than
record — it says *which commit* a log describes, and Git is the authority on
that. Three fields may be repaired in an existing log, plus cosmetic tidying of
the title text:

1. the phase code in the `# ` title,
2. the commit hash on the `**Commit:**` line,
3. the commit date on the same line.

Repair them with the tool, never by hand:

```powershell
python tests/docs/sync_log_metadata.py --check   # report, write nothing
python tests/docs/sync_log_metadata.py           # apply
```

It matches a log only when its code resolves to exactly one commit and leaves
anything ambiguous alone. It reads no narrative body, so the immutability above
is enforced by construction rather than by care.

**DT6 — A log title is `<PART>/<CODE> - <summary>`.** The part is one of the
codebase parts in DT8 and the code matches the phase branch, the file name, and
the commit subject. `sync_log_metadata.py` repairs a title whenever Git can
identify the phase; one it cannot match — naming no code at all, or a code no
commit carries — is left alone, so only the newest phases are checked. The
window is the newest phases by commit date, and it walks forward on its own:
a legacy title leaves it permanently as conforming phases land above it.

The window is built from each phase's identity, never by reading the files and
believing what they claim, so a title that has stopped parsing cannot remove its
own file from the check that exists to catch it. A log whose phase is not
committed yet sits outside the window, because Git cannot date it; its title is
the author's obligation until the commit lands.

**DT7 — The phase index is generated and not tracked.**
`tests/docs/generate_phase_index.py` builds `out/docs/phase_index.md` from
commit subjects, plus any log still marked `pending`, and links each row to the
phase's log. Never hand-edit it. Regenerate it before reading it — at the start
of a phase to choose a code, and after a log is written:

```powershell
python tests/docs/generate_phase_index.py
```

Git is the authority because a phase *is* its commit, so the subject cannot
drift from the work it names. A hand-maintained index would: 44 of the 179
entries carrying a **Commit** field still read `pending` for work that was
committed long ago, and the generator repairs each of those silently by
preferring the commit it finds.

It is untracked for the same reason the log was split. The index is derived
from Git in full, so a tracked copy carries no information Git lacks — but two
branches that had both regenerated it conflicted on every merge. `out/` is
already ignored, so the derived file lives there and the repository stores only
what is authored. The cost is that the phase list is not browsable without
running the command, and the router says so.

**DT8 — One vocabulary for parts and codes.** A codebase part is `BUCLE`,
`BUCHAR`, `PASCALLI`, `BUBAS`, `DOCS`, `MSVSC`, `CLI`, or `OTHER`. The same code
identifies a phase in all five places it appears — the branch
`<agent>/<part>/<code>`, the commit subject `<part>/<code>: <summary>`, the log
file name, its title, and the `todo.md` entry. The maintainer assigns a new
code with the phase branch; confirm it is free under `Codes in use` for that
part in a freshly generated `out/docs/phase_index.md`.

**DT9 — A commit subject is `<part>/<code>: <summary>`.** This is what the index
is built from, so a malformed subject removes a phase from the lookup that
prevents code collisions. Subjects predating the convention are counted in the
index's *Unclassified history* section and are not retrofitted.

**DT10 — A phase log names no path under `local/`.** `local/` is the disposable
development arena ([Worktree Folders Contract](worktree_folders_contract.md)),
so a path into it is a reference the next housekeeping breaks; about sixty
older logs already name playground folders that are gone. Name the command that
recreates an artifact instead. The rule binds logs of phases committed from
2026-10-19 on, and every log still marked `pending`; DT5 keeps older logs as
they were written.

**DT11 — Every phase has one kind, and the kind says what it owes.**

| Kind | A phase that | Owes |
| --- | --- | --- |
| `feature-implementation` | adds or extends a capability a user reaches: a construct, a library facility, a tool command | the entries it adds or changes in each affected [feature catalogue](feature_catalogue_contract.md), named in its log |
| `fix` | makes existing behaviour match its contract | the catalogue entries whose evidence it changes, if any |
| `refactor` | restructures something that already works, without changing what it does, because its present shape blocks larger future development | no catalogue entry, since behaviour is unchanged; the suites covering the restructured code, passing as before |
| `other-maintenance` | is none of the above: documentation, tooling, build, release | nothing beyond the other rules |

The queue entry carries the kind from the phase's opening, as `**Kind:** <kind>`,
so the obligation is known before the work starts. The log carries it again,
beside **Commit**, together with a **Features** line for any phase that
touched a catalogue: `**Features:** <lang>:<id>, <lang>:<id>`. A
feature-implementation phase always carries **Features**. A capability that no
catalogue covers, such as a tool command, writes `**Features:** none`. The log
half binds phases committed from 2026-11-11 on, the day after the rule was
adopted, and every log still marked `pending` and dated from then; DT5 keeps
older logs as they were written.

## What the validator enforces

`tests/docs/validate_agent_docs.py` checks the mechanical subset. DT3's sorting
needs human judgement and is not machine-checked; DT4's destination is checked
by the decision record contract's own rules.

| Rule | Check |
| --- | --- |
| DT1 | `todo.md` contains no `DONE`, `SHIPPED`, or struck-through completion marker |
| DT2 | no `todo.md` queue entry — a heading grouping no other heading — exceeds 20 lines without a `docs/references/phases/` link in its own body |
| DT5 | every log file carries exactly one `# ` title |
| DT5 | the newest 10 committed phases' logs carry a **Commit** field |
| DT5 | `sync_log_metadata.py` reports no outstanding repair |
| DT6 | the newest 10 committed phases' log titles parse as `<PART>/<CODE> - <summary>` |
| DT7 | the phase index still builds from the commit history |
| DT10 | no log bound by the rule names a path under `local/`; a bare `local/` is the folder's name and stays legal |
| DT11 | every `todo.md` entry headed by a phase code carries a valid **Kind** |
| DT11 | every log the rule binds carries a valid **Kind**; a `feature-implementation` log carries **Features**; every `<lang>:<id>` it names exists in that catalogue |

DT1's marker list is deliberately narrow — `**DONE**`, `~~…~~`, a heading
naming a completed or resolved item, and a `**Status.** Done:` recap. The word
"done" in ordinary prose stays legal, because "string and collection leaves are
done" is a statement about the code, not a phase left behind.

## Working a phase

1. Regenerate the index, then confirm the branch's code is free in its
   `Codes in use`.
2. Add a capped entry to `docs/todo.md`, with its **Kind** (DT11); if the
   specification runs long, put it in `docs/references/phases/<part>-<code>.md`
   and link it.
3. Implement. The maintainer creates the branch and the commit
   (see [Git Pipeline](git_pipeline.md)).
4. Write `docs/references/development/logs/<part>-<code>.md` with
   **Commit:** `pending`, the date, its **Kind**, and **Features** where DT11
   asks for it.
5. Remove the phase from `todo.md`, sorting its residue by DT3.
6. Move the phase specification to
   `docs/references/development/logs/<part>-<code>.spec.md` if the phase is
   closed, so the reasoning that produced the work sits beside the record of
   it; leave it in `docs/references/phases/` only if a successor phase inherits
   it.
7. Regenerate the index and run the validator.

After the maintainer commits, one pass closes the loop — the `pending` marker
becomes the real hash and the index stops guessing:

```powershell
python tests/docs/sync_log_metadata.py
python tests/docs/generate_phase_index.py
```
