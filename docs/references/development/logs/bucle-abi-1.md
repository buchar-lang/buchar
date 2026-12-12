<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/ABI-1 - ten runtime descriptions use a `state` the audit rejects

**Commit:** `9ee576d4` (2026-09-03)

`bucle_abi.json` described the ten `bucle_bud_walk_*` callbacks with
`"state": "pure"`, a word absent from `check_runtime_abi.py`'s `STATE` set, so
the ABI audit failed on all ten and had done since `BUCHAR/1-18E` (`bf710444`)
added them. Ten one-word edits, in two values rather than one.

**Decision gate - what the word meant.** The entry offered two readings and
neither survived contact with the bodies. `pure` cannot have meant "no state
and no side effects", because every one of the ten mutates the `BudWalk` it is
handed. And `"none"` for all ten - the entry's likely intent, and the reading
that makes this a uniform edit - is false for five of them: `bud_walk_bytes`,
`bud_walk_narrow`, `bud_walk_count`, `bud_walk_str` and `bud_walk_shared` all
reach `bud_walk_move`, which is `bucle_rt_file_write`/`_read` on `w->stream`.
Writing that as "pure over its arguments" would have converted a red the
project knew about into a green claim it would have believed. The maintainer
selected the third option: classify each symbol by what its body actually
touches, using the vocabulary exactly as `runtime_abi.schema.json` already
defines it, and add no word to it.

* `crt` - `bud_walk_bytes`, `bud_walk_narrow`, `bud_walk_count`,
  `bud_walk_str`, `bud_walk_shared`. Each moves payload through the stream, so
  each reaches stdio. This is also what the other 22 `bucle_bud_*` symbols
  already say, for the same reason.
* `none` - `bud_walk_enter`, `bud_walk_leave`, `bud_walk_failed`,
  `bud_walk_shared_at`, `bud_walk_shared_note`. Each touches only the walk
  reached through its argument: a depth counter, a latched status, or the
  identity table.

**Two readings of `none` the corpus settled, not this phase.** Both are
precedent a future description author needs and neither is written down outside
the descriptions themselves. First, **allocation is not `crt`**:
`bucle_string_arc_from_bytes` and `bucle_string_view_concat` both allocate and
both say `none`, which is what puts `bud_walk_shared_note`'s identity-table
`realloc` on the `none` side. Second, **a constant memo is not `module`**: the
five stream primitives fill the file-static `kBudCrcTable` through
`bud_crc_init`, and `bucle_bud_rt.c` argues at its own point of definition that
this is a pure function's memo rather than state a handle's behaviour depends
on - every writer writes identical bytes and no observable behaviour depends on
whether it has been built. The classification honours that argument instead of
re-opening it.

**The field is a claim, not a mechanism.** `state` has exactly one consumer:
the vocabulary check in `check_runtime_abi.py`. `gen_runtime_abi.py`,
`harvest_runtime_abi.py`, `check_runtime_fragments.py` and
`check_runtime_ownership.py` never read it. Regenerating `bucle_rt_abi.h` and
`bucle_rt_decls.hpp` from the description before and after the change produced
byte-identical headers, so no rebuild was required to establish that the change
cannot reach code. That is what made a same-day fix appropriate for a field
whose whole value is that a reviewer can check it against a body.

**Files changed**

* `src/compiler/backend/runtime/bucle_abi.json` - ten `state` values, five to
  `crt` and five to `none`.
* `docs/todo.md`, `docs/done.md`,
  `docs/references/development/phase_index.md`.

**Generated files regenerated**

None in the tree. `bucle_rt_abi.h` and `bucle_rt_decls.hpp` are build-directory
products of `gen_runtime_abi.py`, which does not read `state`; both were
regenerated into a scratch directory from the old and the new description and
diffed to prove it.

**Validated**

* `python tests/runtime/check_runtime_abi.py` - was `FAIL: 10 runtime ABI
  problem(s)`, now `OK: 478 described symbols agree with the 476-symbol
  baseline`. The ten were the audit's only failures, so it now gates.
* `python tests/runtime/check_runtime_fragments.py` - mechanism holds.
* `python tests/runtime/check_runtime_ownership.py` - invariant holds.
* `gen_runtime_abi.py` run over both revisions of the description - headers
  byte-identical.
* `python tests/docs/validate_agent_docs.py` and `git diff --check`.

**Remaining risk**

Nothing verifies that a `state` value is *true*; the audit checks only that the
word is in the vocabulary. This phase is the second time that has mattered -
the first was the red itself - and a description that says `none` where the
body reaches stdio would now pass. Establishing the claim mechanically means
reading a fragment's call graph, which is a checker of its own and was not
attempted here.

The two `none` readings above are recorded in this entry rather than in
`runtime_abi.schema.json`, where the vocabulary is defined and where the next
description author would look. Writing one clarifying sentence into
`stateClass`'s description was deliberately out of scope: the gate selected the
option that changes neither the enum nor the schema.
