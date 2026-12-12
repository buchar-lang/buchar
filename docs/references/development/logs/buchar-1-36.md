<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-36 - `variant` and `assoc` as carried types

**Commit:** `f102d05d` (2026-09-09)

Made the two types `1-16` and `1-17` added coherent with the collections and
scalars around them, then carried both through `.bud`. Version 1 of the
container reserved `0x70 VARIANT` and `0x71 ASSOC` for exactly this, so both
nodes arrived with no header field, no flag, and no format version - which is
what reserving them in advance was for. Version 1's node vocabulary is now
implemented entire.

Three slices. `1-36A` is coherence and carries no format risk; `1-36B` and
`1-36C` are the two serializer halves. All five gates resolved to their
recommended option: DG-1-36-A/B/C/D/E all **A**.

**The tagged union's layout became a property of its type** (DG-1-36-A). Core
returned a hardcoded `{i64, [2 x i64]}` for every `TaggedUnion` - BUCHAR's ABI
written into core lowering, with nothing checking that an alternative fit inside
it. `sem::Type` now carries `taggedUnionPayloadBytes`, `ensureTaggedUnionType`
requires it and interns on it, `areTypesStructurallyEquivalent` compares it, and
`bir_type` builds the layout from it. `fixedStringCapacity` is the precedent:
core lays out what the language states. Core cannot derive it - BIR has no
compile-time `sizeof` - so the field is the honest form.

**The assoc's element-kind numbering was deleted rather than audited**
(DG-1-36-D). `buchar_assoc_new` dropped two parameters and
`assoc_resolve_elem_desc` went with them: the emitter already computed the
witness address the number stood in for. It was the only one of the four
collections to send a number across the ABI. The variant's tag order cannot be
deleted - the runtime must name an alternative to answer `.typename` - so it
became a sixth `check_vocabulary_agreement.py` check, covering the order across
three sources plus the payload width, which is the fit check in the only form
that can catch what it is for.

**`.bud` carries an `assoc`** (`1-36B`). Two children, key then value; payload a
`u64` count and interleaved key/value pairs, so a reader hands one completed
pair at a time to the language's own insertion. A repeated key is admitted and
the last occurrence wins (DG-1-36-C), stated in the format reference rather than
inferred: the container refuses what it cannot rebuild faithfully - a shared
leaf - and accepts what it can under a written rule. The read side uses
insert-or-replace, never the strict `buchar_assoc_insert`, which aborts the
process on a duplicate.

**`.bud` carries a `variant`** (`1-36C`). `u16 alternative_count` then children
in tag order, payload a `u64` tag and the active alternative; the tag is an
INDEX into the children, so a file names an alternative without naming a type.
`bucle_bud_walk_tag` bounds it before it selects anything - a fabricated tag
reaching a jump reads one alternative's bytes as another's, a type confusion no
checksum can see. The read arm builds into a scratch and commits once, as a
move, which gives `1-28`'s "a failed load leaves its destination as it found it"
for free.

**Files changed** — neutral `sem::Type`, helpers and core lowering; the `.bud`
container fragment and its ABI description; BUCHAR's collections runtime,
lowering, semantic hooks and module resolver; a new
`languages/buchar/sem/include/bucle/langs/buchar/sem/variant_type.hpp` giving
BUCHAR's alternatives and payload width one home, where the four-alternative
list had been written twice; the BUD format reference; the offline language
guide; the fixture generator and twelve new fixtures; four new compile cases and
`t942`, whose deferral assertions this phase retired twice.

**Generated files regenerated** — all three languages regenerated before the
first Dev build; no tracked generated product changed, and BUCHAR generation
stayed idempotent with all 66 indexed files matching the Stable tree. The
runtime ABI baseline was reharvested: three changes, all intended -
`buchar_assoc_new` loses two parameters, `buchar_assoc_reserve` and
`bucle_bud_walk_tag` appear.

**Validated** — BUCHAR compile parity 1023/1023 and hardcoded `--deep`
1023/1023; PASCALLI 104/104 and 36/36, BUBAS 18/18 and 16/16, BUCHAR frontend
2/2, all required because the change reaches `sem::Type` and core `bir_type`.
Vocabulary agreement 6/6 with four injected perturbations each caught; runtime
fragment mechanism, ownership invariant, `.bud` fast-path selection, fixture
reproduction and per-fixture obligation checks, ABI harvest and baseline,
generation idempotence, documentation validator and `git diff --check` all pass.
Every new case is heap-balanced, and no `expected.stdout.txt` outside the four
new cases changed by a byte.

**Remaining risk** — two conditions found on the merged baseline and left
standing, both reproduced on the pre-edit Stable binary. Fifteen deep goldens
were stale from a stdlib type-ordinal shift post-dating `BUCLE/DEEP-GOLDENS`;
the maintainer directed that all fifteen be re-recorded here, which they were,
parity-gated and with no observable-behaviour change. Separately, 98 of 1023
cases fail `--strategy parity --deep` with *hardcoded and dynamic deep artifacts
differ*, every one of them a case that imports a module or unit; behaviour
agrees everywhere and non-deep parity is green. That is a real P6 defect whose
shape points at P4, it predates this phase, and it needs one of its own - so
1-36's gate was `--strategy parity` plus `--strategy hardcoded --deep`. A third
finding is recorded and unfixed: `Op::FnAddr` on an undeclared name fabricates a
`void()` stub, which segfaulted the compiler when this phase first took a fixed
witness's address without declaring it.
