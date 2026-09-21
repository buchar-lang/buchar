<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# HEAPTRC Tier B — leak backtraces attributed to source (diagnostic regime)

**Commit:** (pending, 2026-07-27)

Tier B of HEAPTRC (see `docs/todo.md` → BUCLE infrastructure phases; builds on
Tier A). Adds `--heaptrc-trace`: each still-live block at program exit is printed
with a backtrace labelled with **our own function names**, so a leak points at
the code that allocated it (the diagnostic the 5-22 ARC leaks wanted). Example:
a PASCALLI `new` with no `dispose` inside a nested proc reports

```
HEAPTRC: memory leak: 1 block(s) still allocated at exit
  leaked block 00000204B3EF6EB0:
    at leakit
    at main
```

**DG-HT.4 resolved (Tier B spike):** source line info does not survive to the
alloc sites and, after the Tier A redirect, `malloc` lives inside runtime helpers
(not user code), so a compile-time site label would name the helper. Chosen
mechanism: **runtime backtrace, symbolized against a compiler-emitted function
table** — not an OS symbolizer.

**DG-HT.4a resolved: R2 (native runtime object) with own-table symbolization.**
Weighed under a cross-platform requirement: DbgHelp/DWARF are per-OS, need debug
info we do not emit, and resolve nothing for our non-exported functions. Since we
*are* the compiler, we emit the address→name mapping ourselves.

- **Native runtime** `src/compiler/backend/runtime/bucle_heaptrc_rt.cpp` — a
  standalone, C-style TU (no C++ runtime deps) linked into the *target program*
  under `--heaptrc-trace` (NOT into the compiler). Exposes
  `bucle_heaptrc_record/_forget/_report/_register_functions`. Keeps a fixed
  open-addressing `ptr → frames` table in static storage (its own bookkeeping
  never touches the heap and is a separate object, so it is invisible to the
  redirect). The only OS-specific piece is the flat stack capture
  (`RtlCaptureStackBackTrace`; `#elif __linux__/__APPLE__` → `backtrace`) — a
  one-line port. `report()` resolves each frame to the nearest registered
  function start (bounded by the next start / a size cap so CRT frames stay
  unresolved) and stops each trace at `main`.
- **Compiler side** (`installHeapTracking(module, HeapTrackMode)` in
  `llvm_runtime.cpp`): trace mode reuses the Tier A redirect but the wrappers call
  `record`/`forget` instead of bumping counters, emits a per-module
  `{function-address, name}` table plus a hand-built `llvm.global_ctors` entry
  that registers it (so unit modules register too), and calls the native
  `bucle_heaptrc_report` before every `main` `ret`.
- **Flag/link:** `--heaptrc-trace` implies `--heaptrc` and, at the EXE link step,
  adds the located `bucle_heaptrc_rt.lib` (CMake `STATIC`, copied next to the CLI
  exes; found via `BUCLE_HEAPTRC_RT` or exe-relative) plus `-defaultlib:kernel32`.

**Files changed.** New `src/compiler/backend/runtime/bucle_heaptrc_rt.cpp`;
`CMakeLists.txt` (`bucle_heaptrc_rt` STATIC + POST_BUILD copy);
`include/bucle/compiler/backend/runtime/llvm_runtime.hpp` (`HeapTrackMode` +
signature); `src/compiler/backend/runtime/llvm_runtime.cpp` (trace wrappers,
function table, ctor, mode branch); `include/bucle/compiler/backend/llvm/pipeline.hpp`
+ `src/compiler/backend/llvm/pipeline.cpp` (`linkObjects` extra objs/libs);
`include/bucle/cli/cmd/compile_engine.hpp` (`heaptrc_trace`);
`src/cli/cmd/compile_engine.cpp` (locate helper, `link_program`, mode select);
`--heaptrc-trace` in all four compile CLIs. **No generated files.**

**Validated (dev preset).** PASCALLI `new`-only → `at main`; nested-proc leak →
`at leakit / at main` (multi-frame user resolution); `new`+`dispose` → silent;
BUCHAR string concat under `--heaptrc-trace` → `foobar`, silent (ARC balances).
Tier A `--heaptrc` balance path unchanged. OFF-regime byte-identity intact:
**PASCALLI sem OK** (IR goldens), **BUCHAR compile OK**, **BUBAS compile OK**.

**Remaining risk / residuals.** Function-name granularity, **not `file:line`**
(needs a future debug-info-emission phase; the own-table can be extended or an OS
symbolizer swapped in then). Windows capture implemented; Linux/macOS `backtrace`
branch is written but unvalidated (no non-Windows build here). Frame resolution
is size-less (nearest-below + next-start/size-cap bound), so a rare CRT frame can
mis-resolve — mitigated by stopping traces at `main`. Live-block table is fixed
(64K slots, 16 frames) with tombstones; heavy alloc/free churn can trip the
overflow guard (reported, some blocks untracked). Report still fires before
`main`'s `ret` (Tier A residual: `halt`/`exit()` unreported; `atexit` follow-up).
