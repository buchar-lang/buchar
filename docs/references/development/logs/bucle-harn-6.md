<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-6 - a golden may not name the directory it was recorded in

**Commit:** `88a6d05d` (2026-08-24)

**Reconstructed 2026-08-27 from the commit, by maintainer exception to DT5.**
The commit carried a subject and no body, and the phase landed without a
`done.md` entry - which is what let `BUCLE/HARN-9` be opened under the same code
three days later. Everything below is read off the diff. Nothing here records
what was believed, run, or considered at the time, because nothing does; the
`Validated` section says so rather than inventing it.

## The defect

Two absolute paths reached captured output, and both were recording-machine
state rather than compiler behaviour.

The **worktree root**, through a compiler diagnostic. A PASCALLI `expect_error`
golden carried the recording worktree's full path, so it passed in exactly that
one directory and failed in every other checkout.

The **CMake build directory**, through the `!DIFile(directory:)` debug metadata
that embedded runtime-fragment bitcode carries into every module it is linked
into. That one also differs between the Dev and Stable presets, so a `--deep`
`expected.ll` recorded under one preset could not be reproduced by the other
even in the same worktree:

```llvm
!1 = !DIFile(filename: "E:/Pavel/Sandbox/buchar-claude/languages/buchar/runtime\\buchar_rt.c",
             directory: "E:\\Pavel\\Sandbox\\buchar-claude\\out\\build\\clang-release-dev-win")
```

## The fix

`normalize_roots` in `tests/harness/bucle_harness/process.py`, called from
`norm_text`. The placement is the whole design: `norm_text` is what produces
captured output *and* what reads goldens, so both tokens are substituted on both
sides of every comparison and a golden recorded before the change still matches.
`<repo>` was already `buchar.py`'s token for its compile logs, so the fix
generalized an existing spelling rather than inventing one; `<build>` is new.

Three spellings of the root, in order. LLVM IR escapes backslashes, so
`E:\\Pavel\\...` is a distinct string from `E:\Pavel\...` and is replaced first
because it does not contain the single-backslash form; the POSIX form follows.
The build directory is matched afterwards, against text that already reads
`<repo>`, and tolerates one or more separators because the doubled-backslash
form survives substitution as two characters.

The three frontend adapters each carried a drive-letter regex that reduced a
case path to a repository-relative one. `norm_text` now runs first, so the
drive-letter form no longer reaches them; each alternation gained `<repo>`
beside the old pattern, which means a golden recorded either way still matches.

## What it deliberately did not do

The comment states the boundary: this normalizes the **observation**, not the
emission. Generated IR still names the build machine, which the deployment
concept forbids in a shipped package. That belongs to whoever owns fragment
debug info, not to the harness.

## The golden churn

109 files: 4 harness modules and 105 goldens. The 98 PASCALLI `expected.ll`
files each moved by exactly the one `!DIFile` line above.

The 7 BUCHAR goldens did not. They absorbed unrelated drift in the same pass:
`t583_libm_purity_cse`'s `expected.bir` moved from `@sin`/`@cos` to
`@bucle_math_sin`/`@bucle_math_cos`, which is `RUNTIME-7I`'s shared math
fragment, and `t585_arc_static_array_return`'s `expected.ll` moved on 1361
lines - the ARC type-descriptor and comdat reshaping, not a path. So six deep
goldens were re-recorded here rather than merely retokenized, and the commit
subject does not say so.

## Validated

Unknown, and not reconstructable. The commit carries no record of what was run,
and a `done.md` entry may not invent one.

What is verifiable today: the harness change is live and load-bearing -
`normalize_roots` is called on every comparison in the current tree - and the
104 `expected.ll` goldens it touched are, as of 2026-08-27, unreproducible for a
different reason (see `BUCLE/DEEP-GOLDENS`).

**Files changed.** `tests/harness/bucle_harness/process.py` (`normalize_roots`,
`_ROOT_FORMS`, `_BUILD_DIR_RE`, and the `norm_text` call site);
`tests/harness/bucle_harness/languages/buchar_frontend.py`,
`pascalli_frontend.py`, and `bubas_frontend.py` (one regex alternation each);
7 BUCHAR and 98 PASCALLI goldens.

**Generated files regenerated.** None. The commit touches no canonical language
input and no generator.

**Remaining risk.** The six BUCHAR deep goldens were re-recorded at 09:34 on
2026-08-24 under the clang-cl toolchain. `BUCLE/TOOLCHAIN` (`94eec847`) replaced
that ABI eleven hours later, at 20:56 the same day, and nothing re-recorded them
after it - so they carry MSVC-mangled symbols and `clang version 23.0.0` that
the current LLVM-MinGW clang cannot produce. This pass is the last time they
were touched, which makes the drift invisible in their history and is why it
took until `BUCLE/HARN-9` to notice. Filed as `BUCLE/DEEP-GOLDENS`.

The phase code was reused: `BUCLE/HARN-9` was opened as `HARN-6` against the
same code and recoded on 2026-08-27 once this entry's absence was traced. With
this entry present, the code resolves to one commit again.
