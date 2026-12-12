<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-9 - appending to a string grows it in place

**Commit:** `f3711ec5` (2026-10-10)

`s += t` and `s = s + t` built a new string and copied both operands, so a
string built by appends was quadratic: `BUCHAR/BENCHMARK-2` measured 4.2 s for
16 667 appends of a 60-byte line. Both spellings now append through a shared
algorithm that writes in place when nothing else holds the string. Appends are
amortised constant time: 10 000 000 one-byte appends take 0.04 s.

## The gates

Both resolved by the maintainer before implementation; the reasoning is in
`docs/languages/buchar/design_visions_and_plans.md`, *Appending to a string*.

- `DG-6-9-A` - the append is a shared algorithm in BUCLE's string fragment,
  over a sixth adapter, rather than copy-on-write in BUCHAR's fragment alone or
  copy-on-write with every borrow made to retain.
- `DG-6-9-B` - `s = s + t` appends too, when the target is the left operand of a
  top-level `+`.

## What the survey found first

An assignment shares a string's payload: `t = s`, a list append, a record
field and a returned value each retain it rather than copy it. `+=` kept value
semantics only because it always built a new string, so an in-place append
must test that nothing else holds the payload. The reference count is that
test, with one gap. A `for` source and a plain parameter borrow the payload
without retaining it, so the count reads 1 while a borrow is live. Before this
phase that gap was a use-after-free: `for c in y: y += "-"` released the
payload the loop was still reading, and printed freed bytes. Three defects
were recorded:

- `1-57` - `insert` and `delete` write through a shared payload, so
  `var t = s; insert("!", s, 1)` changes `t`.
- `1-58` - an unretained borrow is freed by a reassignment of its source.
- `1-59` - `+=` on a module global inside a `def` stores nothing, for every
  kind: `impl_buchar_lower_aug_assign` finds no slot until
  `impl_materialize_global_slot` creates one.

## The algorithm

`bucle_string_arc_append(s, data, length)` consumes the caller's reference and
returns the handle to store in its place. If the count is 1, it grows the
buffer to at least double its capacity through `bucle_string_arc_reserve` and
writes in place. Otherwise it concatenates into a fresh string through
`bucle_string_view_concat` and releases the old one. A source inside `s`'s own
buffer (`s += s`) is held as an offset across the reallocation and moved
rather than copied. A null handle is the empty string, which PASCALLI's
strings can be.

The core fragment is linked whole, so every language that links it defines
the new adapter: BUCHAR forwards to `buchar_string_reserve`, and PASCALLI
reallocates its payload. BUBAS links the fragment for no symbol and defines
none of the adapters. The append calls `bucle_arc_refcount`, which no program
had emitted before, so its `coverage: untested` marker is gone.

## The lowering

The string arm of `buchar_lower_aug_assign_as_binary` appends for an ARC
`string` target. A `string[N]` target keeps the concatenation, whose result
the fixed-string arm copies into the inline bytes. `impl_buchar_lower_assign`
recognises `s = s + t` through `buchar_self_append_operand` and takes the same
path. `buchar_record_slot_address` serves a `ref string` write-through, and
`impl_materialize_global_slot` serves a module global inside a `def`.

The operand is evaluated before the target is loaded. A number is stringified
as 5-16 does for the binary form. A `char` sits in a two-byte buffer hoisted
to the entry block, so a loop of ten million `s = s + c` does not grow the
stack. `s += c` is `1-55`'s and still fails as before: the `+=` arm does not
admit a `char`. Both pipelines call the same two functions, so they agree by
construction.

## Measurements

One machine, at `-O 2`, run interleaved with the unchanged Stable build.

| Loop | Stable | Dev |
| --- | --- | --- |
| 100 000 x `a += "C"` | 0.349 s | 0.0095 s |
| 100 000 x `b = b + c`, `c` a `char` | 0.264 s | 0.0004 s |
| 16 666 x `d += line`, 60 bytes, ~1 MB | 0.932 s | 0.0008 s |

At 1 000 000 and 10 000 000 each Dev figure grows tenfold, so the cost is
linear. `a += "C"` is the slowest of the three because it builds the literal's
string on every iteration. `knucleotide` at 1 000 000 bases, run Stable, Dev,
Stable, Dev, kept its timed kernel at about 1.1 s, because the kernel does not
append. Its process column fell from 4.54 s to 3.48 s, which is the input-reading
loop of line appends.

## Files changed

- `src/compiler/backend/runtime/fragments/bucle_string_rt.c` -
  `bucle_string_arc_append`.
- `src/compiler/backend/runtime/fragments/bucle_rt_string.h` - the sixth
  adapter in the protocol's list.
- `src/compiler/backend/runtime/bucle_abi.json` - `string_arc_append`,
  `string_arc_reserve`; `arc_refcount` loses `coverage: untested`.
- `src/compiler/backend/runtime/runtime_fragment.cpp` - the core fragment
  provides `bucle_string_arc_append`.
- `languages/buchar/runtime/buchar_string_rt.c`,
  `languages/buchar/lowering/src/buchar_runtime.cpp` - BUCHAR's
  `bucle_string_arc_reserve` and its `provides` entry.
- `languages/pascalli/runtime/pascalli_string_rt.c`,
  `languages/pascalli/lowering/src/pascalli_runtime.cpp` - PASCALLI's.
- `languages/buchar/lowering/src/lower_ops.cpp` -
  `buchar_string_append_view`, `buchar_lower_string_append`,
  `buchar_self_append_operand`, the `+=` string arm and the assignment arm.
- `tests/buchar/cases/compile/t1209_string_append_in_place/`,
  `t1210_string_append_shared_payload/` - new, both heap-balanced.
- `tests/runtime/runtime_abi_baseline.json` - three symbols added.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-6-9-A and -B.
- `docs/visions.md` - the sixth adapter, one sentence.
- `docs/todo.md` - the two-worktree plan for the benchmark-derived queue,
  class S, defects `1-57`, `1-58` and `1-59`, the six-adapter constraint, a
  BUCHAR-6 constraint on in-place string writes; `6-9` removed.
- `docs/references/development/logs/buchar-6-9.md` - this log.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build, as
policy requires; no canonical input changed, so there is nothing to submit.
`bucle_rt_abi.h` was regenerated by the build from `bucle_abi.json`, and
`out/docs/phase_index.md` by `generate_phase_index.py`.

## Validated

- Dev and Stable builds: clean, no warnings.
- `test.py run buchar compile --strategy parity --build dev`: 1292 passed,
  0 failed.
- `test.py run pascalli compile --strategy parity --build dev`: 264 passed,
  0 failed; `bubas`: 145 passed, 0 failed.
- `t1209`, `t1210`, `t1136` and `t1129` under `--strategy parity --build
  stable`: 4 passed.
- `test.py idempotence --language buchar --build dev`: OK.
- `check_vocabulary_agreement.py`, `check_runtime_fragments.py` and
  `check_runtime_ownership.py`: pass.
- `harvest_runtime_abi.py --check-baseline` reported exactly the three
  additions before `--write-baseline`. `check_runtime_abi.py`: 544 described
  symbols agree with the 540-symbol baseline.
- `check_reproducible_paths.py --tracked`: 0 files. `--build dev` fails on two
  files under `out/package/`: `ISScript.iss` and `buchar_sandbox.wsb`, from an
  earlier packaging run in this worktree. This phase wrote neither.
- `knucleotide/run.py` at 1 000 000 bases on both trees: every lane agrees with
  its reference.
- `validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- **The reference count is not exact.** An append through a `ref` to storage
  that a plain parameter also borrows is now visible through that parameter;
  before, the parameter read freed memory. `1-58` owns closing it.
- **PASCALLI defines the adapter but does not call the append.** Its own
  `s := s + t` still concatenates, and its `bucle_string_arc_reserve` is
  exercised by no PASCALLI case, only by the fragment audit's link.
- **`s = s + a + b`, `s = t + s` and a `string[N]` target still concatenate.**
- **One fewer copy changes no output**, but a program that kept an unretained
  view of a string across its own append could now see the new bytes.
- **The figures are one machine's.**
