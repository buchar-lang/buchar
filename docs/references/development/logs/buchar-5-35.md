<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-35 - a module global may own a handle, and a null handle is readable

**Commit:** `78d204ed` (2026-09-30)

`var log: file = open(path, "write");` is now a legal module global, and
`var h: file;` - declared and never opened - is a state a program may read
rather than a segfault. The two are one phase because the second had to land
first: admitting the type to the global allowlists puts the easiest spelling
there is directly on top of whatever a null handle does.

| Spelling | Before | After |
| --- | --- | --- |
| `var h: file;` then `h.status`, anywhere | SIGSEGV | `io_invalid` |
| same for `binwriter` / `binreader` | SIGSEGV | `io_invalid` |
| same for `textwriter` / `textreader` / sockets | already correct | unchanged |
| `var log: file = ...;` at module level, exported | refused (sem) | opens in `<module>_init` |
| `var _log: file;` at module level, private | refused (lowering) | null, readable |
| `var g: rec_carrying_a_file = ...;` | accepted (t1128) | unchanged |

## The phase's stated defect was already fixed

`todo.md`'s entry described `<module>_init` leaking its ARC temporaries and
gave `var joined: string = "alpha" + "beta";` as the reduction. `BUCHAR/5-32`
closed exactly that on 2026-09-25, bracketing each deferred initializer with an
ARC temporary frame. `DOCS/UPDATE-27` created the `5-35` entry on 2026-09-29
from `5-31`'s *Remaining risk* list, which predates `5-32`, so the entry
inherited wording that was four days stale.

Measured on a regenerated Dev tree before any change: the named reduction is
`allocs=7 frees=7 live=0`, not the `7/3` the entry describes. Nothing was owed
there. What remained was the entry's second paragraph and the gate row
`todo.md` carried for it - whether a module may own a process-lifetime handle -
and that is what this phase is.

## A null handle is io_invalid, and three fragments had already decided so

The gate looked like a design question and was not one. Of the five resource
runtime fragments, **three already tested for null and already answered
`*_INVALID`**: `bucle_text_rt.c` (`return w ? w->status : BUCLE_IO_INVALID`),
`buchar_net_rt.c` (`BUCLE_NET_INVALID`), and `buchar_direct_rt.c`
(`if (!analysis || ...) return INVALID_INPUT`). `bucle_io_rt.c` and
`bucle_bud_rt.c` were the two that dereferenced instead. The answer was in the
tree three times over; two files had not been brought to it.

So the change is not a new convention but the two outliers joining the other
three, and the reasoning it rests on is the one `bucle_io_rt.c` already states
about closed handles, one level further out:

* **Null is not closed.** Closed means the handle was opened and its stream is
  gone - `io_closed`. Null means it was never opened at all - `io_invalid`.
  Folding them together would have had the sticky-status model report a close
  that never happened, and a program can now tell which of the two occurred.
* **There is nowhere to latch it.** `status` is a field of a payload that does
  not exist, so a null handle answers from the return value alone and forgets
  the call. A property answers the same neutral value its closed branch
  answers: `-1` for the two offsets, `1` for `eof`, `0` for a count.
* **The guard goes before the `!stream` test**, in every door, because that
  test is itself a dereference. That is the whole mechanical content of the
  change; `bucle_file_status` and `bucle_file_clear_status` additionally stop
  writing through `payload_of(handle)` directly.

Twelve doors in `bucle_io_rt.c` and seventeen in `bucle_bud_rt.c`.
`bucle_file_write_raw` needed none: it delegates to `bucle_file_write_bytes`.

## A module global may own a handle, because it already could

The gate as `todo.md` posed it was whether to narrow `is_global_storable`. The
survey answered it the other way, because the capability was already shipped:
`is_global_storable` admits a `Record`, so a module global whose record carries
an open `file` was accepted, opened in `<module>_init`, and released by
`<module>_final` - correct and heap-balanced, and `t1128` has covered it since
`5-32`. Only the plainest spelling was refused, by both allowlists and with a
diagnostic reading "not yet supported".

That made the record wrapper a bypass rather than a policy, so the real choice
was to sanction the capability or to delete one that worked. It is sanctioned.
A module that opens something in its initializer and lets `<module>_final`
release it is what `initialization:`/`finalization:` are for, and the failure
path was already sound - measured, not assumed: a failed `open` in a module
initializer yields a readable handle carrying the reason, `allocs=5 frees=5`,
not a null and not a trap. Narrowing would have removed `t1128`'s working shape
to buy consistency in the direction that subtracts a feature.

`TypeKind::Resource` is therefore class 1 in both allowlists - one ARC-owning
pointer, released once in `<module>_final`. Verified in the emitted IR: the
module's `_final` loads the global and calls `bucle_arc_release`, which runs
the descriptor's destructor and closes a file the program never closed.

**It is the one class-1 kind that legitimately stays null**, and that is an
exception to `5-24`'s reason rather than to its rule. `5-24` constructs an
empty `list` or `string` at declaration because a null collection is a
dereference waiting to happen. There is no default-constructed open file,
socket or stream - a handle exists because something opened it - so
`emit_class1_default_value` has no resource arm, returns `kNoValue`, and the
global stays null. Adding one there would be the defect rather than the fix: it
would open something nobody asked to open. The site carries that reasoning.

## Files changed

* `src/compiler/backend/runtime/fragments/bucle_io_rt.c` - null guards on the
  twelve `file` doors, plus the convention stated in full beside `payload_of`.
* `src/compiler/backend/runtime/fragments/bucle_bud_rt.c` - the same for the
  seventeen `binwriter`/`binreader` doors, with a shorter note referring to it.
* `languages/buchar/sem/src/module_resolution_pass.cpp` - `is_global_storable`
  admits `TypeKind::Resource`.
* `languages/buchar/lowering/src/lower_ops.cpp` - `storage_class` returns 1 for
  `TypeKind::Resource`; `emit_init`'s class-1 arm records why a resource global
  is the one that may stay null.
* `tests/buchar/cases/compile/t1154_null_handle_is_readable` - new; every
  family's never-opened state, including the two that were already correct.
* `tests/buchar/cases/compile/t1155_module_global_bare_handle` - new; a bare
  handle global exported and private, read across an `import`.
* `tests/buchar/cases/frontend/guide/ai220_the_handle_carries_its_own_status`
  and `ai143_module_and_exported_declaration` - the two guide snippets that
  carry the new behaviour.
* `docs/languages/buchar/authoring/buchar_ai_guide_master.md` - two lines; the
  snippets carry the rest, which is also what kept the guide under AG2's prose
  ceiling, where it had 0.4 lines of headroom.
* `docs/languages/buchar/design_visions_and_plans.md` - the resolved gate and
  its reasoning (DT4).
* `docs/todo.md` - `5-35` removed, its gate row removed, class L's active
  member cleared, and the null-handle convention kept as a standing constraint
  on BUCHAR-5 (DT3).

## Generated files regenerated

* All three language trees regenerated before the first Dev build, per the
  stale-tree rule. Nothing needed submitting: the change is handwritten
  language source and core fragments, and
  `idempotence --language buchar --build dev` reports the 66 indexed files
  already matching the stable tree.
* `docs/languages/**` guides re-rendered with `render_snippet_docs.py`.

## Validated

* `cmake --build --preset build-llvm-mingw-release-dev` and
  `build-llvm-mingw-release-stable`: both clean, no warnings.
* `test.py run buchar compile --strategy parity --jobs auto --build dev`:
  **1229/1229** - the 1227 that stood at `1-44` plus the two new. The full
  suite rather than a filter: the fragments are core and reach every language.
* `test.py run buchar compile --strategy hardcoded --jobs auto --build stable`:
  **1229/1229**. Stable compiles the same core fragments from the submitted
  language tree, so it is the second configuration the guards have to hold in,
  not a repeat of the first.
* `buchar frontend` 201/201; `pascalli compile` 264/264;
  `pascalli frontend` 79/79; `bubas compile` 145/145; `bubas frontend` 30/30.
  The three other languages because `bucle_io_rt.c` and `bucle_bud_rt.c` are
  BUCLE's, not BUCHAR's.
* **Negative-tested against the pre-change Stable tree.** `t1154` fails there
  with "hardcoded execution failed" - the segfault - and `t1155` fails with
  `unknown identifier 'log'`, the allowlist refusal. Each new case reproduces
  the defect it pins rather than merely passing beside it.
* **Verified from a shell, not only through the harness.** Every family probed
  directly under `--heaptrc`: all five io families answer `io_invalid` at
  `allocs=0 frees=0` - a handle nobody opened has no box - and both socket
  families answer `net_invalid`. A module global handle left unclosed is
  `allocs=5 frees=5 live=0`, and its `<module>_final` was read in the emitted
  LLVM IR rather than inferred from the census.
* `check_runtime_fragments.py`, `check_runtime_ownership.py`,
  `check_runtime_abi.py` (537 described against the 532-symbol baseline),
  `check_vocabulary_agreement.py`, `check_license_headers.py` (3802 files),
  `check_buchar_socket.py --build dev` (all six properties),
  `validate_agent_docs.py`, `test.py idempotence --language buchar`,
  `git diff --check`.

## Remaining risk

* *`t1154` carries no heap-balance marker, deliberately, and the harness is
  why.* A program that opens nothing allocates nothing, so a balance over it is
  `0/0` and asserts nothing; the harness rejects exactly that marker and was
  right to. The lifetime claim in this phase belongs to `t1155`. What `t1154`
  proves is that each door answers, not that anything was freed.
* *The null guards are a convention held by reading, not by a mechanism.*
  Nothing makes a new resource family or a new door on an existing one test for
  null before it tests the stream. Five fragments keep it and `todo.md` carries
  it as a standing constraint on BUCHAR-5, which is the same standing
  obligation `5-32` left for `emit_init`'s arms. A checker over the fragments
  could assert it and none exists.
* *A resource global that is never opened is indistinguishable from one whose
  open failed and was then released*, since both read `io_invalid` - the failed
  one latches its real category, but only while its box is alive. No case
  exercises that sequence.
* *The two `direct_*` handles are storable module globals now and nothing
  exercises them as such.* They have no member surface, so `t1154` cannot probe
  them the way it probes the other seven; their runtime was read and is already
  null-safe, but that is inspection rather than coverage.
* *Guide prose sits on AG2's ceiling.* The BUCHAR guide was at 0.22991 against
  a 0.23 ceiling before this phase and is just under it after. The next
  sentence anyone adds fails the check, and moving content into snippets is the
  only headroom left.
