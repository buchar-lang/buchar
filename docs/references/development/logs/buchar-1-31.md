<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-31 - narrow elements in the two sparse collections

**Commit:** `1c7212cf` (2026-09-08)

`sparsearray[uint8, n]` and `sparsematrix[int16, n, n]` are ordinary types now.
DG-1-23-A refused them because the sparse payload described an element by its
numeric DOMAIN alone: `sparse_domain_elem_size` answered 8 or 16, and
`value_at` / `set_value_at` / `add_values` / `value_is_zero` each moved one
`int64_t` or one `double`. That is the model this phase widened to (domain x
declared width x signedness), which is what every other collection already
obeyed.

**One description, one parameter.** The three facts travel as one packed `i64`
per element - domain in bits 0..7, declared storage bytes in bits 8..15, an
unsigned flag in bit 16 - which is exactly what the two `finalize` domain tags
already were, so the ABI signature did not change and no harvested baseline
moved. A parameter per fact would have said the same thing in three places and
let two of them disagree. The width comes from core's new
`impl_scalar_storage_bytes`, which is the same number the layout sites stride
the buffers at; the alternative was a second width model in BUCHAR lowering, and
a buffer whose stride and whose description disagree is precisely what
DG-1-23-A refused the type over.

**The narrow rule is stated once.** `sparse_narrow_integer` answers what a store
into `elem.size` bytes leaves behind and what the next load out of them
produces, so both directions get the same answer by construction. The
duplicate-merge overflow width falls out of it: a merged sum wraps at the
declared width because the store truncates there, and the sum is narrowed in
flight as well so the zero test that drops a cancelled entry sees the number the
program will. Loads copy through a same-width object rather than into the low
bytes of an `int64`, which keeps them endian-neutral.

**Two corrections the widening exposed.** `convert_value` widened an integer to
a double through a signed conversion, which is wrong for an unsigned element at
the full width - a `longword` above `INT64_MAX` read as negative - and the model
now carries the signedness that fixes it. Larger: both `.bud` element-code
sites answered `I64` for a narrow SIGNED element, because BUCHAR spells `int8`
as an `Integer` of `intWidth` 8 and only the unsigned spellings reach the
width-aware arm. One stored byte was described as eight, so `savebin` of
`dynarray[int8, 4]`, `array[int32, 3]` or any narrow signed element refused its
own value - loudly, with `io_*`, never silently. Narrow sparse would have hit
the same path, so it is fixed here: `Integer` joins the width-derived arm at
both sites. No valid file could hold the old codes, because the save that would
have written them failed, and no golden or fixture used a narrow signed element.

**Files changed** - `languages/buchar/runtime/buchar_sparse_rt.c` (element
descriptor, narrow load/store/wrap helpers, and the five `finalize` sites);
`languages/buchar/runtime/buchar_abi.json` (the two `finalize` parameters and
their contract); `languages/buchar/lowering/src/lower_ops.cpp` (the element tag
and the `.bud` element code); `languages/buchar/sem/src/json_hooks.cpp` (the
refusal removed, and `.add` / `.update` judge a constant by range as every other
site does); `src/compiler/lowering/ops/lower_ops.cpp` and
`include/bucle/compiler/lowering/ops/lower_ops.hpp`
(`impl_scalar_storage_bytes` exported, `bud_scalar_code` corrected);
`t970_narrow_sparse_element_errors` replaced by `t970_narrow_sparse_elements`
plus three new parity cases `t971_narrow_sparse_finalize`,
`t972_narrow_sparse_access` and `t973_narrow_sparse_bud_roundtrip`; the BUCHAR
AI guide, the BUCHAR design record, the `.bud` format reference, and the phase
tracking documents.

**Generated files regenerated** - the BUCHAR, PASCALLI and BUBAS Dev generated
trees were refreshed before the first Dev build and again after the change;
`bucle submit --language buchar --what all` promoted 66 indexed files and
changed no tracked product, because the canonical grammar and JSON did not move.
`docs/references/development/phase_index.md` was regenerated after closure.

**Validated** - `cmake --build --preset build-llvm-mingw-release-dev` and
`cmake --build --preset build-llvm-mingw-release-stable` both pass with no
warning. Complete BUCHAR compile parity passes 1,016/1,016 and BUCHAR frontend
2/2; PASCALLI compile 102/102, BUBAS compile 18/18 and BUBAS frontend 16/16 pass
under parity, which is what a core lowering change owes. The four new cases were
accepted through the parity-gated golden path and pass again under `--deep`,
where the harness reports no semantic, BIR or LLVM golden for any of them as a
visible SKIP. The 42-case sparse family, the four new cases included, also
passes parity against the STABLE tree, so both source selectors agree.
`check_direct_providers` passes every lane, which is the sparse subsystem's own
audit. BUCHAR generation is idempotent and all 66 indexed files match the Stable
tree. `check_runtime_abi` reports 490 described symbols agreeing with the
488-symbol baseline, `check_runtime_fragments` and `check_runtime_ownership`
hold, and `check_dynamic_loader` passes. Every probe was also run as a linked
EXE from the shell under `--heaptrc`: stdout is identical to the JIT's, each
exit status is 0, and each census is balanced - the harness cannot see a
teardown crash, so that check is separate.

**Remaining risk** - none known in the widened model. A finalisation whose
destination element is narrower than its source is refused rather than
truncated, because the element check is the same `buchar_types_compatible` rule
ordinary assignment uses; verified directly, `sparsematrix[int8, 2, 2]` from a
`sparsearray[int, 2, 2]` is a located diagnostic. A scalar `quantity` element
takes the new width helper's eight-byte arm and round-trips, and the array
spelling that would have been wider than one scalar is retired at the surface,
so no sparse element reaches the numeric core wider than it describes. The
`.bud` `CHAR` conversion remains written and unexercised, and its ownership now
sits in the format reference rather than in `todo.md`.
