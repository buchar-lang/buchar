<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-21 - close the `1-18` campaign in the documents and recode the queue

**Commit:** `67606d2e` (2026-09-08)

Documentation-only, following `BUCHAR/1-18F`. The campaign was closed in the
code and still open in the papers: two spec files for landed phases, ten
resolved gates whose reasoning lived only in one of them, and seven queue
entries with no phase code, which cannot be branched, indexed or scheduled.

**The two closed specs are gone, and deleting them was made lossless first.**
The work-tracking contract's own step 6 removes a spec when its phase closes -
missed when `1-18F` landed. `buchar-1-18.md` was the only home of DG-1-18-B, C,
H, I, J and K, so those six moved to
`docs/languages/buchar/design_visions_and_plans.md` beside A and D-G, where DT4
puts resolved gates; J's entry records that its sharing promise was later
withdrawn and why. The four refused successor formats moved to the queue,
because `savetxt` and `loadtxt` name them in diagnostics users see. Five
references in `done.md` now dangle and are left alone: DT5 makes an entry
immutable, and a log says what was true when it was written.

**Seven `OTHER` entries became five coded phases, grouped by write set.** `1-29`
takes four SG1 defects that share `json_hooks.cpp` - the tuple index, the
top-level `return;`, the named-type constructor segfault that was buried in
`1-27`'s prose, and the scalar `floor`/`ceil` dimension drop from the runtime
bucket. `1-30` takes the two null-collection segfaults. `1-31` takes the sparse
narrow elements and carries the `char` note. `1-32` is the interchange campaign.
`5-30` inverts "sharing waits for an adopting insertion" into the capability
itself, which is schedulable and also removes a deep clone from every append of
an owned collection. `BUCLE/RUNTIME-14` takes the two ownerless performance
findings, and `RUNTIME-13` grew the `provides`-direction audit.

Two claims were checked rather than copied: the record-field defect SEGFAULTS
rather than dropping silently - it only looks silent under `bucle run` - and the
`Grid(src)` crash reproduces, so `1-29` may let `1-27` stop refusing named types.

**Two phases were specified rather than queued:** `docs/references/phases/`
gained `buchar-1-28.md` (the destination-integrity defects `1-18F` left) and
`bucle-runtime-13.md`.

**Files changed** - `docs/todo.md` (sequencing rewritten, five new coded
entries, seven `OTHER` entries retired), `docs/done.md`,
`docs/languages/buchar/design_visions_and_plans.md` (six resolved gates),
`docs/references/architecture/bud_format_reference.md` (a source reference),
`docs/references/phases/buchar-1-28.md` and `bucle-runtime-13.md` (new),
`docs/references/phases/buchar-1-18.md` and `buchar-1-18f.md` (deleted), and the
phase index.

**Generated files regenerated** - `phase_index.md` only; no language product is
involved.

**Validated** - `python tests/docs/validate_agent_docs.py` passes, including
DT2's line cap, which rejected two entries until they were cut. Every code named
in the sequencing tables was cross-checked against the entries; that check found
`BUCLE/HARN-12B` scheduled after it had landed, and it was replaced.

**Remaining risk** - The wave tables are a plan, not a measurement: `1-32` and
`5-30` are gated and unschedulable until their gates open, and `6-1` is placed
late because it needs `1-30` and `1-31` landed rather than because anyone has
sized it. `docs/references/phases/bucle-harn-12b.md` specifies a phase that
landed on 2026-09-06 and should have been deleted under the same step 6; it was
left alone as another phase's residue.
