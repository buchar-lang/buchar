<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# HEAPTRC Tier A — heap-balance leak check (diagnostic regime, `-gh` analogue)

**Commit:** (pending, 2026-07-27)

Tier A of the HEAPTRC phase (see `docs/todo.md` → BUCLE infrastructure phases):
a Free-Pascal-`Heaptrc`/`-gh` analogue that, in a diagnostic compile regime,
accounts for every heap allocation/free and warns at program termination if they
do not balance. Language-independent (all three languages inherit it) and fully
core — it reasons about CRT `malloc`/`free` block counts, no language policy.

**Realises DG-HT.1 Option C via a post-lowering redirect pass (no per-call-site
branching).** New core `installHeapTracking(llvm::Module&)`
(`src/compiler/backend/runtime/llvm_runtime.cpp`) runs **after**
`materializeBuiltinRuntime` and: (1) builds a `linkonce_odr`+COMDAT wrapper
(`bucle_heaptrc_malloc`/`_calloc`/`_free`/`_realloc`) for each CRT allocator
present in the module, each maintaining three process-wide counters
(`bucle_heaptrc_live`/`_allocs`/`_frees`, shared exactly like `bucle_arc_count`);
(2) redirects every non-wrapper caller of the raw CRT allocator to its wrapper
(the wrappers' own raw calls are skipped, so they still hit the real CRT); (3)
defines `bucle_heaptrc_report` (prints a leak warning to stdout iff live≠0) and
inserts a call to it before every `ret` in `main`. Because the redirect happens
only inside `installHeapTracking`, and that is called **only** when `--heaptrc`
is passed, the release regime emits byte-identical IR to before the feature
existed — no "confirm it inlines" caveat, no golden churn.

- **Single chokepoint, zero call-site edits.** The two allocation emission sites
  (the `getOrCreate{Malloc,Free,Realloc,Calloc}` CRT wrappers used by ARC +
  every language runtime, and PASCALLI's direct `Op::New`/`Op::Dispose`
  malloc/free in `bir_to_llvm.cpp`) are **untouched** — they still emit raw CRT
  calls, which the redirect pass repoints uniformly. PASCALLI `calloc` (a
  BUCHAR-local `getOrCreateCalloc`) is covered by the same module-wide redirect
  with no language edit.
- **Realloc accounting is balance-correct:** a block is born on
  `realloc(NULL, n≠0)` and dies on `realloc(p, 0)`; every other resize is
  net-neutral, so the original malloc/free +1/−1 pairing is preserved. `free`
  and `malloc`/`calloc` guard on null. A negative live balance would surface an
  over-release (double-free) as a bonus signal.

**Files changed.** `include/bucle/compiler/backend/runtime/llvm_runtime.hpp`
(+`installHeapTracking` decl), `src/compiler/backend/runtime/llvm_runtime.cpp`
(counters/wrappers/report + `installHeapTracking`; +`<llvm/IR/Instructions.h>`),
`include/bucle/cli/cmd/compile_engine.hpp` (+`heaptrc` option),
`src/cli/cmd/compile_engine.cpp` (conditional `installHeapTracking` after
materialization), and the `--heaptrc` flag in all four compile CLIs
(`src/tools/bucle/commands/compile_command.cpp` + the buchar/pascalli/bubas cut
CLI `compile_command.cpp`). **No generated files** (all handwritten; no
regen/submit — the feature is below BIR in the shared backend).

**Validated.** Manual end-to-end on the dev preset: PASCALLI `new`+`dispose`
(balanced → silent) vs `new`-only (leak → `HEAPTRC: memory leak: 1 block(s)
still allocated at exit (allocs=1, frees=0)`); BUCHAR three-string concat (ARC
path, `--heaptrc` → `foobar`, no warning → ARC scope-release balances, the 5-22
scenario). OFF-regime byte-identity confirmed by the full harnesses (none pass
`--heaptrc`): **PASCALLI sem OK** (LLVM IR goldens unchanged), **BUCHAR compile
OK**, **BUBAS compile OK**. (BUBAS *frontend* shows a pre-existing AST-dump
golden drift, reproduced with these source changes stashed against the same
binary — unrelated to HEAPTRC, which touches no frontend/parser path.)

**Remaining risk / residuals (Tier A scope boundaries).** (1) The report fires
before `main`'s `ret`; a program terminating via `halt`/`exit()` (unreachable
terminator, no `ret`) is not yet reported — an `atexit`-registered handler is the
follow-up. (2) Balance is **block count**, not bytes-exact (bytes-at-free needs a
per-pointer record — that is Tier B). (3) No false-positive baseline yet
(DG-HT.5 snapshot-delta): if any BUCLE program ever retains never-freed global
ARC/interned heap it would report a nonzero baseline; none observed in the
validated cases. (4) Warning goes to stdout (portable, harness-observable), not
stderr. **Tier B** (per-site leak tracing via `bir::Instr::dbg`) remains planned,
gated on the DG-HT.4 source-location spike.
