<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Back-end decisions

Resolved decision gates whose answer lives in the LLVM pipeline, the middle end
and the JIT. A record is appended and never rewritten; only its **Status**
changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## The middle end

### Middle-end optimisation and the purity channel

**Governs:** `src/compiler/backend/llvm/` · **Status:** in force

*Exists (BUCLE/OPT-1).* `OptLevel` selects a `default<On>` `PassBuilder` pipeline
shared by ahead-of-time emission and JIT execution, so `bucle compile` and
`bucle run` optimise identically. `O0` runs no middle end at all.

Optimisation and purity annotation are only useful together, and the measurement
that decided this is worth keeping: a pipeline without attributes buys nothing,
because LLVM may not merge two calls whose side effects it cannot rule out.

**The errno decision.** Marking `sin`/`cos` and the rest of libm `memory(none)`
is a claim that errno after a math call is unspecified — Clang makes the same
claim only under `-fno-math-errno`. BUCLE makes it, because it is the only option
that delivers anything. LLVM 23 offers an `errnomem` memory-effect location that
models errno honestly; measured on `sin(x)*cos(x) + sin(x)*cos(x)*sin(x)*cos(x)`:

| Attribute on `sin`/`cos` | `early-cse` | `default<O2>` |
| --- | --- | --- |
| `memory(none)` | **6 → 2** | **6 → 2** |
| `memory(errnomem: write)` | 6 → 6 | 6 → 6 |
| `memory(argmem: none, errnomem: write)` | 6 → 6 | 6 → 6 |

The mechanism is worth stating precisely, because the table understates what
survives. A call marked `memory(errnomem: write)` still *writes* memory, so it
bumps EarlyCSE's memory generation and invalidates every call result recorded
before it. Two identical adjacent calls therefore still fold — the second
matches the first before any other writer intervenes — but any other
errno-writing math call between them breaks the chain. That is exactly the
measured row above: the `sin`/`cos` calls are interleaved, so each `cos`
invalidates the preceding `sin`.

Realistic numeric expressions interleave math calls, so under `errnomem` the
fold survives only in the trivial adjacent-duplicate case and collapses in the
case worth optimising. `memory(none)` has no such fragility. The choice is
therefore effectively binary, and it was made in favour of the numerics.

**Where the claim is made.** Core never decides that a name is pure. The language
lowering states it (`pureFns` in `<lang>_lower.json`, a Tier-B parameter beside
the `builtinFns` name table), BIR transports it (`bir::Function::isPure`), and
`bir_to_llvm` realises it as `memory(none)` + `willreturn` + `nounwind` on the
declaration. Purity is a property of the declaration, not of a call site, which
is why it lives on `Function` rather than on `Instr`. LLVM's own libm inference
intersects rather than overrides, so the language's claim survives it.

A per-language decision follows from this and is not automatic: BUCHAR names the
libm set, while PASCALLI and BUBAS name nothing, because their math builtins are
their own runtime wrappers whose purity is a separate claim nobody has made.

`pureFns` reaches only the names in a language's `builtinFns` table, since that
is the table it annotates. `pow` is created directly by `emit_binary_op` for the
`^` operator and is not in that table, so it keeps LLVM's inferred
`memory(errnomem: write)` and the fragility above: `x^y + x^y` folds, while
`x^y + x^z + x^y` keeps all three calls. Extending the channel to it means a
`pureFns` parameter on the binary-op lowering, not a purity claim in core — core
already spells the name `pow`, which is an existing LA1 wrinkle, but it must not
also decide that the name is side-effect-free.

**Turning the optimiser on is a correctness event.** Undefined behaviour that a
non-optimising backend hides becomes visible the moment a pass exploits it.
Enabling the pipeline exposed exactly one: BUCHAR returned a static array as the
address of the callee's own `alloca`, dangling from the instant the callee
returned. The fix generalised the FS-7 hidden caller-provided destination
(sret-style) ABI from `FixedString` to `StaticArray` — the callee returns void
and takes the destination as a leading pointer; the caller allocates it. Any
future aggregate whose BIR type decays to a pointer needs the same treatment, and
the general rule is that a returned aggregate is copied into caller storage, never
aliased out of the callee frame.

### Range checks a loop bound does not prove - DG-6-8-A

**Governs:** `src/compiler/backend/llvm/` · **Status:** in force

**DG-6-8-A - how a loop stops checking extents its bound does not determine.
Resolved (BUCHAR/6-8): LLVM's inductive range check elimination, in core's
`-O 2` pipeline.** A 2-D stencil bounded by `u.dimensions(0)` checks every access
against `u`'s second extent and both of `v`'s, which the caller chose, so no
fact lowering holds can remove them. LLVM kept one branch per access, and the
loop stayed scalar.

- **(A) One check on loop entry, then an unchecked body.** Smallest, but a loop
  that would fail at iteration *k* fails before iteration 0, losing the output
  and writes of the iterations before it, and an access under `if` would report
  an error the program never reaches.
- **(B) IRCE, chosen.** It splits a loop into a main loop whose iterations
  provably pass every check, run without them, and checked pre- and post-loops,
  so a failing access fails at the same iteration as before. It is core, so
  every language's loops receive it, and it recognises any loop shape LLVM
  can, not only the ones lowering spells.
- **(C) Loop versioning in BUCHAR lowering.** One test before the nest selects
  an unchecked copy or the checked loop. Exact as well, and language-only, but
  lowering has never emitted a body twice, and it covers only `v + c` indices.

Four facts fix how (B) is wired. The first three were measured on `heat2d`,
the fourth on `lu`:

- **Where.** The peephole extension point is the only one at which the checks
  still read `i < extent`. Later, `IndVarSimplify` has rewritten them to
  `i == bound`, which IRCE does not recognise. Earlier, the loops are not
  rotated, and IRCE parses only a rotated loop, so `LoopRotate` runs first.
- **Not before inlining** (`BUCLE/OPT-5`). The first peephole round is the
  module's global cleanup, which runs before the inliner, while the checks are
  still calls to the runtime's accessors. There IRCE takes an inner loop's
  entry guard for the outer loop's only check and splits the outer loop by it.
  In a triangular nest, `for k: for j in range(k + 1, n)`, that guard,
  `k + 1 < n`, is what proves the inner loop's start below its bound, so the
  inner loop kept every check. IRCE skips that round; the rounds after inlining
  see every check and split the innermost loop first. They come before the
  pipeline's own `LICM`, so a bound read from a header, `range(a.dimensions(0))`,
  is still reloaded in the latch, and `LICM` and `EarlyCSE` run ahead of IRCE to
  make it the entry guard's value. Over the compile corpus the change took the
  loops IRCE splits from 177 clones to 321; the five functions that lost one
  had fewer checks left after, not more.
- **The profitability estimate is switched off.** It is static and refuses the
  outer loop of a nest whose checks sit in the inner one, which leaves the
  outer index's checks inside the inner loop and keeps it scalar. The estimate
  is a process-wide option only (`irce-skip-profitability-checks`), so it is
  set once, for every pipeline the process runs.
- **The pre-link half of LTO runs it too**, because the link-time half is LLD's
  pipeline and takes no extension.

The cost is code: `heat2d`'s `step` grows from 190 to 479 lines of IR. The gain
needs a vectorizer with a target, which every pipeline has since `BUCLE/OPT-2`
(DG-OPT-2-A). With `--lto`, `heat2d` runs at 1.1-1.2x C++, from 2.6-3.4x before.

### The middle end's target - DG-OPT-2-A and -B

**Governs:** `src/compiler/backend/llvm/` · **Status:** in force

**DG-OPT-2-A - what the middle end tunes for. Resolved (BUCLE/OPT-2): a
TargetMachine for the program CPU, with loop and SLP vectorization at `-O 2`
and above, as clang runs them.** `BUCLE/OPT-1` built the pipeline without a
target so that `bucle run` and `bucle compile` would optimise alike. A
`PassBuilder` without one answers every cost query generically, so both
vectorizers declined almost every candidate, and its default tuning leaves the
SLP vectorizer off. The options were measured by running BUCLE's own `-O 0` IR
through LLVM 22's `opt`, code-generating each result at `x86-64-v3`, smallest
of five:

| Program | C++ | before | (C) SLP alone | (B) target only | (A) target and SLP |
| --- | ---: | ---: | ---: | ---: | ---: |
| `nbody`, 5 000 000 steps | 0.254 s | 0.309 | 0.303 | 0.304 | 0.256 |
| `heat2d`, n = 300 | 3.4 ms | 9.0 | 10.0 | 3.8 | 3.8 |
| `heat2d`, n = 1000 | 77 ms | 131 | 151 | 83 | 88 |

- **(A) A target and SLP, chosen.** The only option that reaches C++ on
  `nbody`, whose `(x, y)` arithmetic is straight-line code the loop vectorizer
  never sees.
- **(B) A target only.** It vectorizes loops, so `heat2d` closes, and leaves
  `nbody` at 1.2x C++.
- **(C) SLP alone.** It gains nothing: SLP asks the same cost model, and a
  generic one prices no vector worth forming. `heat2d` is slower.
- **(D) Leave it.** The gap was the whole of `nbody`'s and most of `heat2d`'s.

**DG-OPT-2-B - which CPU `bucle run` tunes for. Resolved: the program baseline,
on both paths.** The JIT selects instructions for the host CPU, and
`bucle compile` for `x86-64-v3` unless given `--cpu native`.

- **(1) The program baseline on both paths, chosen.** `bucle run` and
  `bucle compile` still produce the same optimised IR, which is what OPT-1's
  generic tuning existed to guarantee. The JIT keeps selecting instructions for
  the host, so a machine without AVX2 runs the IR correctly, its 256-bit
  vectors split into SSE pairs.
- **(2) The JIT's host CPU.** `bucle run` would then match
  `bucle compile --cpu native` rather than the default, and the two commands
  would no longer optimise alike.

**One builder makes every pipeline.** The per-module pipeline, the JIT's and
LTO's pre-link half are built by one function, so they see one target and one
set of tuning options and cannot drift apart; the pre-link half tunes for the
CPU its stamped function attributes name, as clang's does.

The cost is that C fragment bodies are re-optimized for a target clang did not
compile them for: a loop clang kept scalar is tried again with AVX2 costs.
That is `BUCLE/OPT-3`, resolved by DG-OPT-3-A below.

### A fragment's loops are decided once - DG-OPT-3-A

**Governs:** `src/compiler/backend/llvm/` · **Status:** in force

**DG-OPT-3-A - who keeps a fragment's loop decisions. Resolved (BUCLE/OPT-3):
core, when it links the fragment, for every loop and every fragment.** The
fragment mechanism always said a fragment's vector width "is chosen here or not
at all", by its `TARGET`. Until `BUCLE/OPT-2` that held by accident, because a
middle end without a target declined every loop. With the program CPU it took
nine fragment loops clang had left scalar as fresh candidates, and it ran the
runtime unroller again over loops clang had already unrolled: the rank product
in `buchar_collections_rt.c`, one to three iterations, gained an 8-wide body
and then a second unroll by 2.

- **(1) A loop pragma in `buchar_collections_rt.c`.** Two lines, inside one
  fragment. The pragma the queue entry proposed did not work as written: clang
  runtime-unrolls the loop by 8 and the remainder loop it creates does not
  inherit the hint, so the middle end vectorized the remainder instead. With
  `unroll(disable)` added it holds, but only for the loops someone found; the
  same shape sat unmarked in `bucle_bud_rt.c`.
- **(2) Core marks every fragment loop with clang's decision at link time,
  chosen.** One rule, stated where every fragment body enters a module, so it
  covers fragments not yet written and makes the CMake contract enforced rather
  than coincidental. Its price is one dominator tree and loop analysis per
  linked fragment function.
- **(3) Accept the cost.** Recorded as 3-5% on `chudnovsky`.

What (2) gives up was measured rather than assumed. Its only newly vectorized
loop outside the rank products was the permutation gather in `chol_solve`,
`y[k] = work[order[k] * rhs_count + rhs]`. It was timed alone, both builds
spliced into the same driver, interleaved five times, on synthetic factors,
because a solve's cost depends only on the size, the factor's nonzeros, the
right-hand sides and the access pattern:

| Factor | nonzeros of L | gather vectorized | as clang left it | ratio |
| --- | ---: | ---: | ---: | ---: |
| chain, n = 100 000 | 200 k | 1344.8 us | 1357.2 us | 1.009 |
| chain, permuted | 200 k | 1485.6 us | 1486.8 us | 1.001 |
| band 100, n = 10 000 | 1.0 M | 1758.2 us | 1770.6 us | 1.007 |
| diagonal, n = 100 000 | 100 k | 266.5 us | 279.2 us | 1.048 |

On a real factor the gather is below the run-to-run noise of about 3%, because
the two triangular solves are a chain of dependent divisions. Only a diagonal
factor, where the gather is most of the work, gains: 4.8%.

**The unroll decision is kept with the vectorization one.** Marking only
`vectorize.width 1` and `interleave.count 1` stopped every new vector loop but
left the rank product re-unrolled, 146 IR lines against clang's 83.
`unroll.runtime.disable` brings it back to clang's size. It forbids only an
unroll by a trip count unknown at compile time, so a fragment loop inlined
where its trip count is a constant may still unroll fully.

**One rule for every fragment, whatever its `TARGET`.** A fragment built for
`x86-64-v3` was already decided at the program baseline, so the marking costs
it nothing - yet `dense_factor`, in one, was still being re-unrolled. The
consequence is that `--cpu native` no longer widens a fragment loop; `TARGET`
does. A source `#pragma clang loop` is a decision and is left as written.

**The SLP vectorizer is outside it.** It reads no loop metadata, so it still
runs over straight-line fragment code; DG-OPT-4-A measured that and kept it.

### SLP over fragment code is kept - DG-OPT-4-A

**Governs:** `src/compiler/backend/llvm/` · **Status:** in force

**DG-OPT-4-A - whether the program's middle end may SLP-vectorize a fragment
body. Resolved (BUCLE/OPT-4): yes; no mechanism.** `BUCLE/OPT-3` counted vector
instructions in fragment bitcode run through `opt -O2` at `x86-64-v3` with its
loop marking - `bucle_bud_rt` 212 to 423, `bucle_text_rt` 12 to 24, the three
direct-solver fragments 7 to 19 - and charged the growth to SLP. Rerun with SLP
and partial unrolling switched off one at a time, most of it is neither:

- `bucle_bud_rt`'s doubling is partial unrolling. The CRC table loop in
  `bud_crc_init`, which clang vectorized and which runs once per process, is
  unrolled by 2 at each of its 16 inline sites: its trip count is known, and
  `unroll.runtime.disable` deliberately forbids only an unroll by an unknown
  one. Switching SLP off leaves bud's object code byte-identical.
- `bucle_text_rt`'s doubling is inlining: clang's own vectorized quote count
  in `text_field_room` lands in two callers. Nothing new is vectorized.
- In real `-O 2` output SLP reaches three functions: `lu_factor` (20 `ymm`
  instructions, 6 without it), `chol_analyze` (6, 4) and
  `buchar_dynarray_new_shaped` (4, 2, a second path for a 32-byte shape copy).

They were timed with a toggle that skipped SLP on linked fragment bodies alone,
through a pass-instrumentation callback, both builds carrying the same marker
and interleaved - seven rounds, six for the churn:

| Probe | Phase | SLP kept | SLP skipped | ratio |
| --- | --- | ---: | ---: | ---: |
| LU, 120x120 convection-diffusion | factor, median | 184.8 ms | 185.6 ms | 1.004 |
| Cholesky, 200x200 Laplacian | analyse, median | 18.92 ms | 18.96 ms | 1.002 |
| Cholesky, 200x200 Laplacian | factor, median | 270.6 ms | 272.3 ms | 1.006 |
| `dynarray` churn, rank 2 | create-resize-release, smallest | 167.2 ns | 163.6 ns | 0.979 |

Every analyse, factor and solve lies within 1%, and the churn within its own
round-to-round spread of about 2%.

- **(1) Accept it, chosen.** Nothing measurable is lost, and fragment and
  generated code stay under one optimizer, on every path, `--lto` included.
- **(2) Skip SLP on fragment bodies** through the pass-instrumentation callback
  the measurement used. About twenty lines that buy nothing measured; its
  marker reaches IR goldens, and it cannot reach `--lto`'s link-time half,
  which LLD runs, so `-O 2` and `--lto` would decide a fragment differently.
- **(3) `noimplicitfloat`.** Rejected outright: the inliner ORs it into the
  caller, so a fragment inlined into user code would switch off both
  vectorizers and vector memory copies there too.
- **(4) Freeze partial unrolling as well.** The only metadata that says so,
  `unroll.disable` or `unroll.count 1`, also forbids the full unroll DG-OPT-3-A
  keeps open, and the one loop it would protect is cold.

What would reopen it is a fragment kernel whose hot loop body is straight-line
code SLP re-packs - a measured regression, not a count.

### A program's functions are its own - DG-OPT-6-A

**Governs:** `src/compiler/backend/llvm/` · **Status:** in force

**DG-OPT-6-A - where a program module's functions lose external linkage.
Resolved (BUCLE/OPT-6): in lowering.** `bir_to_llvm` made a defined function
internal only in a unit module, and there only when it was not exported. Every
function of a program was external, so LLVM would not inline one called once
from a hot loop: `dijkstra` kept `heap_pop` as a call with its `ref` size in
memory, and `symbolic_jacobian` kept `solve` out of `newton`. `--lto=full`
recovered both, because its linker knows that only `main` is exported.

- **(a) Internal linkage at the linkage site, chosen.** Every function a
  module defines is internal unless another module can name it: a unit's
  exports, and `main`. One condition, shared by both compilation modes, and
  the IR a program emits is the IR it runs.
- **(b) LLVM's internalize pass in the `--emit exe` and JIT pipelines**,
  keeping `main` and the runtime's symbols. Emitted IR would not change, which
  is its whole appeal and its defect: `--emit ll` would stop showing what runs,
  and the pass needs a list of symbols to keep that must track the runtime ABI.
- **(c) No change, and `--lto=full` documented.** Leaves the default build a
  tenth slower in `dijkstra` (on the i5-8350U) for a reason invisible in its IR.

What depended on a program's functions being external was checked first, and
nothing did. The JIT looks up `main` alone. The sampling profiler takes local
code symbols (`t`) from `llvm-nm` as well as global ones, and a function that
survives inlining keeps its name: `dijkstra`'s `heap_push` is a `t` symbol.
HEAPTRC's name table takes every defined function whatever its linkage. The
unwind audit already reads entries relocated against a section symbol, because
runtime bodies were internal before. A program's `--emit obj` no longer exports
its user functions, and nothing in the repository links against them.

Measured on the i7-10700, every cross-language BUCHAR lane built by the
unchanged and the changed compiler, interleaved, smallest of five rounds, every
answer agreeing: `symbolic_jacobian` -19% (hand-written) and -11% (derived),
`dijkstra` -3% at `n = 500` and `n = 2000`, every other lane within 2.2%. The
two `symbolic_jacobian` lanes, equal before, now part by a tenth: with the
whole Newton step in one function the SLP vectorizer packs a pair of the
derived lane's subtractions and leaves the hand-written lane scalar. Codegen
alone reproduces it, so it is in the optimised IR; it is not attributed further.

Program globals stay external: the gate concerned functions, and nothing
measured asked for more.

## The JIT's symbols

### DG-TC-D — the JIT's compiler-support symbols

**Governs:** `src/compiler/backend/llvm/` · **Status:** in force

Resolved: **the JIT defines them itself, each according to whether its work
exists there.** A code generator emits calls that no lowering table names and no
runtime owns — `__main`, which MinGW puts at the top of any function called
`main`, and `___chkstk_ms`, which probes a frame larger than a page. An
`--emit exe` link answers both from the target libraries; the ORC JIT links
none, so before this every JIT-executed program failed to materialize.

The two take opposite answers, and the rule is not "supply a stub" but "supply
what the symbol's work actually is here". `__main` walks the `.ctors` section
crtbegin builds, and the JIT domain has none — a module arrives as IR and its
`llvm.global_ctors` run from `jit->initialize()` — so an empty body is the
behaviour rather than a placeholder for it. `___chkstk_ms` does work that does
exist, and an empty body would be a stack overflow waiting for a large enough
frame, so the JIT hands out compiler-rt's real routine, which the compiler
already carries because it is built by the toolchain it targets.

Rejected: renaming the JIT entry away from `main`, which buys the same result by
making the JIT module differ from the AOT one in the artifact the harness
compares; linking the MinGW startup objects into the JIT, which puts a second
C-runtime startup state in a process that already has one; and force-exporting
the compiler's own copies, which would have a program walk the *compiler's*
constructor list.

The same rule reaches past code generation. `printf` was already hand-defined
onto the host runtime, and LLVM's library-call simplifier rewrites some `printf`
calls into `putchar` and `puts`, so those two had to be defined beside it or a
program had two standard outputs with independent buffers.

### DG-RT-O — how the JIT's CRT surface is chosen

**Governs:** `src/compiler/backend/llvm/` · **Status:** in force

Resolved: **name the library.** `BUCLE/RUNTIME-11` adds a
`DynamicLibrarySearchGenerator` for `ucrtbase.dll` to the main JITDylib ahead of
the process-wide generator, so what a JIT'd program links against is chosen
rather than found.

The defect it answers is the same shape as DG-TC-D's and one level further out.
The compiler process has two C runtimes mapped into it: `ucrtbase.dll`, its own,
and `msvcrt.dll`, pulled in by `ADVAPI32.dll`. LLVM's process-wide symbol search
walks loaded modules in reverse load order, and its own comment at that loop
names this hazard and picks reverse order to avoid it — but the heuristic
assumes the UCRT loads last, and here it loads at index 5 against `msvcrt.dll`
at 16. Every symbol the hand-defined table did not cover therefore bound to the
legacy runtime: the heap, `exit`, libm, the string family, and the whole
`bucle_rt_platform.h` file-I/O door set, each with its own buffer, heap and
`errno`. `--emit exe` was never affected, because lld binds an executable
statically against the sysroot import libraries — so the two modes could compute
different answers for the same program, and a chaotic `sin`/`cos` map made them
do so: `0.317402` under `bucle run`, `1.56844` ahead of time, at every `-O`.

Rejected: **extending the hand-defined table** to name every CRT entry point the
corpus reaches. That is the current design extended, and the current design's
failure is that its coverage is a list — an omission falls through to
`msvcrt.dll` again, now with a longer list hiding it. Naming the library is
correct without depending on any enumeration being complete, which is the
property that made it safe to land against a corpus this size.

Deferred to `BUCLE/RUNTIME-12`: **dropping the process generator entirely** for
an ordered chain of named libraries. That is the honest end state — an unlisted
external becomes `Symbols not found` at materialization instead of a silent
binding — and it is worth doing once the narrower change has shown which
externals are actually reached.

What the choice also settles is the audit. `resolveSymbolsInJIT`, which
`--check-runtime-fragments` uses to prove a fragment's externals resolve, builds
its JIT through the same `makeJIT` and so inherited the same policy: it had been
certifying resolution against the CRT the program was not going to use, and
reporting success. An audit that answers for a different runtime than the program
uses is worse than no audit, so the stated CRT surface and what the JIT resolves
are now one set, checked by `tests/runtime/check_runtime_fragments.py` against
the thunk list and the library list it reads out of `jit.cpp`.

The policy is Windows-specific by construction and is conditioned as such. A
Linux or macOS host has one libc and no ambiguity for it to resolve.
