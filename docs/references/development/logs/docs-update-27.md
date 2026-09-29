<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-27 - close the landed phases the queue was still carrying

**Commit:** `eee01c75` (2026-09-29)

`docs/todo.md` is charged to every session, so a line that outlived its phase
is a recurring tax. Eight closed phases still owned a live specification file,
five resolved decision gates were still listed as open on the release path, and
roughly a hundred and twenty lines of the *Sequencing* section were recaps of
work the phase logs already hold. Nine findings that closed phases handed on
had no owner at all, several of them saying in their own words that they were
waiting for a code.

This phase sorts all of it by DT3 and gives the survivors somewhere to live.

## What was closed, and how the sorting ran

**Eight specifications were archived.** `BUCHAR/1-39`, `5-31`, `7-4`,
`INSTALL-2B`, `BUCLE/NETWORKING` and `BUCLE/SYSTEM` each have a phase log, so
each moved to `docs/references/development/logs/<name>.spec.md` under the work
tracking contract's step 6. `bucle-runtime.md` (2171 lines) and
`other-licence.md` (576 lines) are campaign umbrellas whose campaigns are
complete - `RUNTIME-0` through `RUNTIME-14B`, and all seven licence stages -
and moved for the same reason.

`buchar-7-4.md`'s own log asked for it to be retained because `3-12` and
`BUCLE/MODPATH-1` inherit its survey. Both have since landed, so the retention
condition has expired and the reason to keep it in `phases/` with it.

Ten specifications remain, and every one belongs to an open phase.

**The move leaves dangling references inside phase logs, deliberately.** DT5
forbids rewriting a log, and the seventeen specifications archived before this
one left the same references behind, so the precedent is settled. The three
live references outside the logs were repaired: two in `docs/visions.md` and
the two `Spec:` lines in `todo.md`.

One of those repairs is not cosmetic. `DG-LICENCE-B`'s withhold list names the
licence campaign specification as withheld from the public repository while
saying *Published: the phase logs* in the next sentence - and the specification
now lives inside `logs/`. The path in the list is still correct, so the filter
still selects the right file; the sentence beside it was narrowed to
*the phase logs apart from that one specification* so the two cannot be read
as contradicting each other at publication time.

**Five gate rows were stale, not open.** `DG-3-12-A` and `DG-EX-A` through `-D`
were listed under *On the release path*, where the preamble says each blocks
the wave its phase sits in. All five are resolved and recorded in
`docs/languages/buchar/design_visions_and_plans.md`, and `Sequencing` said so
about `DG-EX` three hundred lines above the table that contradicted it. DT4
puts a resolved gate in the design document and nowhere else, so the rows were
removed rather than re-labelled.

**The `Sequencing` narrative was sorted line by line.** What went:

| Kind | Example | Disposal |
| --- | --- | --- |
| Phase recap | "The graphics track has landed"; `5-33`/`5-34`'s scheduling history; the six-bundle example corpus count | Deleted - the phase logs own it |
| Stale premise | A two-track wave table whose second track had landed, ending in an unfinished sentence; column B naming `MSVSC/TASKS-1`, which had also landed | Deleted |
| Resolved gate | `DG-EX-A..D`, `DG-3-12-A` | Already in the design document |
| Carried-forward finding | The class-L member-expression pair; the unowned baseline failures; the deep-parity divergence | Kept, and given phase codes |

What stayed is the rule rather than the measurement that produced it. Four
scheduling rules survive as rules - cost a surface phase by the number of
languages it serves; schedule a surface phase against the widest class its
types could reach and a mechanism phase against the files it names; a defect's
class is not its symptom's class; a phase owes a home to what its own work
uncovered and owes nothing to what it merely sits beside. Each had been written
as a paragraph of history with the rule at the end.

## Nine findings became nine phases

The queue's own words were the selection rule. Three findings said outright
that they were waiting for a code - "a clean B-column candidate whenever the
maintainer gives it a code", "a class-K or module/provider candidate whenever
the maintainer gives it a code", "still needs re-homing deliberately". Three
more sat in a closed phase's *Remaining risk* naming what was deliberately not
taken on. The rest were unowned findings with a measurement behind them.

On the release path, in `## Planned`:

| Phase | What it owns |
| --- | --- |
| `BUCLE/ABI-2` | Both audit baselines fail on a clean checkout and neither failure is anyone's: eight pinned mnemonics that three phases each declined to re-record, and `read_sparse`, in no `*_abi.json` and no baseline |
| `BUCLE/REPRO-2` | The build-path scan reaches only a staged image, so a library built for a benchmark lane and never staged is unscanned |
| `BUCLE/PARITY-1` | Deep parity is red for 98 of 1023 BUCHAR cases, every one of which imports a unit - a P6 violation, not a harness artifact |
| `BUCLE/LOWER-1` | `Op::FnAddr` on an undeclared name fabricates a `void()` stub that segfaults the compiler when anything inspects it |
| `BUCHAR/1-44` | The two class-L member-expression defects, re-homed deliberately after five phases correctly declined to inherit them |
| `BUCHAR/5-35` | `<module>_init` never drains the ARC temporary frame, so a module-global initializer leaks |

Deferred until the first release, being test hygiene and performance:

| Phase | What it owns |
| --- | --- |
| `BUCHAR/7-18` | Fill-reducing ordering in the native direct solver - the largest quality lever left, 12x growth against an external provider's 4x |
| `BUCHAR/9-2` | The fifteen drifted `--deep` goldens, with the two tool constraints that make a naive repair worse than none |
| `BUCHAR/1-45` | `savebin` and `loadbin` refuse an `enum` - one type wide, with a documented workaround |

Requested separately, not on the installer campaign's path:

| Phase | What it owns |
| --- | --- |
| `OTHER/IP-1` | The initial publication: 201.6 MiB of `.git.zip` blobs that a path filter cannot reach inside, the withhold list and what widening it costs, and the post-publication regime |

**Scheduling it grew the wave table from two waves to four**, and exposed two
constraints nothing had stated. A history rewrite invalidates every commit
hash in the canonical repository and all three worktrees at once, so its last
stage takes no worktree column at all and the wave before it must be *merged*
rather than merely finished - the same shape as DG-SIGN-1-A, which also
belongs to the maintainer and to no column. And no release tag may be cut
before the rewrite: `OTHER/SIGN-1` G4 produces a downloadable release and
`DOCS/WEB-1` assumes release tags in two of its options, so a tag created
first points at a commit that will not survive.

Column B is ordered by what `IP-1` inherits rather than by size. `BUCLE/ABI-2`
is first because a campaign cannot validate a release against two failing
audits; `BUCLE/REPRO-2` is second because DG-IP-D found three published logs
carrying host paths and DG-IP-G wants a tracked-text scan that `REPRO-2` is
already the right home for. DG-IP-B is resolved at wave 1, three waves ahead
of the phase that owns it, because it is the only gate that can change what
the installer campaign builds.

`BUCLE/ABI-2` and `BUCLE/REPRO-2` write no compiler source and need no language
harness run, so they are the column-B work the two-worktree wave table was
missing after `MSVSC/TASKS-1` landed, and the wave table now names them.

A tenth phase was added on the maintainer's direct request rather than from
the survey. `OTHER/IP-1` carries the initial publication - the history
rewrite, the withhold list, and the regime after it - which `DG-LICENCE-B` had
resolved in principle and left as one sentence at the end of the licence
campaign. It is the only new phase with a specification file, because it is
the only one that had to carry decision gates: seven of them, three measured
findings the resolved gate did not have, and a cost the request had not seen -
`tests/packaging/install_set.py` is configure-time canonical input, so
withholding the packaging surface wholesale produces a published tree that
does not configure.

Three findings deliberately did **not** get a code. The symbolic-formal call
limitation has a complete workaround and constrains authoring rather than
blocking it. The clean-machine Sandbox run is an owed validation with no code
to write. The `net_status`/`io_status` naming confusion has nothing to assert.
All three stay as standing constraints.

## Where standing constraints live now

`#### BUCLE/RUNTIME follow-ups` was a 107-line entry under a `####` heading,
passing DT2's 20-line cap only on a specification link - and that link was one
of the eight being archived. The constraints in it are not a queue entry at
all: they are carried-forward findings that bind whoever next touches the runtime,
which DT3 says to keep.

They were therefore moved up into `### BUCLE infrastructure phases` as prose
under a part section, which DT2 does not measure, joining the two constraints
already sitting there in exactly that shape. `BUCLE/TOOLCHAIN follow-ups` -
another heading naming a complete campaign - collapsed into the same block, as
did the licence campaign's standing constraints under
`### Release legal and provenance`. Three headings naming completed work are
gone and nothing they carried is.

The same reasoning removed the four `###` sub-headings this phase first tried
inside `## Sequencing`: at depth three with no children each is a *leaf* to
DT2's measurement, so `### Scheduling rules` failed the cap at 36 lines.
Bold lead-ins carry the same structure and are not headings, which is the shape
`Sequencing` already used.

## The rule this establishes

**A phase that declines an adjacent defect owes it a code, not silence.** The
class-L inheritance rule was offered five times and declined five times, each
time correctly - adjacency inside one 13k-line file is not a reason to double a
phase's scope. But the queue recorded the declines and never the disposal, so
the pair accumulated five paragraphs of history and no owner. Declining is
right; leaving the defect unaddressed is what this phase had to repair.

**A retention reason expires.** `buchar-7-4.md` was kept out of the archive
because two named phases inherited it. Nothing re-examined that when both
landed. A specification retained for a successor should name the successor, so
that closing it is what triggers the archive.

## Files changed

- `docs/todo.md` - the `Sequencing` rewrite, the gate-table repair, nine new
  phase entries, the standing-constraint relocation, and the removal of three
  headings naming completed campaigns, and the wave table regrown from two
  waves to four to carry the publication track. 1086 lines to 1135, having
  added roughly a hundred lines of new queue entries plus `OTHER/IP-1`'s and
  its scheduling.
- `docs/visions.md` - the two `other-licence.md` paths, and the publication
  sentence beside them.
- `docs/references/phases/{buchar-1-39,buchar-5-31,buchar-7-4,buchar-install-2b,bucle-networking,bucle-system,bucle-runtime,other-licence}.md`
  moved to `docs/references/development/logs/<name>.spec.md`.
- `docs/references/phases/other-ip-1.md` - new, the `OTHER/IP-1`
  specification.
- `docs/references/development/logs/docs-update-27.md` - this log.

## Generated files regenerated

`out/docs/phase_index.md`, which is untracked. No canonical language input
changed, so nothing was generated or submitted and no build was required.

## Validated

| Check | Result |
| --- | --- |
| `python tests/docs/validate_agent_docs.py` | **OK** - DT1, DT2's cap over every queue entry, DT5, DT6, DT7 |
| the same, before the `###` sub-headings were flattened | correctly **fails**: `'### Scheduling rules' is 36 lines with no docs/references/phases/ link (DT2)` |
| the same, before `BUCLE/ABI-2` was trimmed | correctly **fails** at 21 lines, one over the cap |
| `python tests/docs/check_doc_closure.py --summary` | **OK: every reference in 17 shipped pages resolves inside the set**, 0 failures of all four kinds |
| `python tests/docs/generate_phase_index.py` | 506 phases, builds from the commit history |
| `python tests/docs/sync_log_metadata.py --check` | no repair outstanding inside the window; the reports are pre-existing legacy titles outside it |
| independent cap audit over every heading | no entry over 20 lines without its own specification link; the longest new entry is 20 |
| `git diff --check` | clean - no whitespace error, no line-ending change |
| every remaining `docs/references/phases/` file | ten, each belonging to an open phase |
| `python tests/docs/check_license_headers.py` | 8 problems, **all** of them the eight moved files read at their old `--cached` paths; see the risk below |

No compiler build and no language harness run: nothing outside `docs/` was
touched, and the documentation validator is the gate for what was.

## Remaining risk

- **`check_license_headers.py` reports eight failures until the rename is
  staged.** It enumerates with `git ls-files --cached --others`, so an unstaged
  move leaves the old path in the cached half and the checker fails to read it
  as *not UTF-8 text*. All eight new files carry their SPDX header, and the
  eight reports are exactly the eight old paths. Staging clears it; an agent
  stages nothing, so it is reported rather than fixed.
- **DT3's sorting is not machine-checked**, and this phase deleted roughly a
  hundred and twenty lines on judgement. What was deleted is recoverable from
  the phase logs by construction - nothing was removed that a log does not
  carry - but "a log carries it" was verified by reading, not by a tool.
- **Nine new phases were scheduled without specifications.** Each entry is
  within DT2's cap and states its class, its gate status and the measurement
  behind it, which is what a queue entry owes. Whichever is picked up first may
  find its entry too thin and need `docs/references/phases/<part>-<code>.md`
  before implementation.
- **The wave table now claims column B is free beside a class-Q phase.** That
  is true of `BUCLE/ABI-2` and `BUCLE/REPRO-2`, which write no compiler source.
  It is not true of the four compiler defects, and the table says so - but a
  reader skimming the table alone could miss it.
- **`BUCLE/PARITY-1` is scheduled on an undiagnosed defect.** Its entry states
  the measurement and the P4 shape its symptom points at, not a cause. The
  phase may find the artifacts diverge for a reason that makes the P6 reading
  wrong, in which case the entry is the thing that needs repair.
- **The deep-parity gate remains widened.** Until `BUCLE/PARITY-1` lands, a
  phase gate is `--strategy parity` plus `--strategy hardcoded --deep`, never
  `--strategy parity --deep`. That was already true and is now stated inside
  the phase that owns it rather than in a loose finding.

Deviation from specification: none - this phase had no specification file, and
opened and closed within one change, so no `todo.md` entry for it was ever
committed.
