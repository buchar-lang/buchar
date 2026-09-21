<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-4 - test infrastructure and JIT execution after the LLVM-MinGW ABI migration

**Commit:** `db277b05` (2026-08-25)

`BUCLE/TOOLCHAIN` moved the compiler to a self-hosted LLVM-MinGW toolchain and
the clang-cl presets were deleted. Everything that names a preset, a build
directory, or a host toolchain by hand was left behind, and one whole execution
mode had never run under the new ABI at all. This phase is the sweep.

## Binary discovery

Nine scripts hard-coded `out/build/clang-release-dev-win` and
`out/build/clang-release-win`, so every harness entry point reported "bucle
executable not found" against a tree that had just been built. All nine now name
`out/build/llvm-mingw-release-dev-win` then `-stable-win`, preserving the
dev-before-stable preference. The clang-cl directories were **removed** rather
than kept as fallbacks: after an ABI move, a leftover MSVC-ABI `bucle.exe` in a
stale build tree is exactly what must not be picked up silently, and `BUCLE` in
the environment still overrides everything.

`tests/harness/python/run_run.bat` and `run_update_golden.bat` pinned `BUCLE` to
the stable clang-cl path outright, defeating discovery; the override is gone and
discovery applies.

`check_gr0_configure_baseline.py` configures by hand rather than through
`cmake --preset`, because a preset fixes one binary directory and one
source-selector set while the check needs several of each. It restated the
clang-cl toolchain in five literals. It now reads the toolchain out of
`CMakePresets.json` - the compiler, archiver, make program, `LLVM_DIR`/`LLD_DIR`,
`BUCLE_TARGET_SYSROOT_SOURCE`, and the preset's `PATH` prefix - so the next
toolchain move reaches it by editing presets alone.

## Agent policy

`AGENTS.md` and `CLAUDE.md` rule 6 and the `Build and validation` command block
named the deleted presets, which is a rule an agent cannot follow. Both mirrors
now name `llvm-mingw-release-dev`/`-stable` and state why the clang-cl pair is
gone. Two documentation-only leftovers went with them: `docs/todo.md` and
`docs/references/phases/bucle-toolchain.md` still asked a future agent to verify
`clang-cl-release (buchar/stable)` under `TOOLCHAIN` T4, and `docs/visions.md`
still said the compiler "may be built with MSVC clang-cl or with a self-hosted
LLVM-MinGW toolchain".

## A fragment could be skipped whole

`--check-runtime-fragments` reported `buchar_string_eq` as a symbol the host must
supply. The fragment defines it - `llvm-nm` on the freshly built bitcode shows
the body - and `buchar_string_rt` lists it in `provides`.

**Root cause.** `fragmentAlreadyLinked` read *one* provided symbol carrying a
body as proof the fragment had been linked. A provided name is not necessarily
one fragment's own: the five-symbol ARC string adapter is defined once per
language, by whichever string fragment owns that language's layout, so
`pascalli_string_rt` and `buchar_string_rt` both provide
`bucle_string_arc_from_bytes` and the four beside it - the only five symbols any
two fragments share, confirmed by `llvm-nm` across all fourteen. Registry order
put PASCALLI first, its link defined the adapters, and `buchar_string_rt` then
answered "already linked" and was skipped whole. Every symbol it alone provides -
some twenty-eight of them - was left undefined; `buchar_string_eq` was simply the
one another fragment still called, so it was the one that surfaced.

**Fix.** The question is asked the other way round: a fragment is linked when
*every* symbol it provides has a body. Linking is whole-fragment, so that is what
a completed link leaves behind, and internalization changes a provided symbol's
linkage but never its body, so a linked fragment still answers on the second
pass. A false positive would now require another fragment to define the whole of
this one.

A program is single-language, so only the audit - which declares the entire
registry at once - could reach the bad state, and no program miscompiled. It is
the mechanism's own audit, so a false answer there is a defect regardless.

## JIT execution, which had never run

Every JIT-executed program failed to materialize with `Symbols not found:
[ __main ]`, in all three languages, `bucle run` included. LLVM's code generator
inserts a call to `__main` at the top of any function literally named `main` when
the triple is `*-windows-gnu`; `llc` over a two-function module shows `main`
acquiring the call and `bucle_main` beside it not. An `--emit exe` link answers
it from libmingw32, which is why every compile suite stayed green while the JIT
was completely dead.

Resolved as decision gate **DG-TC-D** (`docs/visions.md`; `TOOLCHAIN` T5 in
`docs/references/phases/bucle-toolchain.md`): the JIT defines the
compiler-support symbols itself, each according to whether its work exists there.

- `__main` is an empty body. Its work is to walk the `.ctors` section crtbegin
  builds, and the JIT domain has none - a module arrives as IR, and the only
  constructor a BUCLE program can carry, `--heaptrc-trace`'s function-table
  registration, arrives as an `llvm.global_ctors` entry that LLJIT's platform
  support runs from `jit->initialize()` before `main`. Verified both ways: an
  ordinary object has no `.ctors` section and a `--heaptrc-trace` object does.
  What this rests on is stated beside it - an object or archive carrying a real
  `.ctors` section must not be added to this JIT.
- `___chkstk_ms` is the real routine. It probes a frame larger than a page, which
  Windows requires to grow a thread's stack, so an empty body would be a stack
  overflow waiting for a large enough frame. The compiler is built by the
  toolchain it targets, so compiler-rt's copy is already in the process and
  declaring it takes its address. Four BUCHAR cases have frames that large.
- `putchar` and `puts` join the hand-defined `printf`. LLVM's library-call
  simplifier rewrites a `printf` whose format is a newline into `putchar`, and
  one whose format is a literal ending in a newline into `puts`. Left to the
  process search, they gave the program two standard outputs with independent
  buffers: PASCALLI's `write(1); write(2); writeln(3)` printed its digits through
  one and its newline through the other, so `write_and_writeln_sequence` produced
  `123AB` followed by both newlines. Every route to standard output now ends in
  the same C runtime.

`check_runtime_fragments.py` states this as a named `COMPILER_SUPPLIED` category
rather than widening `ALLOWED_CRT`, which says what the *runtime* may ask the C
library for - nothing in the runtime asks for either symbol. The inline
`_fltused` exception moved into it; that marker belongs to the MSVC ABI and no
object has carried it since the target became MinGW-UCRT.

**Files changed.** `AGENTS.md`, `CLAUDE.md`, `docs/visions.md`, `docs/todo.md`,
`docs/references/phases/bucle-toolchain.md`,
`src/compiler/backend/llvm/jit.cpp`,
`src/compiler/backend/runtime/runtime_fragment.cpp`,
`tests/harness/bucle_harness/process.py`,
`tests/harness/python/harness_common.py`,
`tests/harness/python/check_gr0_configure_baseline.py`,
`tests/harness/python/run_run.bat`, `tests/harness/python/run_update_golden.bat`,
`tests/runtime/check_runtime_fragments.py`,
`tests/runtime/check_runtime_ownership.py`,
`tests/runtime/harvest_runtime_abi.py`, `tests/buchar/fmt/run_fmt.py`,
`tests/bubas/fmt/run_fmt.py`, `tests/pascalli/fmt/run_fmt.py`.

**Generated files regenerated.** `docs/references/development/phase_index.md`.
No language products were regenerated: nothing under `languages/` or `src/gen/`
was touched.

**Validated** on `llvm-mingw-release-stable`. Compile parity: BUCHAR 832/832,
PASCALLI 101/101, BUBAS 17/17. Frontend parity: PASCALLI 36/36, BUBAS 15/15,
BUCHAR 2/2. JIT execution, which previously failed everywhere: BUBAS 17/17,
PASCALLI 101/101, BUCHAR 831/832. `check_runtime_fragments.py` passes in full,
including `36/36 fragment externals resolve under JIT` - the historical figure,
restored. `check_runtime_ownership.py` holds; `harvest_runtime_abi.py
--check-baseline` matches at 293 symbols. `check_gr0_configure_baseline.py`
passes all four configures on the MinGW toolchain. `fmt` runners 6/6, 4/4, 3/3;
harness selftests 13/13; `validate_agent_docs.py` OK.

**Remaining risk.** The one JIT failure is `BUCHAR/DYNARRAYVALUEINIT-B3b-(2)`,
already open in `docs/todo.md`: `t288_collection_leaf_aggregate_element` prints
correct output and then segfaults. This phase adds one datum to it - it
reproduces under `bucle run` as well, so neither the AOT link nor the
executable's process teardown is involved.

Only the stable preset exists in this worktree, so nothing was validated against
a Dev build; the changed compiler sources are core and identical under both
source selectors. One full BUCHAR parity run reported `t483_save_standalone`,
`t484_save_load_roundtrip` and `t486_snapshot_render_roundtrip` failing dynamic
comparison; all three pass individually and the repeated full run was 832/832, so
a concurrent output-path collision between the only cases that write saved files
is the likely cause. Not filed - one observation.

Regenerating `phase_index.md` was required by the doc validator (DT7) and was
already stale on arrival: the committed index named `fc9cedce` as the newest
uncoded DOCS commit, while this branch's log order puts `7bbd2c04` first. That
one row changes with history topology and may move again on integration.
