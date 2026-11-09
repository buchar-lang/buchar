<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE / BUCHAR Visions

This document captures the long-term architectural vision for the project.
It records the *why* behind design decisions, not implementation roadmaps.
Roadmaps belong in `todo.md`; a completed phase belongs in its own log under
`docs/references/development/logs/`.

---

## Core philosophy

BUCLE exists to make compiler construction principled, inspectable, and reusable across multiple languages. It is not a framework tied to one language. It is infrastructure for building language implementations that share the same conceptual substrate — parsing, semantic analysis, lowering, code generation — so that the cost of adding a new language is proportional to what is *new* about that language, not to the full cost of a compiler.

The guiding constraint is: **every layer of the pipeline must be small enough to fully understand in isolation.** A system built from fixed, compact machines with clean contracts between them is easier to debug, easier to teach, and easier to extend correctly than an equivalent system built as a monolith. When something breaks, the question "which machine is responsible?" should have a short answer.

### Repeated validation is an outer control-panel concern

A nondeterministic compiler defect must be testable without changing language
cases or duplicating their validation rules. Stress repetition therefore wraps
the complete selected harness run: each iteration uses the ordinary strategy,
adapter, scheduler, artifact paths, and comparisons. Iterations are sequential
so they cannot race over those paths; case parallelism remains available inside
each iteration. An exact positive repetition count is preferable to named
presets because it makes both cost and reproduced failure frequency explicit.

---

## The four-machine architecture

The canonical BUCLE pipeline has four machines. Each machine has a single contract: a defined input shape, a defined output shape, and one job.

| Machine | Input | Output | Owns | Must not know about |
| --- | --- | --- | --- | --- |
| AST Engine | Tokens | AST | Grammar-driven tree assembly | Semantics, BIR, rewrites |
| Symbolic VM | AST | AST | Mathematical equivalence rewrites | Semantics, BIR, runtime |
| Intermediate VM | AST | BIR + semantic facts | Names, types, lowering rules | LLVM specifics |
| LLVM Lowering | BIR | Native executable | Backend code generation | Source-level concepts |

The **strict contract between machines** is what keeps the system debuggable. Each machine's inputs and outputs are concrete artefacts — AST dumps, BIR text, LLVM IR — that can be diffed and tested independently. Any coupling that crosses a machine boundary without going through the defined contract is a design defect.

### Machine 1 — AST Engine

*Exists.* The stack VM driven by `.BG` grammars and the AST Assembler / AST Computer action blocks. It reads tokens and produces a typed AST. It knows nothing about semantics, types, or BIR. Any language in BUCLE starts here.

### Machine 2 — Symbolic VM

*Partially realised for BUCHAR.* A term-rewriting engine that eliminates symbolic
operator nodes (`@d`, `@simplify`, `@int`, etc.) by computing their results at
compile time and replacing them with equivalent non-symbolic AST subtrees. Its
output is a clean AST that the Intermediate VM's lowering pipeline processes
without knowing symbolic operators ever existed.

For BUCHAR's initial implementation the Symbolic VM runs **inside Machine 3**,
as a dedicated stage between the semantic passes and BIR lowering:

```text
semantic passes (name resolution, type inference, dimension checking)
    → Symbolic VM stage
        [resolves @... nodes; needs sem::Context to identify symbolic expressions
         and verify dimension correctness of symbolic results]
    → clean AST → BIR lowering
```

The Symbolic VM reads `sem::Context` because it needs to know which identifiers
are symbolic expression declarations and what their formal variables are. This
is why it cannot run before semantic analysis — it is semantically dependent.

A purely pre-semantic Symbolic VM (operating on raw AST before name resolution)
remains a long-term possibility for languages that require algebraic manipulation
of unannotated mathematical structure. That capability is not designed yet and
is not required for BUCHAR.

### Machine 3 — Intermediate VM

*Partially realised.* A unified machine that runs two kinds of passes over the AST: **semantic passes** (name resolution, type inference) and **lowering passes** (AST → BIR translation). Both pass kinds share the same engine, the same traversal model, and the same declarative description format (currently JSON). The dual-backend pattern — an interpreter for development-time flexibility, a cppgen backend for compiled-in performance — is implemented for both pass kinds.

The **language authoring contract** governing how languages plug into this machine is now established and codified (rules LA1–LA6). It enforces a three-tier op classification — Tier A (truly generic, shared as-is), Tier B (shared logic, language-supplied function names via JSON), Tier C (language-specific logic, owned by the language library) — and requires that language-specific execution state live in language-owned context subclasses, never in the shared `LoweringContext`. These rules exist so that the cost of adding a language is proportional to what is *new* about it.

What remains is the evolution from JSON-driven rules to a purpose-built declarative language, **BIR ML**, with proper syntax, explicit traversal primitives, and typed local bindings. That language has been sketched; its grammar and implementation are deferred until extensive JSON use has revealed the sharp edges. Designing a language for observed pain points produces a better language than designing one for anticipated pain points.

### Machine 4 — LLVM Lowering

*Exists.* BIR → LLVM IR → native executable. This machine knows nothing about source-level concepts. Language policy does not belong here. Language-specific runtime helpers are registered by each language at static-init time; the core materialisation step dispatches to them. This keeps the runtime as partitioned as the rest of the pipeline: the core owns generic I/O and ARC infrastructure; languages own their own runtime bodies.

### Middle-end optimisation and the purity channel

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

### A BIR alloca is a slot in the frame - DG-LOWER-4-A

**DG-LOWER-4-A - where an expression temporary's `alloca` is placed. Resolved
(BUCLE/LOWER-4): in `bir_to_llvm`.** The backend emitted each BIR `alloca`
where it stood, and about 27 lowering sites across the core and all three
language lowerers allocate a temporary where an expression needs it: a hidden
result destination, the slot behind a short-circuit `and`, a complex
intermediate, a record result's field. Inside a loop each iteration took new
stack: three million iterations crashed the JIT at `-O 0` for each of those
four kinds, and at `-O 2` for PASCALLI `p := Pair`.

- **(a) The backend places every constant-size `alloca` in the entry block,
  chosen.** One site serves every language, every generated lowerer, every
  site yet to be written and both compilation modes. It is what clang does,
  and what LLVM's promotion of a stack slot to a register requires. BIR does
  not change.
- **(b) The BIR builder hoists every `alloca` emitted outside the entry block.**
  BIR would show where each slot lives, at the cost of changing a builder call
  every lowerer uses and moving the entry-block insertion index out of the
  lowering context into the builder.
- **(c) Each in-place site hoists its own temporary.** About 27 edits in four
  files, BUCHAR's lowerer among them, and nothing stops the next site from
  allocating in place again.
- **(d) Only the four hidden-destination sites the defect was found at.** It
  would leave the `and`, complex and record crashes to another phase.

A BIR `alloca` therefore names a slot in the function's frame, not memory that
is fresh each time control passes it: a temporary created in a loop body is
the same slot in every iteration. Nothing depended on the difference - each
temporary is consumed or released within its statement, so a slot reused by
the next iteration holds nothing still live - and the complete `--deep` parity
of all three languages moved only the LLVM goldens whose allocas were hoisted.
An `alloca` whose element count is a run-time value stays where it stands,
because its size is not known at the function's entry.

### A rule that consumed input cannot hand over - DG-SYNERR-6-A

**DG-SYNERR-6-A - what a parser does when a nonterminal fails after consuming
input. Resolved (BUCLE/SYNERR-6): the enclosing rule fails, keeping the
callee's error.** Both parsers walk the grammar graph without rewinding: a
consumed token stays consumed. A nonterminal that consumed tokens and then
failed handed over to its sibling alternative at the *advanced* position, where
no alternative was written to start. At BUCHAR's top level `def show(x: int):`
failed at `show` after consuming `def`, and the next `<top_decl>` alternative
read `show` as a `show` statement, reporting `Expected <identifier>, got '('`
one token later. The same walk accepted malformed programs: a `using SI:` block
missing its `::` at the end of the file parsed, leaving a node with no body for
a semantic pass to report.

- **(a) Fail the rule, chosen.** A callee that failed after the token position
  moved does not try a sibling: under a `cut` it pins as with no alternative
  left, otherwise it fails hard, so an enclosing `recover` resynchronises from
  it. Commit-on-consume, as an LL parser does it, identical in the dynamic
  `CodeParser` and the generated parser, for every language.
- **(b) Commit at the name in BUCHAR's grammar** - `predict!` on the `let` and
  `var` tails, a `cut` before the `def` name. Fixes the shapes reported and
  leaves every other construct able to fail midway and be re-read from a
  position nobody wrote it for.
- **(c) No change.** A keyword naming a top-level declaration keeps an error
  placed after it.

No accepted program changed across the six suites: an alternative tried from
the middle of a construct never produced a parse the language means. The
expected-error goldens that moved went, almost all, from an outermost
`Expected <program_body>` or `<program>` to the construct that failed, such as
`Expected '::', got <end of file>. While matching rule: initialization_block`.
Errors no longer bubbling to the outermost rule exposed two old differences
between the parsers, aligned on the generated one: at an equal position and
depth the dynamic parser now keeps the older mismatch, and the generated parser
names the newline terminal `<newline>`, not its grammar spelling `nl`.

### Equal-position failures keep the outer rule - DG-SYNERR-7-B

**DG-SYNERR-7-B - which mismatch is reported when two fail at one token.
Resolved (BUCLE/SYNERR-7): the outer rule's, unchanged.** Inside a BUCHAR block
a statement missing its `;` reads `Expected '::'`: the block's closer and the
statement separator fail at the same token, and the shallower rule wins in both
parsers. The options were to keep that or to prefer the deeper rule. The
reported case, a tuple without parentheses, no longer fails at all
(DG-SYNERR-7-A), and most goldens that name `'::'` fail at the end of the file,
where `'::'` is the right fix. Preferring the deeper rule would move
expected-error goldens in all three languages for a message that is not wrong,
only less likely.

### A word a name follows is derived from the grammar - DG-SYNERR-8-A

**DG-SYNERR-8-A - how core tells a keyword a name follows from one that starts
a construct. Resolved (BUCLE/SYNERR-8): derived from the grammar, in both
parsers.** SYNERR-6 reports a keyword as a misused name only where a name was
wanted and nothing else word-like was, because a wanted keyword means a
statement, expression or type could start there. `def f(record: int)` missed
it twice. Beside the parameter name the grammar wants `ref` and `own`, which
start nothing: a name follows each. And the list may be empty, so the
parser falls back to its empty alternative, and SYNERR-6 dropped every want
there, including the name.

- **(a) Derive it, chosen.** A wanted keyword says nothing when the element
  after it in the grammar can begin only with an identifier and never be empty,
  computed by the shared syntax solver from the FIRST tables both parsers
  already build (`terminal_leads_name`). The generated parser carries it as a
  column of its node tables and per predict pair, so neither parser can
  disagree. An empty alternative keeps a name it passed over when that name
  was all it wanted, since a name could still stand there. When a value or
  construct could also have started there (PASCALLI `P( end`, an argument list
  that may be empty), the name goes with the rest, as before.
- **(b) Declare a role in the grammar** - a `.bg` declaration marking
  modifier keywords, read into the terminal catalog. Explicit, but a role is a
  property of the keyword everywhere, while `ref` also starts `ref[T]` and an
  expression; and it extends the grammar language and asks each language to
  adopt it.
- **(c) No change.** `def f(record: int)` keeps `Expected ')'`.

By the same derivation `var`, `let`, `def` and `type` are words a name
follows. That moves a message only where nothing else that starts a statement
is wanted beside them. Measured across the six suites, no existing golden
moved. The first draft kept a passed-over name unconditionally and misreported
`P( end` as a misused name, which is why the empty alternative tests what else
was wanted.

### A choice the rule graph cannot chain is decided by the token - DG-PARSER-2-A

**DG-PARSER-2-A - how the rule graph expresses a choice. Resolved
(BUCLE/PARSER-2): a Fork node, decided by the next token, only where a chain
cannot express the choice.** Both parsers walk a Wirth syntax graph, in which a
choice is the `alt` chain of its branches' first nodes, taken when a node fails
without reading input. That is right only where every branch something else
follows begins with a terminal or with a nonterminal that cannot match nothing,
and where no node is given one `alt` in one context and read with another in a
second. The construction never checked either: `[ a ]+` accepted none and
`[ a b ]+` meant `a ( b a )*`, an alternative after a bracket or after `empty`
was never tried, a bracket beginning with a bracket overwrote the inner exit,
and a choice beginning with a nullable nonterminal committed to it.

- **(a) Repair the chain, refuse the rest.** `+` cloned as `x [ x ]*`, and the
  grammar refused alternatives and brackets that begin with a bracket. Walkers
  untouched, but grammars that are LL(1) and cannot be chained, such as
  `[ 'a' ]* 'b' , 'c'`, refused.
- **(b) A Fork, chosen.** An ordered list of branches and a default, entered by
  the first branch whose FIRST set holds the next token, committing nothing, so
  every LL(1) grammar reads as the grammar reference says it does. It reuses the
  predict plan and the generated table's dispatch columns, and is emitted only
  where the chain is wrong; the three languages' node tables did not move.
  Alternatives inside brackets came with it.
- **(c) Brackets as hidden rules.** Rejected: `cut`, `recover` and `predict` act
  per rule call, so a hidden rule would change their scope, and diagnostics
  would name rules nobody wrote.
- **(d) Backtracking.** Rejected: snippets run as the parser goes and a
  rewind would have to undo the tree they build.

A `predict` heading a choice keeps its own encoding, its `alt` chain being the
list of branches it dispatches over; a branch whose first node is already
chained elsewhere joins it through a one-branch Fork.

### One rule-depth limit for both parsers - DG-PARSER-2-B

**DG-PARSER-2-B - how deep rules may nest. Resolved (BUCLE/PARSER-2): one
limit, tested by both parsers on rule entry.** The dynamic parser stopped at
400 nested rules and the generated one had none, so BUCHAR refused 26 nested
parentheses in dynamic mode that hardcoded mode accepted, and past about 2,150
the generated parser overflowed the stack without a word. The options were the
generated parser adopting 400, one limit set from measurement, or both parsers
walking with an explicit stack. Measured under the compiler's 8 MiB stack, the
dynamic parser overflows at about 10,300 nested rules and the generated one at
about 33,000; `bucle::syntax::kRuleDepthLimit` is 2,500, a quarter of the lower,
with one diagnostic in both modes and no recovery after it.

### What the grammar loader refuses - DG-PARSER-2-C

**DG-PARSER-2-C - what a grammar may not say. Resolved (BUCLE/PARSER-2): what
no walker can honour is refused, at a position.** A rule defined twice (it kept
its last body silently); a `[ ]`, `[ ]*` or `[ ]+` whose body can match nothing
(it looped forever); left recursion, with its cycle (dynamic hit its depth
limit, generated overflowed); and `predict` anywhere but the first element of
the first alternative of a rule or a bracket, where its meaning was accidental -
in `'a' , predict 'b' , 'c'` it took over the later alternatives. Every
tracked grammar already met all four. LL(1) conflicts stay warnings: the first
branch in the grammar's order wins, as the grammar reference says.

### A predicted branch's failure reaches recover - DG-PARSER-2-D

**DG-PARSER-2-D - whether a branch `predict` committed to, failing softly,
reaches its rule's `recover(...)`. Resolved (BUCLE/PARSER-2): it does, in both
parsers.** The dynamic parser already sent it there; the generated one returned
at once. No tracked rule had both, so nothing moved.

### Parity of shapes no language may use - DG-PARSER-2-E

**DG-PARSER-2-E - how the generated parser is shown to run a Fork as the
dynamic one does, when no shipped language has a Fork. Resolved
(BUCLE/PARSER-2): a fixture parser.** The build generates a parser from
`tests/parser/fixture` with the `bucle` it just built, and one driver links it
with the dynamic parser and compares their verdict, diagnostics, snippet sites
and tree on every fixture source. The alternatives were comparing the emitted
tables with the dynamic plans without running them, or deferring the proof.

### Shared string representation — BucleString

The fixed-capacity substrate is shared independently of that deferred ARC
representation decision. A fixed string is an inline capacity-bounded value;
its checked copy, fixed/ARC view algorithms, mutation, and capacity trap are
language-neutral. BUCLE therefore owns one parameterized LLVM materializer for
those operations, while each language supplies every runtime symbol name and
its ARC adapters. This avoids duplicating BUCHAR's algorithms in PASCALLI
without placing a language name or ARC policy in core.

This boundary is deliberately narrower than a common heap-string type. The
fixed-string substrate can be shared now because its representation and
operations are already common; the ARC descriptor layout and ownership model
remain language-owned.

**BUCLE/RUNTIME-4 landed the layout half of this.** PASCALLI wrote
`struct PascalString { i64 len, i64 cap, i8* data }` and BUCHAR emitted
`BucharString` with the identical layout, independently defined, which LA1 and
LA4 permitted as an interim measure because neither tree could see the other.
Both are now gone. `BucleString` is stated twice and nowhere else:
`src/compiler/backend/runtime/fragments/bucle_rt_string.h` for a C fragment, and
`getBucleStringStructTy` in `llvm_runtime_helpers.hpp` for a language whose
string runtime is still IRBuilder. The motivation was never performance — the
duplication cost nothing to execute and the extraction moved no emitted
instruction. It was documentation, and the header carries it: a future language
finds the protocol written down instead of inventing a fourth spelling.

Each language keeps its own ARC type descriptor (`kPascalStringDesc`,
`kBucharStringDesc`), its own destructor, and every one of its public runtime
symbol names, so a PASCALLI string and a BUCHAR string remain distinct ARC types
with identical payloads. That distinction is worth stating precisely, because
the obvious justification for it is wrong. Nothing observes ARC type identity
today: the two descriptors are field-for-field identical, `bucle_arc_type_id`
and its two siblings are called by nothing, the registry's only use of a type id
is finding a destructor at release, and a program is single-language by
construction, so two string type ids never share a registry. The real reason is
forward-looking — the descriptor's `copy`, `trace` and `repr` slots are language
policy, and the first language to fill one (BUCHAR's symbolic heap walker is the
near case for `trace`) would find a shared descriptor unable to serve both.
Unified identity is a one-way door; a shared layout is not.

A payload layout is not a type. That is the whole distinction this extraction
draws, and the handle spellings preserve it: `handle:BucharString` remains
BUCHAR's in `buchar_abi.json`, `PascalString` remains PASCALLI's in its
generated ABI header, and both name an incomplete type that only its owning
runtime completes.

**RUNTIME-4 also converted the algorithms, which is where the extraction stopped
being cosmetic.** `fixed_string_runtime.cpp` was 445 lines of IRBuilder
implementing fifteen algorithms that were already BUCLE's, made
name-parameterized over nineteen slots purely so each language could call them
by its own prefix. It is now one C fragment under BUCLE names. Under **LA2**
those ops moved from Tier B to Tier A — Tier B is "shared logic whose runtime
names are parameters", and they qualified only because the names were
parameters.

The nineteen-name table became a five-symbol protocol. BUCLE declares
`bucle_string_arc_{data,length,length_address,capacity,from_bytes}`; the owning
language defines them. **A language now implements five small adapters and
inherits fifteen algorithms**, rather than maintaining a name table that core
threads through `lower_ops`, the dynamic interpreter and the generated emitter.
62 name slots left the two `lower.json` files, and the emitted runtime ABI fell
from 242 symbols to 224 because two copies of one algorithm set collapsed into
one. BUCHAR/6-9 added a sixth adapter, `bucle_string_arc_reserve`, so that a
shared algorithm can grow a string it appends to in place (DG-6-9-A).

That is the shape to hold to when a shared facility meets a language boundary:
if only the *names* vary, the names are the defect, not the sharing. A textual
conversion table in a language's lowering JSON is a cost that grows with every
language and every op; a small named protocol the language implements is a cost
that is paid once. Prefer the protocol.

### Where a heap string's bytes live - DG-ARC-UPGRADE-1-A

A `BucleString` was two heap blocks - the ARC object, then its bytes - and two
frees when it died. knucleotide's analysis priced the second block at 629 to
448 ms of its per-k sums at 1 000 000 bases.

**Resolved (BUCLE/ARC-UPGRADE-1): option (A), the bytes after the payload with
`data` pointing into the block, and the allocator's rounding taken as
capacity.** The options were:

- **(A) After the payload, chosen.** Every reader of `data` - three runtimes,
  the witnesses, the lowering through `bucle_string_arc_data` - and the struct
  type `llvm_runtime_helpers.hpp` gives the backend are unchanged. What changes
  is every writer, and the writers became three helpers in
  `bucle_rt_string.h`, so the three runtimes that build the layout cannot
  disagree: construction puts the bytes in the block, growth moves them out the
  first time, because inline bytes can never be `realloc`'d, and the destructor
  frees `data` only when it is a buffer of its own.
- **(B) A true short-string form.** It saves a load as well as an allocation,
  but every reader branches, and the struct type changes with every LLVM golden
  that prints it.
- **(C) Slack: rounded, chosen.** A block is served whole to the allocator's
  sixteen-byte grain, so its spare bytes are capacity and a short append grows
  in place. No language exposes a string's capacity, so no program can see it.

### Which allocator a program's blocks come from - DG-ARC-UPGRADE-1-B

Every block a program allocated was a C runtime heap call, and
`RtlAllocateHeap` with `RtlFreeHeap` were 55% of knucleotide's samples.

**Resolved (BUCLE/ARC-UPGRADE-1): option (A), a BUCLE-owned size-class
allocator, bound beneath the diagnostic regimes rather than standing aside for
them.** The options were:

- **(A) A size-class pool in the runtime module, chosen.** `bucle_pool_rt.c`
  serves blocks up to 256 bytes from sixteen classes and passes larger ones to
  the C runtime. The instrument question it raised - HEAPTRC and
  `--fault-alloc` see an allocation only where a call reads `malloc` - is
  answered by order rather than by either regime giving way: the runtime keeps
  spelling the C names, both regimes run, and `bindProgramAllocator` then
  renames what is left, wrappers included. The chain is heaptrc → faultalloc →
  pool → C runtime, so a diagnostic run counts every logical allocation and is
  still served by the allocator a program ships with. The sixty-line
  counterfactual it was measured as kept one free list per class; the shipped
  allocator gives each class 64 KiB pages and resets a page whose last block is
  freed, because one list per class handed a rebuilt structure the dead one's
  blocks in the dead one's order, and knucleotide's k = 18 lookups then missed
  the cache on every key: 95 ms against 49 ms for that k.
- **(B) A vendored allocator such as mimalloc.** Faster to obtain, but the
  runtime is embedded in every compiled program and an attribution licence
  would give its author an obligation `NOTICE-COMPILED-PROGRAM.txt` promises
  them they do not have; it would also reach packaging, and leave the
  instrument question open.
- **(C) The operating system's segment heap.** No allocator code, and
  unmeasured; not taken.
- **(D) Per-type free lists inside ARC.** Narrower: table and list storage
  would still reach the C runtime.

### Which lowering reaches the in-place append - DG-STR-APPEND-1-A

DG-6-9-A put the append algorithm in BUCLE's fragment, but the lowering that
recognises `s = s + t` and calls it stayed Tier C in BUCHAR, so PASCALLI linked
the adapter and never reached it.

**Resolved (BUCLE/STR-APPEND-1): the recogniser and the append lowering move to
core, and both languages call them.** The numeric casts are Tier-B names; the
append is BUCLE's string vocabulary, which no `lower.json` names. A language
opts in by naming the shapes the recogniser reads, so BUBAS, which defines no
adapter, never reaches it. The options were:

- **(A) A core arm in `impl_lower_assign` under a Tier-B name**, beside BUCHAR's
  own copy. Smallest, but two implementations of one shape rule.
- **(B) A PASCALLI-only Tier-C op.** It would be PASCALLI's first, and a third
  copy of the recogniser.
- **(C) Promote BUCHAR's working code to core, chosen.** Code that is
  language-neutral apart from its runtime names belongs in BUCLE, and
  promoting it is cheaper than keeping two copies in step. The cost is a
  phase in classes K and L, with a full three-language suite.

### Which PASCALLI spelling appends - DG-STR-APPEND-1-B

PASCALLI has no string `+`. Its operator typing is scalar-only, and two strings
concatenate only as `Concat(a, b)`, so its quadratic loop is
`s := Concat(s, t)`.

**Resolved (BUCLE/STR-APPEND-1): `s := Concat(s, t)` appends, with the target
the first of `Concat`'s two arguments.** The recogniser identifies the call by
the `Concat` builtin that semantics bound it to, so it reads no call-node
spelling and no callee name; a language names only the argument field. Every
other `Concat` keeps its concatenation, including `Concat(Concat(s, a), s)`, for
DG-6-9-B's reason. PASCALLI keeps its opt-in for `+` as well, ready for
`PASCALLI/STR-PLUS`. The options were:

- **(A) The `Concat` shape, chosen.** It reaches the loop PASCALLI programs
  write, with no change to the language.
- **(B) Give PASCALLI string `+`.** It is Pascal's spelling, but it is a language
  feature, not an append. It runs separately as `PASCALLI/STR-PLUS`.
- **(C) Promote only.** Core would have gained a facility with one caller.

The append writes in place only at a reference count of 1, so every borrow it
can write through must retain (DG-1-58-A). A PASCALLI `const` string parameter
borrowed without retaining, so a callee that appended to the global it was
passed changed the parameter's value as well. It now retains on entry and
releases at scope exit, as a value parameter does.

### Where the checked string index lives - DG-STR-PLUS-A

BUCHAR's `s[i]` read one byte through `buchar_string_index`, a bounds-checked
kernel over the `(data, length)` view both string kinds present, in BUCHAR's
own fragment. PASCALLI needed the same read, and a write.

**Resolved (PASCALLI/STR-PLUS): the kernel moves to BUCLE's string fragment as
`bucle_string_view_index`, beside a new `bucle_string_view_set_index`, and both
languages call it.** The one language decision in it - which position is the
first byte - is a `base` argument: 0 for BUCHAR, 1 for PASCALLI, named in
`pascalli_lower.json` as `stringIndexBase`. The trap prints the index as the
program wrote it, so BUCHAR's message is unchanged. The options were:

- **(A) Promote to core, chosen.** One copy of the check and its message, for
  the reason DG-STR-APPEND-1-A gave.
- **(B) A PASCALLI copy** in its own fragment, named through `lower.json`. Smaller,
  with the range check and the message stated twice.
- **(C) An unchecked inline byte access** in core lowering. Smallest, and an
  index past the end reads or writes whatever follows, where BUCHAR stops.

### Where console input lives - DG-STR-PLUS-D

PASCALLI's `Read` gained a `char` target, which needs the next character
exactly, and `ReadLn` gained its line end, which needs the rest of a line
discarded. Neither existed in any fragment.

**Resolved (PASCALLI/STR-PLUS): `bucle_read_char` and `bucle_read_skip_line`
are a fragment of their own, `bucle_console_rt`, over two new platform doors.**
They were first placed in `bucle_string_rt`, and a program reading only numbers
then linked the string algorithms, the language's string adapters and ARC to
discard a line end: `readln_scalar`'s optimised module grew from 362 lines to
596. The options were:

- **(A) A console fragment, chosen.** DG-RT-B's whole-cluster rule applied as
  `bucle_args_rt` and `bucle_proc_rt` apply it: a program pays for what it reads.
- **(B) Stay in the string fragment.** No new files, at that cost.
- **(C) IRBuilder definers in `llvm_runtime.cpp`** beside `read_i64`, `read_f64`
  and `read_line`. No bloat, against the rule that new runtime is written in C.

### Where the array index check lives - DG-ARRAY-BOUNDS-A

BUCHAR's fixed-extent `array` checked each axis through `buchar_array_index`,
in its own fragment. PASCALLI's `impl_lower_array_access` and BUBAS's `DIM`
subscripts turned an index into a bare offset, so an index past the bounds read
and wrote whatever followed the array.

**Resolved (PASCALLI/ARRAY-BOUNDS): the check moves to `bucle_arith_rt` as
`bucle_array_index(index, low, extent)`, which returns the zero-based offset,
and all three languages call it.** The one language decision in it - the first
index - is the `low` argument: 0 for BUCHAR, the declared low bound for
PASCALLI, 1 for BUBAS. The trap prints the half-open range BUCHAR always
printed, so BUCHAR's message is unchanged. Beside it, `bucle_range_check`
checks a value entering a PASCALLI subrange. Both sit with the divisor's
report because their closure is the same two platform doors, and they follow
DG-RT-J's split: semantics refuses the value it can prove is outside, and the
runtime catches the rest. The options were:

- **(A) Promote to core, chosen.** One check and one message, for the reason
  DG-STR-PLUS-A gave.
- **(B) A PASCALLI copy** named through `lower.json`. BUCHAR untouched, and the
  check stated twice.
- **(C) An inline compare and branch** in core lowering. No kernel, and more
  code at every subscript; BUCHAR/5-37 moved the report out of line for that
  reason.

BUBAS's `DIM` subscripts had the same defect and were widened into the phase
(DG-ARRAY-BOUNDS-C) rather than recorded as their own: with the kernel in core,
the fix is one call per axis.

---

## BUCHAR and the Symbolic VM

BUCHAR's purpose — universal computational tools for analysis and research — requires symbolic manipulation as a first-class concern. Solving linear equations, symbolic differentiation, formula simplification: these are not optional features. They are central to the language's usefulness for numerical modelling, and they must complete before any arithmetic commitment is made.

This is why the Symbolic VM is Machine 2, sitting before semantic analysis. By the time the AST reaches the Intermediate VM, expressions carry types and concrete values. Symbolic structure is gone. Rewrites must happen while the AST still represents mathematical intent, not computational steps.

The Symbolic VM has a rule format separate from BIR ML and from the Intermediate VM's JSON rules because it solves a different problem. It is not part of the Intermediate VM; it is a separate engine that shares only the AST representation.

---

## The BIR ML question

Today's Intermediate VM is the semantic interpreter extended with lowering-pass support. Both pass kinds are described as JSON rules. The dual-backend pattern generates compiled-in C++ from those rules, so the cost of interpretation is only paid during development and validation.

This architecture is sound and proven in production for Pascalli. What it reveals over time is where JSON is legible and where it becomes difficult. The natural evolution is BIR ML — a purpose-built language for expressing AST traversal and BIR emission — with the following properties:

- Structural traversal primitives (`for child in field`, `on_node T { ... }`)
- Typed local bindings (`let s = create_scope(Block, ...)`)
- Effect channels: a semantic mutate channel and a BIR emit channel
- `match` for pattern-based dispatch; imperative `if`/`while` for control flow

**The BIR ML question is deferred** until two conditions are met: Pascalli's JSON lowering has reached the full complexity the language demands, and the sharp edges of that experience are clearly identified. The intent is to arrive at BIR ML's design through evidence, not speculation.

---

## Wide language range

BUCLE is built to support multiple languages. Every language in the system shares the same parser infrastructure (.BG + AST Engine), the same semantic analysis substrate, the same BIR, and the same LLVM backend. What differs per language is the grammar, the AST node types, the semantic policy, and the lowering rules.

**PASCALLI** is the proving ground — a procedural Pascal-dialect whose implementation deliberately prepares reusable infrastructure for BUCHAR. Work done for PASCALLI should, where reasonable, be extractable into BUCLE infrastructure. Language-specific policy stays in the language tree; genuinely shared helpers are promoted to BUCLE core.

**BUBAS** is the second implemented language — a ZX Spectrum-flavoured BASIC that exercises the state-machine lowering pattern, dynamically-typed numeric and string variables, and GOSUB/FOR-NEXT control flow. BUBAS proved that the Tier C language-library model works in practice: all 29 BUBAS-specific lowering ops and the full runtime live in the BUBAS language tree with no BUCLE core contamination. It serves as the reference for how a fundamentally different execution model can coexist cleanly with PASCALLI on the same pipeline infrastructure.

**BUCHAR** is the primary destination — a high-performance language for mathematical and scientific computing, with symbolic algebra, precise numeric types, direct hardware access where needed, and no runtime overhead except what the source program explicitly requests. BUCHAR is where the Symbolic VM earns its existence, where BIR ML's instruction set must be rich enough to express algebraic pattern matching, and where the wide-language infrastructure must be fast enough to compile production numerical code.

Any language added beyond PASCALLI and BUCHAR inherits the full BUCLE stack for free, including the Intermediate VM machinery and the LLVM backend. The incremental cost is: grammar + AST contract + semantic rules + lowering rules. No new C++ infrastructure.

---

## C++ as a generated artefact

A language implemented in C++ must be maintained in C++. A language described in `.bg` + JSON + (eventually) BIR ML is maintained at the description level; the C++ is generated once and replaced whenever the description changes.

This principle is not about avoiding C++. BUCLE is written in C++. The principle is: **no language-defining concept should be expressed only in a C++ function body.** Grammar belongs in grammar files. Semantic rules belong in rule files. Lowering belongs in lowering descriptions. C++ that implements concepts belonging to these layers is a temporary scaffold, and its presence should be accompanied by a plan to generate it from the correct source of truth.

Pascalli's semantic passes and lowering are fully described in JSON and generated as compiled-in C++. BUBAS's lowering is fully described in JSON and generated the same way; its Tier C ops are implemented in C++ but are owned by the BUBAS language tree, not BUCLE core. That separation — generated generic machinery, language-owned specialisation — is the target state for every language in the system.

### DG-FMT-A — optional scalar spelling

When formatter output contains punctuation or a keyword only when a
source-shaped scalar is non-empty, the formatter vocabulary expresses that
condition directly. A generic non-empty-scalar token instruction was chosen
over adding a second boolean field to each affected language AST: the scalar's
presence already is the fact, and duplicating it would permit the canonical AST
and formatter condition to disagree. BUCHAR/3-10's optional `as <alias>` is the
first consumer.

### DG-FMT-7-A — where a closing keyword's position lives

**Resolved (BUCLE/FMT-7): on the AST kernel, beside the node's token.** The
formatter places a comment by the position of the node it precedes, and a node
knows one position: its token. A comment written before a closing keyword
(`end`, `until`, `else`, `::`) precedes no node, so it moved past the closer, in
BUCHAR `if` and `while` even above the statement, whose token follows its body.
AST dumps print every node's token kind, so any answer that changes a token or
adds a child moves goldens.

- **(a) A closing location on `BaseASTNode`, chosen.** An optional
  `SourceLocation`, set by the assembler instruction `ENDTOKEN<Reg>` from the
  current token and read by the formatter's `emit_comments_before_end`. It is
  no field, so the AST contract, AST dumps and every pass are untouched, and
  the generated parser executes the same instruction list, so the two parsers
  cannot disagree. A node whose own token trails its body places its comments
  from a child's token instead (`emit_comments_before_child`), so no token
  moved for it; only PASCALLI's unit sections and `initialization` and
  `finalization` blocks took their keyword as their token.
- **(b) A closing marker as an AST child field.** No kernel change, but a
  formatting-only child in each closing construct's `<lang>_ast.json`, a new
  line in every AST golden holding one, and a child kind every semantic and
  lowering walker meets.
- **(c) Comments anchored to the token stream.** The formatter would align
  each keyword it emits with the source tokens. No grammar or AST change, but
  the formatter inserts tokens the source lacks and drops ones it has (`()`
  after a parameterless procedure, a `;` before `end`, re-derived parentheses),
  and a misalignment misplaces a comment silently.

The rule a grammar follows is that a closer is recorded only on the node the
keyword belongs to: a PASCALLI `if` without `else` records none, because the
token after its branch closes an enclosing construct.

### DG-FMT-8-A — how the formatter proves it preserves a program

**Resolved (BUCLE/FMT-8): an AST round-trip over every repository source.** The
fmt goldens checked 21 hand-picked sources, and `fmt` deleted every BUCHAR
`case type` arm, `is` and `as`, and changed the value of `-(a ^ 2)` and of
PASCALLI's `1.0 / (-1.0 * pz)`, with no golden noticing. Formatting a valid
source must yield the same program, and the corpus that exercises every
construct already exists.

- **(a) Parse, format, reparse, compare ASTs, then format again for identical
  bytes, chosen.** Everything after the parser reads only the AST, so an equal
  AST is the same program, including for expected-error cases. It runs in
  minutes over about 2,800 sources in three languages and needs no harness
  change. The token a node is anchored to and the case of a PASCALLI or BUBAS
  identifier are not compared: no pass reads a token kind, and the formatters
  normalize case.
- **(b) Format a copy of the corpus and run the harness against it.** End to
  end, but 609 of 1,815 BUCHAR compile goldens carry source locations that
  formatting moves, the harness has no alternate cases root, and a golden
  observes less than the AST: a value never printed can change unseen.
- **(c) Both, with (b) as an opt-in deep run.** It would catch only what the
  AST does not show, which no pass reads.

### DG-FMT-8-B — when an operand of equal rank keeps its parentheses

**Resolved (BUCLE/FMT-8): by the side it stands on and how its operator
groups.** No AST keeps source parentheses, so the formatter re-derives them,
and one package flag decided equal rank for every position: BUCHAR wrapped both
sides (`(a - b) - c`), PASCALLI and BUBAS neither, which lost the parentheses of
`a / (b * c)`. `.`, `[]` and calls took no part at all, so `(a + b)[0]` became
`a + b[0]`.

- **(a) Side-aware, chosen.** `visit_child_expr` names the operand's side; an
  operator groups left unless `operatorAssociativity` says `right` or `none`;
  equal rank keeps its parentheses except on the side its operator groups
  toward, and an unnamed side keeps them. Ranking `.`, `[]` and calls with
  their object on the left then leaves `a.b.c` bare. The gate offered a list
  of right-grouping operators; no grammar has one, and BUCHAR's comparisons and
  BUBAS's comparisons and `^` do not chain, so the list became a map whose
  `none` keeps both sides wrapped.
- **(b) The same rule as two opcodes**, `visit_child_expr_left` and `_right`:
  identical behaviour, a larger vocabulary.
- **(c) Wrap equal rank everywhere.** JSON only, but `(a + b) + c` everywhere,
  and a ranked `.` would print `(a.b).c`, so postfix needed a second mechanism.

Each rank restates the grammar, and three did not. BUCHAR ranked unary minus
below `^`, but its grammar binds unary minus more tightly. PASCALLI ranked `and`
and `or` below the comparisons, but its grammar puts them at the levels of `*`
and `+`. BUBAS ranked unary minus with binary minus, but its grammar binds it
more tightly than `*`.

### DG-FMT-FIX-3-A — how a formatter avoids whitespace-only lines

**Resolved (PASCALLI/FMT-FIX-3): both a guarantee in `FmtContext` and a
conditional line break.** `emit_newline` wrote the indentation at once, so
any newline that met another newline, or a `pop_indent` before the line's
text, left a line of spaces. PASCALLI had twelve in its goldens: a `type`,
`const` or `var` block ended by a `terminator` sequence, and an empty
`begin end`, whose `STATEMENTS` is absent.

- **(a) An `emit_newline_if_child` opcode.** The empty body opens its line
  only when it has statements, so it prints `begin` / `end`. Only packages
  that use it change, but every other path to a whitespace-only line stays
  open.
- **(b) Lazy indentation in `FmtContext`.** `emit_newline` keeps the
  indentation of the depth it fires at and writes it before the line's first
  text; a newline before any text drops it, and so does text that opens with
  one, like the separator token `"\n"`. Every package loses its
  whitespace-only lines and no other line moves, but an empty body would still
  print a blank line.
- **(c) Both, chosen.** (b) is the guarantee for every language; (a) gives
  the empty body its layout. BUCHAR and BUBAS output did not change: neither
  had a whitespace-only line.
- **(d) Package JSON only.** It fixes the blocks and leaves the empty body.

The blocks and the missing blank lines are layout, not vocabulary, so they
are fixed in `pascalli_fmt.json`. A block lists its items as a `separator`
sequence followed by its last `;`, and a program ends each declaration
with a blank line.

### DG-FMT-FIX-4-A — how a comment reaches the line above an optional section keyword

**Resolved (PASCALLI/FMT-FIX-4): an `emit_keyword_if_child` opcode.** A
unit's `initialization` and `finalization` were printed by
`visit_child_guarded`, which breaks the line and writes its keyword in one
step, so a comment spliced before it ended up above the blank line. The
blank lines alone were expressible in `pascalli_fmt.json`; the comment was
not. The comment splicers always end on a fresh line, the section's end
location is its block's own `end`, and a keyword written as a verbatim token
ignores `--keyword-case`.

- **(a) `emit_keyword_if_child`, chosen.** A conditional primitive beside
  `emit_token_if_child` and `emit_newline_if_child`. The unit builds each
  section from primitives - line break, blank line, comments, keyword,
  indented block - and no other package's output moves.
- **(b) A comment flag on `visit_child_guarded`.** Shorter JSON, but one
  opcode would carry a whole section layout behind a switch.
- **(c) `visit_child_guarded` always splices before its keyword.** A comment
  between `else` and its branch's first token would move above `else`.
- **(d) Package JSON only.** The blank lines are fixed and the comments stay
  misplaced.

### DG-FMT-FIX-1-A — how a comment stays out of an expression

**Resolved (BUCHAR/FMT-FIX-1): the package and a guarantee in `FmtContext`.**
A BUCHAR `@` operator written as a statement placed no comments, so a call
inside it did, and `emit_comments_before` broke the line wherever that call
stood: `@simplify(a * ` / `# 1` / `sin(x) ...`. A call and a member access
place comments because each also stands as a statement, so the same splice
reached any call on a continuation line of a multi-line expression
(`let z := a +  # note` / `sin(a);`), which no corpus source showed.

- **(a) Package and core, chosen.** The `@` operator places its comments like
  a call, and `emit_comments_before` places nothing mid-line, so the comments
  wait for the next hook that opens a line. R8's "an expression hook places
  none" then holds by construction in every language. No PASCALLI or BUBAS
  output moved.
- **(b) Package JSON only.** It fixes every corpus source and leaves the
  continuation-line splice latent.
- **(c) Separate statement and expression hooks for calls and member access.**
  A statement-context variant chosen by item type, which `appliesTo`, one node
  type per variant, cannot express without a generator change, for the result
  of (a).

---

## Dimensional polymorphism

BUCHAR's implemented invariant is that a quantity is an `f64` magnitude at run
time and its dimension exists only in semantics. A proposed generic `quantity`
would have introduced compile-time dimension variables and unification over the
rational dimension-vector space, primarily so one symbolic transformation could
be checked across several physical theories.

That direction was withdrawn in 2026. `derive` supplies reusable symbolic
procedures, and `@dimcheck` proves their relative dimensional consistency from
explicit formal relations without adding dimension variables to the semantic
type system. The guarantee was the goal; inference would have bought shorter
source at substantially greater type-system cost.

Consequently, dimension-polymorphic record schemas remain inexpressible, and
bare generic `quantity`, exported symbolic `block`, `@dimension`, and `@units`
are not scheduled language features.

---

## An allocation failure is a diagnostic, and a FAIL names a defect

Two settlements from `BUCLE/RUNTIME-8`, kept together because the second is what
made the first measurable.

### DG-RT-L - what an unguarded allocation failure does

Resolved: **trap at the origin, with a diagnostic naming the operation.**

The question had been parked behind `DG-5-D` on the reading that closing it
chose a language contract - `let s = a + b;` has nowhere to put a failure. The
measurement changed the premise. Every allocation a compiled program performs
originates inside a runtime fragment, with the single exception of `Op::New`;
lowering only ever *consumes* a handle a fragment produced. So the failure has
exactly one origin per site, and that origin is a place where a diagnostic can
be issued with no surface-language channel existing to receive it. No answer
from `DG-5-D` is needed.

Threading a status out to the surface was declined as before, and for
`RUNTIME-7C`'s reason rather than a new one: the reporting policy already keys
on the call site, and a kernel reached through an operator traps. This makes an
allocation failure obey the policy the rest of the runtime already obeyed.
Leaving it alone was declined because a four-line string program crashed on 5 of
its 12 allocations, and `a.resize(1000000000000)` - an ordinary out-of-memory on
a plausible input - was an access violation with no flag set at all.

The recoverable path is untouched and remains the better answer wherever it
applies: a kernel with a workspace tests `bucle_rt_ws_failed` and aborts,
returning `ALLOCATION_FAILED` for its caller to report. There are two answers
and no third. `bucle_arc_alloc` keeps the null-returning contract `arc.hpp`
documents, because that null is what makes `BUCHAR/7-2B2`'s direct-factor
constructors failure-atomic.

### DG-RT-M - whether the diagnostic names its site

Resolved: **it names the operation**, at the cost of one string literal per
site: `runtime error: out of memory in 'dynarray.resize'`. This is how every
other trap in the runtime already reads - `buchar_dynarray_oob` prints the index
and the bound, `buchar_linalg_status_error` names the operator, and
`bucle_arith_divide_by_zero` takes the operator spelling as a compile-time
literal. The name is the language-level operation, not the C helper that held
the pointer: what a reader needs is which operation ran out.

### DG-RT-N - whether a bad extent traps in the same door

Resolved: **yes, both a negative count and one whose byte product would wrap.**
They are the same defect wearing two hats, and `bucle_rt_ws_take` has performed
exactly these two tests since `RUNTIME-7E`; folding them into the checked doors
is that check reaching the thirty call sites that never adopted the workspace.
Before it, `a.resize(2305843009213693952)` wrapped `2^61 * 8` to zero,
reallocated nothing and zero-filled `2^64` bytes.

The visible consequence is that `a.resize(-3)` traps at the `resize` instead of
silently setting an extent of -3 and leaving the next index to land on an
out-of-range trap reading `[0, -3)`. No golden moved, so nothing in the corpus
depended on the old behaviour.

### What a test verdict means

Resolved by the maintainer during `RUNTIME-8`, and binding on every harness lane
rather than on the one that raised it: **a `[FAIL]` names a defect that must be
fixed.** Six outcomes exist - expected data, wrong data, an expected error, an
unexpected error, a leak, a segfault - with a leak and a segfault never accepted,
under `--emit exe` or under the JIT alike.

There is no seventh. In particular a lane the harness cannot run is a `[SKIP]`
with its reason printed, never a `[FAIL]`: there is nothing to fix, and a red
line no fix can clear teaches a reader to ignore red. What a `[SKIP]` must never
be is silent, because an unobserved lane that looks green is worse than no lane.

The rule paid for itself immediately. `expect_alloc_fault` had been exe-only
since `BUCLE/HARN-7`, which believed a JIT access violation reached the harness
as exit 0; `BUCLE/HARN-9` measured `0xC0000005` in both modes and corrected
`docs/cli/run.md` but left the refusal standing, so a marked case scored `[FAIL]`
under `--execution jit` with no defect behind it. The sweep now runs in both
modes against one golden - the classification is a property of the emitted
program rather than of how it was executed, and a difference between them would
itself be a parity defect (P6).

The full statement lives in `tests/harness/README.md`, which is where a case
author reads it.

### DG-HARN-A - where compile-suite cost fixes belong

Resolved for `BUCLE/HARN-12`: **make allocation-fault selection run-time state
first, and leave compiler unit-object caching to `BUCLE/HARN-12B`.** The fault
sweep's injection point changes which execution path is observed, not the
program being compiled. Burning that point into LLVM forced N+1 identical
compilations for N allocations. An instrumented executable now keeps the CLI
value as its default and reads `BUCLE_FAULT_ALLOC` once at startup, allowing the
harness to compile under `--fault-alloc 0` once and select 0..N across isolated
runs. This removes repeated work without removing a classification or golden.

The unit cache is separate because its key is a correctness boundary: a stale
unit object can make a test pass against source it did not compile. Its explicit
compiler-side contract, cache location, identity inputs, and invalidation test
belong to HARN-12B rather than to the mechanically independent fault selector.

Heap-balance probes continue in both modes under parity. They observe generated
program behavior, and a mode-specific ownership defect is itself a parity
failure. Longest-processing-time-first scheduling is deferred until the
remaining cost drivers are removed and a stable timing source exists; ordering
the old outliers before removing their repeated compilation would optimize the
wrong workload.

### DG-HARN-B - unit-object cache surface and lifecycle

Resolved for `BUCLE/HARN-12B`: **the compiler accepts an explicit
`--unit-cache-dir`, and the harness owns a scratch directory per selected
build.** Cache validity is a compiler correctness decision, so an environment
variable understood only by the harness would hide the surface needed to
reproduce a hit. A persistent user cache would add eviction, versioning, and
user-state policy before measured developer workflows justify them.

The explicit directory keeps the feature opt-in: an ordinary compile creates
no persistent state. Harness cases, heap probes, and allocation-fault probes
share the selected build's scratch directory, while the compiler alone keys,
verifies, restores, and atomically publishes immutable entries. Persistence can
therefore be added later without changing what makes an object reusable.

## A rule's purpose outranks its form

**DG-LA4-A resolved: a language may share one audited private header among its
own fragments.**

LA4 says a runtime fragment restates neither a CRT declaration, nor an ARC
layout, nor a string layout, nor an allocation convention of its own. That is a
negative rule, and it earns its place: a fragment that declares `malloc` itself
diverges from `bucle_rt_platform.h` where the CRT audit cannot see it, and a
fragment that restates the ARC object layout diverges silently and forever.

It was written as a positive allowlist of includes, which is cheap to check by
eye and was correct for every case its author had. BUCHAR/7-2C found the case
they did not have: two fragments of one language needing to agree on that
language's own struct - `BucharDirectAnalysis`, describing BUCHAR's own resource,
about which no BUCLE header has any opinion. The letter forbade it. The purpose
did not care.

What the phase did instead is the part worth recording. It kept one fragment,
and wrote into the sequencing notes that two future phases must not share a
worktree wave - a scheduling constraint on work that has nothing to do with
scheduling, invented to serve a rule that was not aimed at it. That is the
signature of this failure: not a blocked change, but process debt accreting
around the block, in a document that then teaches the debt to everyone who
reads it.

So the resolution widens the allowlist by exactly one category, scoped to a
single language's own fragments, and makes the constraint that justified the
original rule machine-checked for the first time -
`check_runtime_fragments.py` rejects a private header that includes anything
outside the BUCLE-owned set, declares a CRT or `bucle_*` symbol, or redefines a
type a BUCLE header owns. The rule is now enforced where it was previously
trusted, which is a net tightening even as the allowlist grows.

The rejected alternatives are worth naming. Splitting with opaque handles - each
backend's state hidden behind `void*` and nine described ABI symbols - preserved
LA4's letter and made ownership worse, since the dispatcher that owns a
resource's lifetime could no longer see its state. Dropping the allowlist for the
negative rule alone was more principled and declined: the allowlist's cheapness
is a feature, and it would have admitted cross-language sharing, which is a real
coupling hazard nobody asked for.

The general form, because it will recur. **When a rule's purpose is negative but
its implementation is an allowlist, an over-block is a defect in the
implementation, not a constraint to design around.** The fix is to widen the
allowlist by one auditable category. Anyone who finds themselves adding a
scheduling rule, a naming convention, or a documentation note to accommodate such
a block should raise the rule instead - the maintainer owns architecture, and a
rule that has started costing more than it protects is an architectural question.

**It recurred in the next phase.** BUCHAR/7-2D's provider registry has to read
the layout of `buchar_direct_provider_v1`, the frozen table a third-party
adapter fills in - and that header is not private, which is the whole point of
it: it is the one file such an adapter includes, outside this repository, with
nothing else from this tree. The allowlist admitted the private category and not
that one.

The alternative was a host-side copy of the layout. That is worse than the
7-2C case it resembles, because the two statements would live on opposite sides
of a distribution boundary: nothing keeps them equal, nobody rebuilds both, and
a divergence miscomputes rather than failing to link. It is exactly what the
private category's third limit forbids, one level further out where the audit
could not see it.

So the allowlist grew by a second audited category on the same terms, with the
limits restated for a reader who has nothing else from this tree - freestanding
C headers only, no symbol declared at all, no type a BUCLE header owns, never
included across languages - and `check_runtime_fragments.py` gained the check
that enforces them. Two applications is enough to call the general form load
bearing rather than a rationalization of one case.

## Validation commands are named, runnable contracts

A checked-in command is part of the repository interface: it must select a
build whose provenance is known and it must name an entry point that still
exists. A command that silently finds whichever build happens to be present is
not reproducible validation, while a command naming a deleted tree is not
documentation at all.

### DG-UPDATE-6-A — the legacy PASCALLI test tree

Resolved: **delete the tree.** `tests/pascalli/legacy/` duplicated lexer and
parser coverage now owned by the unified harness, but retained obsolete source
formats, Windows scripts, and captured logs. Keeping it frozen would continue
to make repository-wide command surveys rediscover non-runnable instructions;
maintaining it would create a second validation contract without adding
coverage. Removal makes the active harness the sole PASCALLI test authority.

### DG-UPDATE-6-B — the Windows script source-mode switch

Resolved: **the active path is Dev and the commented alternative is Stable.**
The repository has two Release trees and no Debug preset. Keeping the commented
line preserves a useful one-line switch between generated and submitted
language sources without advertising a configuration of another ABI that no
longer exists.

The gate identifiers retain their original names as stable references; the
phase that carried both decisions is `DOCS/UPDATE-16`.

## The shipped BUCHAR guide names its language

### DG-UPDATE-25-A — rename scope

Resolved: **rename BUCHAR's guide and authoring master only.** BUCHAR is the
generated guide included in the install image and the subject of the requested
public filename. PASCALLI and BUBAS keep their handwritten
`language_ai_guide.md` files. Validation therefore uses an explicit
per-language filename map rather than implying that a mixed convention is a
universal path rule. BUCHAR/1-60, at the maintainer's direction, gave PASCALLI
the same shape: its guide is `pascalli_ai_guide.md`, generated from
`pascalli_ai_guide_master.md`. BUBAS keeps `language_ai_guide.md`.

### DG-UPDATE-25-C — public filename

Resolved: **`buchar_ai_guide.md`.** It preserves the established AI-guide
identity while making the language visible in links, installed documentation,
and search results. The generated authoring source follows it as
`buchar_ai_guide_master.md`; the shared authoring-contract document keeps its
generic name because it governs all languages.

## The program target is decoupled from the host toolchain

A BUCHAR/PASCALLI/BUBAS program's target — ABI, CPU baseline, C runtime,
linker — must never be inferred from whatever toolchain built the compiler
itself. The compiler is built by a self-hosted LLVM-MinGW toolchain today and
was built by MSVC clang-cl before it; either way, `--emit exe` must produce the
same program. The resolved gates below own the deployment rationale; the phase
logs carry its staging, T1 through T5.

### DG-TC-A — what a BUCHAR program targets

Resolved: **MinGW-UCRT is the only target.** The MSVC-style `lld::WinLink`
driver and its `-defaultlib:msvcrt`/`-defaultlib:legacy_stdio_definitions`
recipe were deleted from `linkObjects()` rather than kept as a fallback behind
a flag. One target means one link recipe and one set of goldens; a regression
in the deleted MSVC path is now caught by its absence rather than by a second
path quietly rotting unexercised.

### DG-TC-B — program CPU baseline

Resolved: **`x86-64-v3` (AVX2 + FMA) is the default baseline**, matching the
baseline `BUCLE/RUNTIME-7H` already builds the numeric runtime fragments at
(DG-RT-G) — one CPU floor for both the fragments and the programs that call
them, rather than a fragment built wide and a program that can't use it.
`--cpu native` (`EmitOptions::cpuNative`) opts into `getHostCPUName()` for a
build tuned to the compiling machine. This trades away 7-H's/7-K's measured
speedups on a plain default build in exchange for AVX2 being a stated,
consistent requirement rather than an accident of the build machine's CPU.

### DG-TC-C — sysroot delivery

Resolved: **a directory beside the compiler executable**, packaged by CMake
(`BUCLE_TARGET_SYSROOT_SOURCE`) into `<exe dir>/lib/targets/x86_64-windows-ucrt/`
with a `toolchain.json` manifest, and located at run time relative to the
running executable (`GetModuleFileNameW`), never through an environment
variable. Thirteen files, ~4.3 MB, inspectable, and a missing or corrupt file
produces a diagnostic instead of a silent wrong link. Embedding the sysroot in
the executable remains a possible later packaging refinement; it does not
change this architecture.

### DG-TC-D — the JIT's compiler-support symbols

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

## A program computes the same numbers on every machine

### DG-7-23-A - how the elementary functions are made machine-independent

Resolved on 2026-10-31: **a program carries its own elementary functions.**
`BUCLE/RUNTIME-15-LIBM` replaces the C runtime behind every `bucle_rt_*` math
door with code compiled into the program, and the compiler folds constants with
the same code.

The defect that opened it was two examples, `pde/02` and `pde/09`, whose
tracked results changed with the machine that recorded them. The cause was
measured rather than inferred. Their solves are pure arithmetic and `sqrt`; the
only function they take from outside is `pow`, which the residual calls with
the exponents 3 and 4. The executables built on an Intel Core Ultra 5 238V
(Windows 11, `ucrtbase` 10.0.26100) and run unchanged on an Intel i7-10700
(Windows 10, `ucrtbase` 10.0.19041) rewrote 18 result files, and `pde/02`'s
output there was byte for byte the state the alternating re-recordings had
carried. A digest of each function over two million inputs agreed between the
two runtimes for `sin`, `cos`, `exp`, `log` and `log10`, and disagreed for every
`pow`. The executable is identical, so the answer depends on which
`ucrtbase.dll` the machine happens to have - a system component that Windows
updates on its own.

Two explanations did not survive the measurement. UCRT's own FMA3 dispatch,
which moves `sin` and `cos` on about one input in a hundred, changes nothing in
either example: neither reaches `sin` or `cos`, and the newer runtime's `pow`
has no FMA3 path at all. And the solver tolerance is not where the difference
starts: it starts in the residual, so a tighter solve moves the same digits.

Four mechanisms were weighed:

- **Unroll a real power whose exponent is a known integer** into
  multiplications, as DG-1-67-A does for integers. It removes `pow` from both
  examples and is a local change, but it leaves every other function to the
  machine, and `pde/07` already shows `sin` doing the same thing.
- **Own the elementary functions**, chosen. It removes the dependence for every
  function and every program at once, and makes `bucle run` and `--emit exe`
  compute with the same code rather than with whatever each one binds to.
- **Print only the digits the computation resolves.** Rounding to fewer digits
  makes a flip rarer and never impossible, because two values a bit apart can
  always straddle the cut, and these examples print quantities that are
  rounding error by construction.
- **Compare result files with a tolerance** in `check_examples.py`. It stops
  the re-recordings without making the output the same, which was the
  requirement.

### DG-7-23-B - where the elementary functions come from

Resolved on 2026-10-31: **LLVM libc, at the tag the toolchain is built from,
compiled as a C++ runtime fragment.** The pinned copy lives under
`third_party/`; the same sources serve the program's runtime module and the
compiler's constant folding.

The licence decided it. `DG-LICENCE-F` tells the author of a compiled program
that this project asks nothing of them, because the runtime is Apache-2.0 WITH
LLVM-exception and the exception waives attribution for code embedded by
compiling. Code that enters every program has to keep that true. LLVM libc is
under the same licence; CORE-MATH, the other correctly rounded C library, is
MIT, and would have given every compiled program a notice to carry.

At `llvmorg-22.1.8` LLVM libc's double `sin`, `cos`, `tan`, `asin`, `acos`,
`exp`, `expm1`, `log`, `log2`, `log10`, `log1p` and `hypot` are correctly
rounded; `pow`, `atan` and `atan2` are within one ulp. Either is enough here:
what makes the result the same everywhere is that the code is fixed and inside
the program, and correct rounding adds that it is also the same as any other
correctly rounded library. It has no double `sinh`, `cosh` or `tanh`, so those
are written over its `exp` and `expm1`.

Rejected: **translating LLVM libc into C** to fit the existing C17-only
fragment build. It is a large hand translation of templated code that stays
correctly rounded only if every detail survives, and it drifts from upstream the
day it lands. Rejected: **CORE-MATH**, for the licence above, although it is C,
correctly rounded throughout and would have fitted the existing build
unchanged. Admitting one C++ fragment is the cost of the choice: the fragment
build, its audit and LA4's wording each learn that a fragment may be C++.

## A subprogram is visible throughout the file that declares it

### DG-CALLBIND-A - is a forward reference legal?

Resolved (`BUCLE/CALLBIND-1`): **legal**. Every top-level subprogram of a file is
visible throughout it, in BUCHAR and in PASCALLI alike, and PASCALLI's `forward`
becomes an optional spelling rather than a requirement.

The gate was raised by a defect: a subprogram calling one declared further down
the same file compiled clean, linked, exited 0, and computed nothing. The call
was not mis-lowered - it was absent, and at `-O0` the caller returned an
uninitialised `alloca`. No diagnostic, no crash, a plausible-looking wrong
number, and `--verify-bir` / `--verify-llvm` both passed, because the module that
resulted was well-formed. It simply did not say what the source said.

Two premises the gate was written on did not survive the measurement, and both
narrowed the question. Semantics *does* bind such a callee: `--print-sem` shows
the callee identifier resolved to the later subprogram's symbol in both
languages, because `func_callee` is excluded only from the unknown-identifier
check and BUCHAR's forward-reference check deliberately guards `Variable`
symbols alone. And the silent return was not one site but four - a call with
arguments, a procedure call, the zero-argument function-value idiom, and a
subprogram passed as an argument - each of which declined to emit and said
nothing.

So both languages already *accepted* the shape; only lowering failed to honour
it. That is what settles the gate. Refusing forward references (A2) would have
meant adding a new refusal to two languages whose semantics admit the program
today, and making `forward` semantically mandatory in PASCALLI where it is
currently load-bearing only by accident - it happens to create the BIR function
early. Legality costs a pre-pass over one declaration list, and mutual recursion
is a shape no ordering rule can express at all.

The repair's shape matters as much as its answer. The pre-pass does not derive a
signature of its own: it hands each subprogram declaration back to the language's
own routine-declaration op with `LoweringContext::declareRoutinesOnly` set, so
the op builds exactly the signature it would build for the definition and stops
before the body. One place decides what a subprogram's BIR signature is. The
alternative - a second derivation from `sem::Type` - is the mistake BUCHAR's
cross-module stub path already records, where a hand-built signature silently
truncated an aggregate return to its first eight bytes.

Which node types declare a subprogram is the only language-specific input, so it
is a Tier-B parameter (`routineDeclNodeTypes`) supplied from
`languages/<lang>/lowering/<lang>_lower.json`, not a name in core.

The other half is repaired unconditionally, and would have been under either
answer: a lowering site that can decline to emit a call and say nothing is a
defect in any design. Each of the four now reports through `C.lowerError` instead
of returning. Under this answer they are internal-consistency checks that a
well-formed compile never reaches; under the refused answer they would have been
unreachable because semantics refused the program first. SG1 puts the diagnosis
of an unresolvable name in semantics either way.

## A program reads its command line from the platform, not from `main`

`BUCLE/CMDLN-ARGS-1` gave compiled programs their command-line arguments. Its
four gates were resolved together, each on the recommended option.

### DG-CMDLN-A - how the arguments reach the runtime

Resolved: **the runtime parses the platform command line and the JIT supplies
it.** `bucle_args_rt` reads `GetCommandLineW` through a door in
`bucle_rt_platform.h` and splits it with the UCRT's own rules on every call.
Under `bucle run`, `jit.cpp` defines `GetCommandLineW` in its hand-defined table
as a host thunk returning a command line composed from the `run` arguments,
quoted by the same rules.

Rejected: **`main(argc, argv)`.** It changes `main`'s signature in every
language's BIR and LLVM, enters core lowering, keeps process-wide state, and
inherits the C runtime's code-page-converted `argv`, which is lossy in an
executable without a UTF-8 manifest. Rejected: **a host-seeded runtime global.**
It is two code paths agreeing rather than one, caches process state against
DG-1-18-D, and its table is an allocation HEAPTRC would have to forgive.

What settles it is that one splitter serves both domains, so an executable and a
JIT run agree on where an argument ends by construction, and the answer needs no
state and no golden it does not add.

### DG-CMDLN-B - the neutral ABI

Resolved: `bucle_args_count() -> i64` is the number of user arguments, excluding
the program name; `bucle_args_get(i64) -> ptr` returns index 0 as the program
name and `1..count` as the user arguments, as a fresh language string. An index
out of range yields an empty string rather than a trap, so the primitive carries
no language policy. The program name differs by domain - the executable's path,
or the source file's path under `run` - and no golden prints it. Neither symbol
is ever marked pure: the getter allocates a fresh +1 per call.

### DG-CMDLN-C - how BUBAS builds the returned string

Resolved: **BUBAS adopts the shared adapter** `bucle_string_arc_from_bytes`, over
its own `bubas_string_from_cstr`. Rejected: a byte-copy ABI beside the getter,
which would have given BUCHAR and PASCALLI a two-call protocol they do not need,
and a BUBAS-private wrapper fragment, which is a second ABI for one question.

### DG-CMDLN-D - the language spellings

Resolved, each on the language's own precedent for a runtime-backed builtin:

| Language | Surface | Mechanism |
| --- | --- | --- |
| BUCHAR | `argc() -> int`, `argv(i: int) -> string` | `tables.builtins`, as `now()` |
| PASCALLI | `ParamCount`, `ParamStr(i)` | `valueBuiltins` and `builtins`, as Turbo Pascal |
| BUBAS | `COMMANDCOUNT`, `COMMAND$(i)` | a keyword atom as `TIMER`, and a string function as `CHR$` |

Rejected for BUCHAR: `args() -> list[string]`, which is better written later as
BUCHAR library code over the two primitives. Rejected for BUBAS: QuickBASIC's
argument-less `COMMAND$` returning the whole tail, which cannot express an
argument that contains a space.

## The first distribution serves the physicist who writes BUCHAR

`BUCHAR/INSTALL-1` plans the first install suite. Its audience decides its
contents: a programmer-physicist writes, compiles, and runs BUCHAR programs,
and never generates language products, writes grammars, or selects a
compilation pipeline. Every gate below is resolved; the campaign and its
stages are in `docs/references/phases/buchar-install.md`.

### DG-INSTALL-1-A - which executables ship

Resolved (2026-09-15): **`buchar.exe` alone.** The hardcoded cut CLI carries
everything the audience uses - `compile`, `run`, `fmt`, and the inspection
commands `lex` and `parse` - with the target sysroot and the standard library
beside it.

Rejected: **`buchar.exe` with `bucle.exe` as an optional component**, the
option first recommended. `bucle`'s own surface is `gen`, `submit`, and
`--mode dynamic`, which exist to author and verify a language, and a
programmer-physicist can make no use of any of them. An optional component
still costs a second 93 MB executable to build, sign, audit, and explain.
Rejected: **all four CLIs** (~360 MB), which ships PASCALLI and BUBAS, proving
grounds rather than shipped languages, to readers who did not ask for them.
Rejected: **every CLI over one shared LLVM DLL**, which recovers the size by
reversing T4's static self-containment and reintroducing DLL search as a
failure mode. Rejected: **one installer per language**, which answers a
multi-language audience this release does not have.

**Amended (2026-09-24), withdrawn (2026-09-25): the resolution is
`buchar.exe` alone, as first decided.** The amendment admitted `bu_help.exe`
because DG-INSTALL-1-I had chosen to render the documentation at read time,
which needed a viewer in the image. That gate is reversed below and the viewer
does not exist, so the executable it added is withdrawn with it and the
original one-executable resolution stands unqualified.

The withdrawal is recorded rather than deleted because it is evidence about
this gate, not only about the other one. The amendment argued that the viewer
did not reopen the gate's reasoning - no language surface, no LLVM, a few
megabytes - and that argument was sound as far as it went. What it did not
weigh is that a second shipped executable is a second signed artefact, a second
entry on every release checklist, and, because this one would have opened a
listening socket, a second thing to explain to a reader's IT department. Those
costs sit in `OTHER/SIGN-1` and in the viewer's own phase rather than here, so
this gate saw only the half of the price that was cheap. A future amendment
admitting a second executable should be read with that in mind.

### DG-INSTALL-1-B - installed layout

Resolved (2026-09-24): **flat - everything in the executable's own directory.**
`buchar.exe`, `lib/targets/`, `languages/buchar/stdlib/`, `docs/`,
`examples/`, `editors/` and `licenses/` sit side by side. The list named
`bu_help.exe` until DG-INSTALL-1-I's reversal on 2026-09-25 withdrew it; the
layout itself is unaffected, since `docs/` now holds rendered HTML rather than
Markdown and resolves from the executable exactly as before.

Rejected: **the concept document's `bin/` split**, which is the conventional
shape and the one section 4.2 has described since before the toolchain moved.
It is rejected because every lookup in the compiler resolves relative to the
executable - the sysroot through `pipeline.cpp`, the standard library through
`module_search_roots`, the licence table through `licence_command.cpp`, all of
them from `GetModuleFileNameW` - so the split would require each to learn a
second place to look, "the executable's directory, then its parent". A
convention is not worth a core change that adds a fallback to three lookups and
a second answer to the question *where does this live*.

The decision was taken against a working image rather than against the code: a
prototype staged in the flat layout compiled and ran a standard-library
importer on the first attempt. That also settled a fact the specification had
inferred - installing `languages/buchar/stdlib/` beside the executable
activates the install lookup with no code change - which had never been
demonstrated, because no build tree has ever contained a `languages/`
directory.

### DG-INSTALL-1-C - install scope and upgrade model

Resolved (2026-09-24): **per-user, no elevation**, at
`%LOCALAPPDATA%\Programs\Buchar`, upgraded in place, with optional per-user
`PATH` registration.

An institution's machine is often one its user cannot elevate on, and the
audience is in institutions. Per-user also removes the UAC dialog, which
matters more here than it usually would: a first run can show two dialogs, one
from SmartScreen and one from elevation, and this is the one entirely within
the project's control.

Rejected: **per-machine under `Program Files`**. It was rejected on the merits
rather than on an unknown, and that distinction is worth recording, because the
unknown was removed first. The option rested on the compiler never writing
beside itself, which the specification carried as an assumption; S0 measured
it, finding 47 files byte-identical after a compile and a run from the image,
so the option was real when it was declined. It serves a shared lab machine,
the first
release does not have one, and it costs elevation on every install and upgrade.
Rejected: **versioned side-by-side**, which lets a project pin the compiler
that produced its results - a genuine academic need - but buys it with upgrade
and uninstall logic that has to decide which version a user meant, for a
project that has published one version.

### DG-INSTALL-1-D - installer technology

Resolved (2026-09-24): **CPack's Inno Setup generator.** It consumes the
install components directly, produces one executable, installs per-user
cleanly, compresses well, and signs the uninstaller it generates through its
`SignTool` directive - which matters because an unsigned uninstaller is an
unsigned executable the user runs later, on a machine where the publisher was
already trusted.

The prerequisite was verified rather than assumed, and that is what let the
gate close here: the installed CMake is 3.31.0-rc1 and lists `INNOSETUP` among
its CPack generators, and Inno Setup 6 is installed. Nothing has to be
obtained.

Rejected: **an archive plus a package-manager manifest**, the cheapest option,
which registers no `PATH` and installs no editor support. Rejected: **WiX
MSI**, whose Group Policy and Intune deployment answers an enterprise audience
this release does not have and whose per-user form is awkward. Rejected:
**NSIS**, whose usual `PATH` plugins truncate a long `PATH` - a real data-loss
risk in a user's own environment, not worth accepting for familiarity.
Rejected: **MSIX**, which mandates signing before a signing identity exists,
exposes CLI aliases only, and integrates poorly with an editor.

### DG-INSTALL-1-E - provider packs

Resolved (2026-09-24): **not shipped.** An external direct solver is built by
the user from `docs/howto/enable_external_direct_solvers.md`, which therefore
joins the shipped documentation set: a how-to nobody can read is not a route.

Rejected: **prebuilt redistributable templates.** `OTHER/LICENCE-5` had already
delivered the licence input, and it turned out to be asymmetric.
`providers/superlu/licenses/NOTICE-buchar-superlu-pack.txt` states what a built
SuperLU pack contains and why MC64 is deliberately absent, verified against the
DLL's symbol table - so that half was closer to ready than the gate assumed.
Intel's oneMKL terms are unreviewed and nothing in this repository reviews
them. Shipping packs would put a third-party licence review on the release
path, for a convenience the audience can obtain itself from a page it already
has.

### DG-INSTALL-1-F - non-ASCII install paths

Resolved (2026-09-24): **supported; no special handling, and a release gate
that keeps it so.** The gate's premise was false.

It asked how an installer should cope with a defect, and the defect does not
exist. `BUCLE/TOOLCHAIN` T4 made UTF-8 the process active code page through a
manifest applied to every shipped CLI, which closed the question at the process
level - the comment in `CMakeLists.txt` says exactly that, and why it is a
manifest rather than a conversion in `main()`. The only document asserting
otherwise was `tests/runtime/check_clean_machine.py`'s own prose, written
before T4 and never revisited; two phases read it and carried the claim
forward.

Measured: the checker reports both of its non-ASCII checks passing, and a
prototype image staged on a path carrying Czech diacritics compiled a
standard-library importer, emitted an executable into a non-ASCII output
directory, ran it, and printed its own path with the diacritics intact.

Rejected: **refusing a non-ASCII target path in the installer**, which was the
recommendation and would have blocked every user whose Windows account name
carries diacritics - ordinary rather than exotic in the first users'
population, and unavoidable under a per-user install, because the account name
is in `%LOCALAPPDATA%`. Rejected: **fixing the exe-path lookups**, a core
change to code that is already correct.

The lesson is the part worth keeping. A claim about a defect lived in a test
script's docstring, where nothing checks prose, and outlived the defect by two
phases and two specifications. What replaces the gate is an assertion rather
than a belief: the image audit gains a non-ASCII *install directory* case,
because the existing checks cover non-ASCII source and output paths and never
covered the directory the compiler is installed in - which is exactly why a
false claim about it could survive.

**Amended (2026-09-28): the adapters ship; the vendor runtime does not.**
The gate itself said to ask again - *"if the audience will not build one, the
capability is documented and unreachable for them, and only a prebuilt pack or
a download closes that"* - and the answer turns out not to need either.

**What ships is the adapter and nothing else.** An adapter is ours,
Apache-2.0, about 67 KB, and contains no vendor code, so shipping one needs no
third-party licence review. That review was the whole of the original
objection: oneMKL's terms are unreviewed and nothing in this repository
reviews them. They stay unreviewed, because nothing here redistributes Intel's
code.

**The vendor runtime is staged from the user's own installation.**
`BUCHAR/INSTALL-3`'s installer detects an existing oneMKL and, with the user's
consent, copies *that user's own already-licensed* DLLs next to the adapter.
Copying files a user already holds a licence for, on their own machine, is not
redistribution by this project. `providers/onemkl/stage_pack.py` already knows
which files those are and why each is mandatory, so the installer inherits a
measured list rather than inventing one.

**Why staging is necessary at all, rather than simply detecting.** This is the
part that decides the mechanism, and it is a property of code rather than of
licensing. The provider loader uses
`LOAD_LIBRARY_SEARCH_DEFAULT_DIRS | LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR`, which
resolves a loaded adapter's own imports from the application directory,
System32, directories added with `AddDllDirectory`, and the adapter's own
directory - and deliberately *not* from `%PATH%` or the working directory,
because a dependent DLL taken from either is a preloading vector. Intel's
installer puts oneMKL on `%PATH%` through `setvars.bat`. So detecting an
installed oneMKL and stopping there produces an adapter that loads and then
fails to resolve `mkl_rt.3.dll`: the DLL is on the machine, and the loader is
correctly refusing to look where it is. Putting the user's copy in the
adapter's own directory is what the existing policy already permits, which is
why this needs no core change.

Rejected: **redistributing a prebuilt oneMKL pack**, the option the original
gate declined, for its unchanged reason. Rejected: **installing the adapter
into Intel's own directory** so its imports resolve in place, which works and
costs elevation under `%ProgramFiles%` - against `DG-INSTALL-1-C`'s per-user,
no-elevation resolution - and writes into a vendor's tree. Rejected:
**widening the loader to search `%PATH%`**, which would trade a security
property the runtime documents at length for an installer's convenience.

Two things the amendment does **not** settle. Shipping the adapter does not
make a provider reachable: discovery inspects `BUCHAR_DIRECT_PROVIDER` and
`<directory of the running executable>/providers/direct_v1.index`, and *"not
the compiler installation"* is one of the things it says in as many words.
Placing the pack, and writing the index, is the installer's act and is gated
in `BUCHAR/INSTALL-3`.

**SuperLU ships WHOLE, and oneMKL does not, and the asymmetry is the
resolution rather than an inconsistency.** The first draft of this amendment
shipped both as adapters alone, on the reasoning that redistributing SuperLU
was a separate decision nobody had taken. The maintainer took it, and was
right to: SuperLU has no usable Windows binary distribution - certainly none
built for the ABI this loader accepts - so an adapter with nothing to load is
a capability nobody can reach, which is the objection this very gate raised
against the how-to, one level further down. It is BSD-3, its notices are
authored and audited, and `build_superlu_provider.ps1` already produces a
complete pack with a manifest and per-file hashes. The image carries that
pack.

oneMKL cannot be treated the same way for a reason that is not caution: its
runtime is Intel's to license to the user, so the only part that is ours to
ship is the adapter. The two are asymmetric because the licences are, not
because the intent is.

**Shipping the SuperLU pack made a release binary state where it was built,
and that had to be fixed before it could ship.** SuperLU's `ABORT` macros
expand `__FILE__`, so `libsuperlu.dll` carried 27 occurrences of the
maintainer's worktree - the precise disclosure `BUCLE/REPRO-1` exists to
refuse, arriving through a vendor build rather than through ours.
`check_install_image.py` caught it the first time the DLL entered an image.
The remedy is the one `bucle_add_runtime_fragment` already applies to our own
fragments, `-ffile-prefix-map`, now passed to SuperLU's own configure; a
diagnostic still names `superlu-7.0.1\SRC\util.c`, which is a file a reader
can look up upstream. The rule this establishes is general: **a vendor binary
entering the image is subject to the same scan as ours, and vendoring one
means owning its build flags.**

**The shipped index is what makes it work with no configuration**, and it
works for `buchar run` only. Discovery reads
`<directory of the running executable>/providers/direct_v1.index`, and under
`buchar run` the running executable is `buchar.exe`, beside which the image
puts the pack. A compiled program has its own directory and finds nothing
until the pack is copied beside it or `BUCHAR_DIRECT_PROVIDER` names it. Both
halves are measured and both are in the shipped how-to, because the half that
surprises is the one where a solve that used SuperLU under `buchar run`
quietly uses the native solver once it is compiled - under `dfp_auto`, which
is defined not to treat a missing provider as an error.

### DG-INSTALL-1-G - signing and distribution channel

Resolved (2026-09-24): **Authenticode over every shipped PE, with an RFC 3161
timestamp countersignature, a published SHA-256, and a winget manifest.**

The objective is that a physicist who downloads the installer on Windows 11 can
run it without being told the file is dangerous and its publisher unknown. That
is a statement about Microsoft Defender SmartScreen, which filters on
*reputation* rather than on the presence of a signature, and reputation
attaches to an identity. An unsigned file has none: it accrues reputation
against its own hash, so every rebuilt release starts from zero and warns every
early user. A signed file accrues reputation against the certificate, so it
carries across releases and across the installer, the compiler and the viewer
alike.

Rejected: **unsigned with a published hash**, the cheap option, which cannot
meet the objective for the reason above - a checksum proves the file was not
altered in transit and says nothing to SmartScreen. Rejected: **signing plus an
in-product update check**, which puts network behaviour inside a compiler and
an update service in the maintainer's hands, for a convenience a download page
already provides.

What this gate deliberately does not decide is the certificate class, and that
is where the cost is. Extended validation carries immediate SmartScreen
reputation and is issued to organisations; `DG-LICENCE-A` resolved the
copyright holder to Pavel Mokry, the natural person, keeping the path to a
company open rather than taking it. So the choice is between a standard
individual certificate with a reputation-building first release, and forming an
entity before the release. That is a business decision with a lead time of
weeks, it is taken at `OTHER/SIGN-1`'s DG-SIGN-1-A, and it is the item on this
campaign's critical path that no engineering can shorten.

A signature also cannot be promised to silence the warning. Microsoft publishes
no service level for SmartScreen, so the release note says what the signature
does - identifies the publisher, and lets reputation accumulate - and not what
Windows will do with it.

### DG-INSTALL-1-I - documentation format

Resolved (2026-09-25, reversing the resolution of 2026-09-24): **the
documentation is rendered to HTML at release and the image ships the rendered
corpus.** The same render is what the published documentation site is built
from. There is no viewer executable and nothing renders on the reader's
machine.

**What the gate first decided, and why it is reversed.** On 2026-09-24 this
gate chose to render at *read* time, in a `bu_help.exe` that would serve the
installed Markdown to a browser over loopback. That resolution rested on one
claim: that HTML rendered at packaging time "puts a second copy of every page
in the image, with rewritten links, drifting from the canonical text", so that
a defect would have two homes and the packaged one would be the one the reader
sees. Three things retire the claim.

**The corpus is already derived, so the drift objection was answered before it
was raised.** `docs/languages/buchar/overview/buchar_ai_guide.md` opens with
`<!-- Generated file. Do not edit directly. -->`. It is generated by
`tests/docs/render_snippet_docs.py` from an authoring master and live harness
cases, `validate_agent_docs.py` fails on stale output, and it is roughly half
the shipped set by line count. "The image ships the canonical Markdown" was
therefore not true of the largest page in it. Canonical input, derived output
and a staleness gate is this repository's central pattern - `bucle gen`,
`bucle submit`, `generated_files.json`, the idempotence checks - and HTML is
one more derived stage of it, governed by the discipline that already exists:
never edit the derived copy, and fail when it is stale. A render performed at
release, from Markdown that is already final, cannot be stale at all.

**A published documentation site was not on the table and changes the
economics.** The original gate weighed a renderer as a cost of the installer
decision. A site needs Markdown-to-HTML regardless, so that cost is paid
whatever the installer does, and shipping the same output in the image is then
close to free. The site also supplies the one thing no local viewer could: a
physicist who has not installed anything can find the documentation at all.
Discovery outranks every convenience the viewer was going to provide, because
search inside documentation only serves readers already converted.

**The read-time design carried costs this gate could not see from here.** They
are a second executable to build, audit, sign and place on every release
checklist; a listening socket in a scientific toolchain, which is a question a
reader's IT department may ask and which works against the SmartScreen
reputation `DG-INSTALL-1-G` needs a first release to accumulate; and a Markdown
parser owned by this project, whose own phase recorded that "a renderer is a
parser, and parsers are where subtle defects live". Each was written down where
it was paid rather than here, so the gate compared a whole cost against a
distributed one.

**What survives the reversal is the rule, not the mechanism.** Rendering at
release is legitimate because the output is *derived and regenerated*, not
because HTML is acceptable after all. Three conditions carry the original
objection's whole force and are constraints on `BUCLE/HELP-1`: the HTML is
generated into `out/` and never committed; a defect in a shipped page is fixed
in the Markdown and never in the HTML; and the installed corpus and the
published site are one output of one run, because two build paths over one
source restore the drift by another route.

Rejected: **the read-time viewer**, for the three costs above. Rejected:
**Markdown read in VS Code's preview**, which serves only a reader who has VS
Code and knows where the preview is, and Markdown is not a format physicists
exchange. Rejected: **a PDF handbook**, which needs a document toolchain on the
packaging machine and paginates a guide of this length, with code blocks,
badly.

What this gate does not decide is where the renderer comes from, what the image
carries beside the HTML, or how the corpus is searched. `BUCLE/HELP-1` carries
those as DG-HELP-1-A, -D, -F, -G and -I; its -B, -C and -E are withdrawn with
the viewer. Publishing is a phase of its own, `DOCS/WEB-1`.

### DG-INSTALL-1-J - how editor support reaches the user

Resolved (2026-09-24): **package `buchar-language-bu-<version>.vsix` at release
from the same commit as `buchar.exe`, ship it in `editors/`, and have the
installer's optional component run `code --install-extension`.**
**Amended (2026-09-27): the five native adapters ship beside it**, and the
gate's title changed with them - it was never only about VS Code, it only
looked that way.

VS Code's own registry then owns the install, so update and removal behave, and
Node is needed on the packaging machine only. The uninstaller deliberately
leaves the extension in place: it is VS Code state the user may want to keep,
and removing it is one documented command.

Rejected: **copying the extension source into
`%USERPROFILE%\.vscode\extensions`**, which bypasses the registry, collides
with a marketplace copy, and leaves a folder the uninstaller must guess about.
That was already the weaker option and `MSVSC/TASKS-1` settles it: once the
package contains executable code rather than a grammar, bypassing the registry
is a step further from a mechanism the user can inspect, update or remove.
Rejected for now: **publishing to the Marketplace and Open VSX**, which would
reach users without a compiler release but needs publisher accounts and lets
extension and compiler versions drift apart - a natural later phase on top of
this one, not an alternative to it.

This gate decides only how the package reaches a user. What it *does* once it
is there - tasks, a run command, the problem matcher that puts a compiler
diagnostic on its own line - is `MSVSC/TASKS-1`'s subject and is gated there.

**The 2026-09-27 amendment, and why it is worth recording rather than just
making.** The gate rested on a supporting fact that was false when it was
written: *"the other editor packages serve grammar authors -
`editors/vscode/bucle-grammar-bg` and `editors/notepadpp` highlight
`.bg`"*. `editors/notepadpp/` holds two files and one of them is
`buchar-notepadpp-udl.xml`. `DG-EDITORS-A` had resolved on 2026-09-17 to
hand-author a native adapter per editor, and five landed between 2026-09-21
and -24 - Vim/Neovim, Emacs, KSyntaxHighlighting for Kate, KWrite and Qt
Creator, the Notepad++ UDL, and Pulsar. This gate was written on the -24 and
refined on the -25, describing a tree that had stopped existing.

That is the third time in one campaign that a packaging decision has outlived
the set it describes - after the standard library's 18 modules becoming 22,
and the example set being taken for its `.bu` files. The three together are
the argument for `DG-INSTALL-2-A` restated as evidence: the defect is not
carelessness, it is that a set and the decision about it lived in different
files with nothing forcing a reader of one to look at the other.

**What ships and what does not.** All six BUCHAR integrations ship;
`bucle-grammar-bg` and `bg-notepadpp-udl.xml` do not, because `.bg`
is a grammar author's file and this audience never opens one. That exclusion
was the original bullet's one correct half.

**The delivery mechanism necessarily differs per editor**, and that is the
substance of the amendment rather than an implementation detail. Only the VS
Code package has a registry to install into; the other five are copied into
an editor's own configuration directory. So for them there is no
`--install-extension` equivalent and a page saying where each file goes is
not documentation *about* the feature, it is the feature's only interface.
`DG-INSTALL-1-E`'s rule - a how-to nobody can read is not a route - applies
unchanged, which is why `DG-INSTALL-1-H` gained a page in the same amendment.

Rejected: **shipping the adapters without that page**, which is the form the
omission would most naturally have taken and which puts five files in the
image that a reader has no way to use. Rejected: **shipping
`docs/editors/buchar.md` as it stands**, which is the existing page and
cannot ship - it builds each integration from source and names `src/scripts/`
or `tests/` in nine invocations, all nine caught by
`check_shipped_commands.py`. It was split by audience instead, on the
precedent set for `enable_external_direct_solvers.md` in `DG-INSTALL-1-H`:
the build instructions stay in the repository, and
`docs/editors/installed_editor_support.md` is what a reader with an
installation gets. Rejected: **leaving Pulsar out** to avoid a second release
build step. Its grammar is copied in from the VS Code package by
`build_package.ps1` so the two cannot diverge, which means the repository
tree alone highlights nothing - but the build step is one command, the same
shape as the VSIX's, and the install rule names it when its output is
missing.

### DG-INSTALL-2-A - where the install image's contents are stated

Resolved (2026-09-27): **an authored inventory is canonical input and the
`install()` rules are generated from it.** `tests/packaging/install_set.py`
states every component - its members, its destination, its reason, and who
decides its membership - and CMake reads it at configure time to emit the
rules `cmake --install` and `cpack` then use.

The gate was raised because the maintainer asked for an overview of, and
control over, what the image carries, and the survey that question forced
found something worse than an inconvenience. The image's contents were stated
in **five** places - `_MG_SYSROOT_FILES` and `_BUCLE_LICENCE_FILES` in
`CMakeLists.txt`, `shipped_docs.py`, `build_vsix.ps1`, and a CMake target -
and the standard library was stated in **none**. `DG-INSTALL-1-H` recorded 18
standard-library modules; the tree holds 22, and `io/plot/canvas.bu`,
`film.bu`, `pdf.bu` and `serve.bu` had joined in between. Under the
`install(DIRECTORY languages/buchar/stdlib)` rule the obvious implementation
would have written, all four would have reached a signed release with nobody
having decided - including one that opens a loopback listener.

So the question was not presentation. It was whether adding a file to a
release is an act somebody performs or a consequence of putting a file in a
directory.

Rejected: **seven `install()` blocks in `CMakeLists.txt`**, which is S2 as it
was written and remains the smallest change. It keeps one authority and
cannot drift, and it was declined on three counts: the overview is seven
blocks inside a 2,400-line file interleaved with toolchain logic, so it cannot
be read without also reading the build; there is nowhere to record why an
entry is in the set, which is the discipline `DG-HELP-1-J` had just
established for the documentation half; and `install(DIRECTORY)` is exactly
the silent-growth mechanism the survey had just caught.

Rejected: **a declarative CMake function accumulating a generated inventory**
- `bucle_install_component(...)`, on the model of `bucle_add_runtime_fragment`.
This was the close second. It keeps CMake as the authority, so S2's sentence
would have needed no amendment, and its overview cannot disagree with the
rules because both come from one accumulation. It was declined because that
overview exists only after a configure: the maintainer's question was what
does the release contain, and the answer should be a file, readable in a
review diff, not an artefact of running the build.

Rejected: **a Python stager outside CMake**, which would give the most direct
control and contradicts `DG-INSTALL-1-D`: CPack's Inno Setup generator
consumes CMake components, so staging elsewhere forces `BUCHAR/INSTALL-3`'s
installer onto a different mechanism for no gain.

**What the resolution does not do is move every authority into the module**,
and that restraint is the gate's second half. Membership is enumerated there
only where nothing else holds it - the standard library, and nothing else.
The sysroot and the licence set keep their literal lists in `CMakeLists.txt`,
which `check_license_notices.py` already audits; the documentation and example
sets keep `shipped_docs.py`, which is `DG-INSTALL-1-H`'s executable form. A
second copy of any of them would be the precise defect `DG-HELP-1-J` exists to
remove, one directory over. What replaces a copy is a named delegation: each
component says which authority decides it, and the audit compares the staged
image to a recorded path set, so growth in a delegated component is still a
diff somebody approves.

**The baseline records paths and never hashes**, which is what makes it worth
reading. A content manifest changes whenever a page's prose does, and a file
that changes on every documentation edit is one nobody reviews; a path set
changes when the release gains or loses a file, which is the only event this
control exists to catch. The hash manifest is written per release, beside the
image, for the download page rather than for review.

**Control sits at both times.** `-DBUCHAR_INSTALL_<C>=OFF` decides what the
image contains; a CPack component decides what the user takes. The two
compose, because the installer can only offer what the image carries.
Rejected: **install-time only**, which makes every archive the full set;
rejected: **build-time only**, which would reopen `DG-INSTALL-1-J`'s decision
that the VS Code extension is an optional component.

### DG-INSTALL-3-A - where the oneMKL runtime file list lives

Resolved (2026-09-29): **one authority, two derived consumers.**
`providers/onemkl/runtime_files.py` states the measured Intel file set, the
directories it is searched in and where an installation is looked for.
`providers/onemkl/stage_pack.py` imports it, and the installer's Pascal form
is generated from it at configure time into the Inno Setup script.

`DG-INSTALL-1-E`'s 2026-09-28 amendment left this open in as many words: *"the
staging logic lives in a Python script the image does not carry, so S5
reimplements the file list in the installer - bounded work, but a second copy
of a measured list, and the two must be made to agree or the list must move
somewhere both can read."*

What decides it is not tidiness but the failure mode the list encodes. A pack
missing its baseline CPU kernel does not fail to load and does not diagnose -
it **segfaults on the first factorization**. A drifted second copy of this
list therefore fails on a reader's machine, in the middle of a solve, with
nothing naming the cause; and it drifts silently, because the two copies serve
different consumers and neither run exercises the other. That is the same
shape as `DG-INSTALL-2-A`'s standard library growing by four modules with
nobody deciding, one directory over, and it takes the same answer.

Rejected: **two copies plus a consistency check** under `tests/packaging/`.
Cheaper by one generator, and it was the close second. It was declined because
a check protects only what somebody runs, while a generated list cannot be
wrong in the first place - and because the check would have had to parse
Pascal to do it.

Rejected: **no list at all - copy the user's whole oneMKL `bin/`**. It cannot
drift, which is its whole appeal. It stages roughly a gigabyte into
`%LOCALAPPDATA%` and copies files that the pack's own `provider.json` and
notices do not describe, so it trades a maintenance problem for a provenance
one.

**What moved with the list, and what deliberately did not.** The search
layout moved, because `stage_pack.py` and the installer look in the same three
places for the same reason - the OpenMP runtime is in Intel's compiler package
rather than in MKL. The *version directory names* did not move, because they
cannot be stated at all: the installer enumerates what is under
`Intel\oneAPI\mkl` rather than naming versions, after `latest`. The
development host's is `2026.1`, and a list of version numbers in an installer
is a list that goes stale the next time Intel ships one.

### DG-INSTALL-3-B - what the S6 clean-machine gate is, on a host that cannot run it

Resolved (2026-09-29): **one body of assertions, two lanes** - a Windows
Sandbox lane and an opt-in host lane - with the Sandbox lane reporting a
visible skip where the feature is absent.

The gate was raised by a measurement rather than by a preference: Windows
Sandbox is **not installed on the development host**, `WindowsSandbox.exe` is
absent, `HypervisorPresent` is `False`, and querying the optional feature
needs an elevated session, which a test may not ask for. So S6 as specified
could be authored on this machine and not run on it, and the phase would have
closed with its own deliverable unexercised.

Rejected: **the Sandbox lane alone**, which is S6 as written and is the only
lane that answers the question S6 exists for. It stays, and it is still the
gate the campaign owes; it was declined *as the whole answer* because an
installer nobody has ever run is not a deliverable, and because the first run
of this one found four defects that no amount of reading would have - the
component default selection, Inno Setup 6.0's missing `StringSplit`, a code
file rejecting script-section comments, and `CPACK_PACKAGE_FILE_NAME`
desynchronising from `OutputBaseFilename`.

Rejected: **a `.wsb` and a driver with no checker**, launched by hand and read
by a human. It is the least machinery and it produces no verdict, so nothing
fails when the driver rots.

**The two lanes prove different things and the report says which ran.** The
host lane installs to a throwaway prefix under `local/tmp/`; it writes
`HKCU\Environment` and a Start-menu group and asserts that the uninstall
removes both, which is why it is opt-in rather than the default. It cannot
answer "no Visual C++ redistributable, no LLVM, no BUCHAR", because the host
has all three. When neither lane runs the checker prints a skip and not a
pass: *nothing failed* and *the product was tested* are different statements,
and a release must not be able to read the first as the second.

**Nothing in either lane runs `code --install-extension`.** On the host that
modifies the developer's own editor and in Sandbox there is no editor to
modify, so what the VSIX would contribute is read out of the package - `.bu`
resolving to the BUCHAR grammar, and the problem matcher registered. That is
the same statement S6 asked for without the side effect.

**Amended the same day: Windows Sandbox was enabled and the lane ran.** The
premise the gate was decided on - that the clean-machine lane could be
authored here and not exercised here - lasted hours rather than phases. It is
kept rather than rewritten, because the resolution it produced is the one that
survived: two lanes, and a report that says which ran.

The Sandbox lane's own first run is why. It returned `exit 0` fifteen seconds
after boot with an empty transcript, and that is not a pass observed - it is
the absence of an observation. `Start-Transcript` records what reaches its own
session's host, and the gate is a child process whose stdout never does, so
the evidence had been going to the sandbox console and nowhere else. Reading
the log once it was captured then failed a second way: `Tee-Object` on Windows
PowerShell 5.1 writes UTF-16LE and takes no `-Encoding`, and decoding that as
UTF-8 yields text with a NUL between every character - text that still
`splitlines()`, still compares unequal to everything, and so fails much later
as *the gate printed no verdict* while the log plainly shows one.

**So the checker now holds that an exit code is not a verdict.** `exit 0` is
believed only when the log it came with carries the `OK:` or `FAIL:` line the
gate prints on reaching its own report. This is the same principle as the skip
above, one level in: a silent no-op and a clean run are the same observation
unless something distinguishes them, and a release gate that cannot tell them
apart is worse than one that honestly declines to answer. With both repairs
the lane passes - fourteen checks on a Windows Sandbox 10.0.19041 with
networking disabled.

### DG-INSTALL-4-A - what S7 delivers before a trusted identity exists

Resolved (2026-09-30): **the publication half now, proved at development
trust.** `BUCHAR/INSTALL-4` builds the SHA-256 manifest, the winget manifest
and one release driver, `src/scripts/windows/packaging/release.py`, and proves
all three against the self-signed development identity. Swapping in a
purchased identity is `OTHER/SIGN-2`'s and changes a configured thumbprint,
not code.

The gate existed because S7's queue entry was stale in both directions.
`OTHER/SIGN-1B` had already built the signing mechanics S7 names, so what S7
had left was smaller than its entry claimed; and the one input nothing could
supply - a publicly trusted certificate - is deliberately bought only once a
beta-tested installer exists, because a certificate lives at most 460 days and
earns reputation only from downloads.

Rejected: **park S7 until the certificate exists.** Nothing is built and the
release path grows at its end, where the certificate's clock is already
running. Rejected: **the two generators without a driver.** Smaller, and it
leaves a six-step sequence with an ordering trap as a comment - which is how
the trap in DG-INSTALL-4-D shipped.

**The driver inherits DG-SIGN-1-F rather than restating it.** Publishable is
computed - signatures verified at `release`, every step passed, a clean
commit - and recorded in the release record. A winget manifest carries no
trust field, so one for an unpublishable record is written only on request and
under `winget-unpublishable/`: the directory name is the only label it can
carry.

### DG-INSTALL-4-B - how the winget manifest is made

Resolved (2026-09-30): **generated, never tracked**, as winget-pkgs' three-file
form under `out/package/winget/manifests/p/PavelMokry/Buchar/<version>/`, with
`PackageIdentifier` `PavelMokry.Buchar` (the maintainer's choice, matching
`CPACK_PACKAGE_VENDOR`), `InstallerType: inno`, `Scope: user`, and
`ProductCode` `<AppId>_is1` - the uninstall key Inno writes, which is how
winget recognises an installation it did not perform.

Every value is read from something that already states it. The installer's
hash comes from the release record, which hashed the file it had just built;
the AppId comes from `CPackConfig.cmake`. The one value nothing here can know
is the download URL, because no host exists yet (`DOCS/WEB-1`), so it is a
required argument and is checked to end in the file the record hashed.

Rejected: **a tracked template edited per release.** It is a copy of three
facts every release changes, and a stale hash is precisely what winget reports
to a user as a tampered download.

### DG-INSTALL-4-C - which tree a release is cut from

Resolved (2026-09-30): **named on the command line and recorded.**
`release.py --build stable|dev` is mandatory, like the harness's, and the
release record carries the preset, the commit, whether the worktree was
dirty, and the trust level. A Dev release is permitted and labelled.

This is the answer to the constraint `BUCHAR/INSTALL-3` left: both presets
install to one default prefix, so an image does not say which tree staged it.
Rejected: **the preset in the default prefix**,
`out/install/<preset>/<version>/`, which moves a path every checker, page and
log names to fix something a record answers. Rejected: **Stable only**, which
would decide by tooling a question - may a release come from Dev - that is the
maintainer's at release time rather than this phase's.

### DG-INSTALL-4-D - where the shipped payload is signed

Resolved (2026-09-30): **inside CPack, per generator.** A
`CPACK_PRE_BUILD_SCRIPTS` hook, `cpack_sign_payload.cmake`, calls
`sign_image.ps1` on each generator's staging directory after staging and
before compression, behind the same `BUCHAR_SIGN_THUMBPRINT` opt-in as Inno's
`SignTool`.

**The gate was raised by a defect, measured.** `OTHER/SIGN-1B` documented the
sequence `cmake --install → sign_image.ps1 → cpack` and proved it with a
signature check over the installed image. But CPack does not package that
image: it re-runs the install rules from the build tree into
`_CPack_Packages/<generator>/`, so what was signed never reached either
package. The directory ISCC compiled from held a **NotSigned** `buchar.exe`
and `libsuperlu.dll` - a signed installer over an unsigned payload, which is
`DG-SIGN-1-C`'s rejected option C2 arrived at exactly as `sign_image.ps1`'s own
header warned. The check passed because it was pointed at the file that was
signed rather than the file that shipped, so the driver now verifies the
extracted archive and ISCC's staging directory.

Rejected: **sign `bin/Release` in the build tree before `cpack`.** It works,
and it edits `out/build/`, which repository policy forbids, and leaves
publisher-signed binaries in a development tree. Rejected: **package the signed
image** through `CPACK_INSTALLED_DIRECTORIES`, which drops CPack's
per-component install - the mechanism the installer's optional components are
built on.

### DG-INSTALL-5-A - how a user finds the installed examples

Resolved (2026-10-02): **say where they are, link them, and offer them** - the
getting-started page names the default install directory and the
copy-before-running step, the Start-menu group gains *BUCHAR examples* and
*BUCHAR installation folder*, and the finish page offers to open the examples
folder. A `buchar examples <dir>` command that copies them out is scheduled as
`BUCHAR/INSTALL-6`, behind its own gate.

**The gate was raised by a hand install, not by a check.** A Windows Sandbox
install worked end to end and the examples were nowhere a user would look:
`%LOCALAPPDATA%` is hidden, the Start menu reached the documentation only, and
the getting-started page said "the `examples/` folder beside the compiler"
without saying where the compiler was. The clean-machine gate passed the whole
time, because it knows the install path and asserted that the examples
*exist*, never that they can be *found* - and it counted Start-menu links
rather than naming them, so two links passed while the one a reader needed was
missing. The gate now names each entry and the folder it opens.

Rejected: **install the examples under `Documents`**, which makes them visible
and writable at once. It breaks `DG-INSTALL-1-B`'s flat layout, and with it
every relative link from a shipped page into `examples/buchar/`, which
`DG-INSTALL-1-I` forbids a packaging step to rewrite. Rejected: **the CLI
command alone**, which is the most robust answer - it finds the examples from
the executable, so it serves the zip and a custom directory too - and the
slowest, because it changes the CLI contract; it is scheduled rather than
rejected outright, and the installer-side fix does not wait for it.

### DG-INSTALL-7-A - how the icons reach Windows

Resolved (2026-10-06, `BUCHAR/INSTALL-7`): **embed every BUCHAR icon in
`buchar.exe`, let a language state its own resources, and register the file
types for their icons only.** `buchar.exe` carries its program icon at
resource ID 1 and the `.bu`, `.buex` and `.bud` icons at 2-4; a cut CLI links
`languages/<L>/tools/<L>/<L>.rc` when its language provides one, and `bucle.exe`
takes `src/platform/windows/bucle.rc`. Setup's default-on *File types* task
writes three ProgIDs under `HKCU\Software\Classes` whose `DefaultIcon` is
`"<app>\buchar.exe",-<ID>`, with a type name and no verb.

**The gap was planned and then dropped.** `BUCLE/GRAPHICS-1` produced the icon
families and left their wiring to `BUCHAR/INSTALL-1`; no INSTALL phase picked it
up, because the installer's only icon was its own `SetupIconFile` and every
check asserted files and registry values it already wrote. `UninstallDisplayIcon`
had pointed at a `buchar.exe` with no icon in it since `BUCHAR/INSTALL-3`.

**One more resource object, not a second manifest.** The UTF-8 manifest is
shared by every CLI and the icons are not, so each program gets its own
resource object beside the shared one. That two `.rsrc` sections link into one
resource tree was measured with the presets' toolchain before anything relied
on it.

**An extension is claimed only if nobody owns it.** Inno can delete a value on
uninstall but cannot restore the one it overwrote, so the claim on `.bu`,
`.buex` or `.bud` is written only when this account has no owner for it or the
owner is already BUCHAR. The ProgIDs are BUCHAR's own and are always written.

Rejected: **install the `.ico` files** and point `DefaultIcon` at them - kept as
the fallback had the link failed, and otherwise a fourth kind of content for the
image audit to track for no gain. Rejected: **a resource-only DLL**, which is
the same as embedding with one more file to sign. Rejected: **name `buchar` in
the cut-CLI loop**, which LA1 forbids. Rejected for now: **an open verb** -
editing in VS Code depends on a `code` shim whose location varies, and running
a `.bu` on double-click executes code a user may only have meant to read.

### Signing before the identity exists - the development certificate

**Recorded 2026-09-29 by `OTHER/SIGN-1B` as an interim resolution of
`DG-SIGN-1-A`, without knowing that `OTHER/SIGN-1` had resolved that gate on
2026-09-25.** The resolution is under *A signature identifies the publisher*
below, and it is the only one. The two agree in effect: `SIGN-1` deferred the
purchase until an installer worth signing exists, and `SIGN-1B` used the
interval to build and prove the mechanical half against a certificate this
repository issues itself. What follows is the rationale for that interval.

G3 (the mechanical half) was the only stage ever blocked on an identity rather
than on calendar time, so it was built first, and the purchase follows it.

**Why it is worth doing in this order.** Everything G3 builds - the signing
step, Inno's `SignTool` directive, the signed uninstaller, the verification
gate and its negative controls - is identical whichever certificate it
eventually uses. Building it now means the weeks of identity validation are
spent in parallel with work rather than in front of it, and the purchased
certificate arrives into a pipeline that has already been proved. The
alternative was an unsigned release path that nobody exercises until the most
expensive part of the phase has already been paid for.

**What it explicitly does not buy, and the risk that carries.** No SmartScreen
reputation and no third-party trust: reputation attaches to a *trusted*
identity, and a self-signed one is not one. It is also not merely neutral -
**a signature whose chain does not validate can produce a stronger warning
than no signature at all**, because unsigned reads as "unknown publisher"
while a broken chain reads as a failure. So a development-signed artefact is
strictly worse to publish than an unsigned one, which is what `DG-SIGN-1-F`
below exists to make impossible rather than merely inadvisable. The
development certificate's own subject says
`not for distribution` for the same reason.

### DG-SIGN-1-F - how the check tells a development signature from a release one

**Resolved (2026-09-29): two declared trust levels, `release` by default.**
`tests/packaging/check_signatures.py` takes `--trust release|development`.
Both levels require a signature over unmodified contents, an RFC 3161
countersignature, the pinned certificate thumbprint and the expected subject;
only `release` additionally requires the chain to terminate in a publicly
trusted root. The level is recorded in the manifest the check writes, so
publication can refuse a development build rather than re-derive whether it
should. The integrity and thumbprint assertions came from `OTHER/SIGN-1`'s own
checker when `DOCS/SIGN-2` merged the two into this one.

The gate exists because signing with a development identity creates a state the
original specification had no word for: correctly signed, deliberately
untrusted. `signtool verify` cannot describe it - a self-signed certificate
fails with `0x800B0109` before it reports anything else, so every other
property would be unreachable behind one failure.

Rejected: **install the development certificate in the machine's trusted root
store**, so that one check with no modes can demand a valid chain throughout.
It was declined because it makes the gate green about a property that holds on
exactly one machine: the same file fails everywhere else, and nothing in the
check can tell the two situations apart. A gate that cannot distinguish "this
is trustworthy" from "this machine was told to trust it" is the shape of
defect this campaign has now refused three times.

Rejected: **assert signature and timestamp only, and add chain trust when the
purchased certificate arrives.** Cheapest, and it leaves the tightening as a
task nobody holds - the gate would be permanently weaker and nothing would
fail if it stayed that way.

**The default is `release`, which is the half that makes it work.** A forgotten
flag fails rather than passes, so a development build cannot become a release
one by omission - only by someone writing `--trust development` and it being
recorded in the manifest.

**Reading the PE rather than asking Windows is a consequence, and it turned out
to be an improvement.** Neither `signtool verify` nor
`Get-AuthenticodeSignature` reliably distinguishes an RFC 3161 countersignature
from the legacy PKCS#9 one, and that distinction is the whole of what
`DG-INSTALL-1-G` asked for - a legacy countersignature stops validating when
the signing certificate expires. The two are different ASN.1 attributes, so
the check finds the OID in the PKCS#7 blob directly and reports which form it
found. `signtool` is used for the trusted-chain question alone, and when it is
absent that one check is a visible skip.

**A measured correction, recorded because it was nearly shipped.** The first
implementation looked for PKCS#9 `id-aa-timeStampToken`
(`1.2.840.113549.1.9.16.2.14`) and reported Inno Setup's own correctly
timestamped `ISCC.exe` as carrying no timestamp at all. Authenticode's RFC
3161 countersignature is Microsoft's `szOID_RFC3161_counterSign`,
`1.3.6.1.4.1.311.3.3.1`, and that is what `signtool /tr` writes. Both forms are
now accepted, the OIDs are derived from their dotted notation rather than
hand-encoded, and the positive control that caught it - a known-good signed
binary - is the reason the check is trusted at all.

### DG-HELP-1-F - what a broken documentation link does

Resolved (2026-09-25): **the render fails, naming the page and the missing
target**, and the same check runs over the staged image in
`BUCHAR/INSTALL-2` S3.

This is resolved by consequence rather than by preference, and it is recorded
because the consequence is easy to miss. The gate was written for a viewer that
served pages on demand, where the choice was what a *reader* sees when a link
does not resolve - a diagnostic page naming the target, or a plain 404.
DG-INSTALL-1-I's reversal removed the reader-facing moment entirely: nothing
resolves a link at read time any more, because the links were resolved once, at
release, by the renderer. Before publication is therefore not the best place to
catch a dangling link, it is the only place.

Rejected: **rewriting a dangling link to plain text with a warning**, the one
alternative that survives the reversal. It ships the defect with a cosmetic
repair and publishes it to the site as well, and a warning in a release log is
a warning nobody reads twice.

The check is owed to the install campaign independently - `BUCHAR/INSTALL-2` S3
has always carried a documentation link-closure obligation - so this resolution
costs nothing that was not already promised. It is implemented once, in
`BUCLE/HELP-1` H1b, and S3 runs it against the staged image rather than writing
a second one.

### DG-HELP-1-A, -D, -G, -I, -J, -K - the documentation renderer

Resolved (2026-09-25), all six on the maintainer's selection of the
recommended option. They are recorded together because one fact decides four of
them: **nothing this phase produces is shipped.** The renderer runs once, on
the packaging machine, and the image receives its output. So the costs that
normally decide a vendoring question - a `NOTICE` entry, a licence-group
membership, a header classification, a signed artefact, a size budget - are not
on either side of any of these scales.

**-A: one pinned CommonMark package on the packaging machine.** Correct
CommonMark from the first day, including the constructs nobody anticipated -
and H1c then demonstrated that the anticipation problem was real, not
hypothetical. Rejected: **a stdlib-only renderer for the enumerated subset**,
which is several hundred lines of parser written to avoid a dependency that
reaches no user, and which carries the defect class the phase's own risk
section names. Rejected: **an unshipped C++ renderer**, which adds no
packaging-machine dependency but inverts the documentation workflow -
`render_snippet_docs.py` runs standalone today, and a C++ tool would make
generating a page require building the compiler tree first.

The cost is stated where it is paid: `tests/docs/` was stdlib-only across every
import before this, so the release recipe now has a prerequisite it did not
have, and it must pin rather than float.

**-D: one all-in-one page, so the browser's own find searches the corpus.**
Free from a pass that already holds every page in memory, offline, no index to
keep current, no script. Rejected: **a generated index with client-side
search**, which is what a site reader expects but puts JavaScript in the image;
it costs less on the site than in the image, so `DOCS/WEB-1` DG-WEB-1-E may
still take it for the site alone. Rejected: **none**, against a guide of 3,746
lines.

**-G: amended (2026-09-25) to G3 - the image carries HTML, the canonical
Markdown, and a generated single-file bundle for an AI agent.** G1, HTML only,
was resolved earlier the same day and was wrong, for a reason the gate did not
have in front of it.

**The audience for the Markdown is not a human reader.** BUCHAR resembles
Python deliberately, and the value of that resemblance is that a coding agent
already holds an enormous corpus of working Python: the delta between the two
languages is small enough that the knowledge transfers. Realising it needs the
documentation in the form an agent reads best, placed where the agent looks -
copied into the user's own project and referenced from their `AGENTS.md`. HTML
in an installation directory cannot do that job at all.

**G1's reasoning survives the amendment, because what ships is the source.**
The objection to two copies was always about a *derived* copy competing with
canonical, where the reader sees the derived one. The Markdown in the image is
the canonical text, copied verbatim; the HTML and the bundle are derived from
it in the same run. There is one authority and two products of it, which is the
arrangement DG-INSTALL-1-I chose rather than a retreat from it - and
`check_rendered_image.py` asserts byte-identity with the repository source, so
the property is proven rather than promised.

**The bundle is a single file because the use is a drop-in**, not a reading
tree: one file copied into a project, referenced once. It leads with the
Python comparison, because that is what carries an agent's existing knowledge
across, and puts `current_limits.md` immediately after the guide, because a
model fluent in Python will otherwise invent constructs confidently and that
page is the list of what does not exist. `AGENTS.md` ships as the canonical
drop-in with `CLAUDE.md` as its mirror - the pattern this repository already
uses for its own policy, and the one that does not hand a user of another
agent a Claude-specific filename.

Rejected: **an AI-curated Markdown subset**, which reopens the which-pages
argument at every addition and leaves an agent asked about sparse solvers with
nothing to read. Rejected: **Markdown with no bundle**, which leaves the user
to assemble the drop-in themselves, and most will not. The whole corpus is
331 KB against 2.1 MB of HTML, so the cost of shipping all of it is 16%.

**-I: a BUCHAR lexer for the highlighter that accompanies -A's package.**
Plain styled HTML with no script in the image, and the keyword set has a
canonical home in the grammar to be derived from rather than a list maintained
by hand. Rejected: **no highlighting**, which costs nothing and reads
noticeably flatter on a corpus where 367 of 404 fenced blocks are BUCHAR.
Rejected: **a client-side highlighter**, which puts a script in the image and
guesses at a language it has no grammar for.

**-J: the shipped set becomes a Python module.** `tests/docs/shipped_docs.py`
holds DG-INSTALL-1-H's decision as data with the reason each entry is in it.
The three Python consumers import it directly, as `sync_log_metadata.py`
already imports from `generate_phase_index.py`; `BUCHAR/INSTALL-2` S2 invokes
it rather than keeping a fifth copy. Rejected: **a tracked JSON file**, which
CMake could also parse - genuinely one copy rather than nearly one - but gives
the reason an entry exists nowhere natural to live. Rejected: **leaving it
prose**, which is four hand-maintained copies whose disagreement is silent.

**-K: complete standalone documents, plus a documented injection point.** One
renderer and one output; the installed corpus is directly usable, and
`DOCS/WEB-1` applies the site's shell at publish rather than at render, so *one
generator, two destinations* holds without either destination being
second-class. Rejected: **content fragments plus a template assembled per
destination**, which is the cleanest separation and gives the two destinations
two assembly steps - the drift the reversal removed, one level further in.
Rejected: **standalone documents only**, which gives up the shell, navigation
and identity that are three of `DOCS/WEB-1`'s five jobs.

**What H1c then established, and why it matters to -A.** The construct
inventory found the shipped set using two constructs the phase specification's
own list did not mention: fifteen four-space indented code blocks, used for
displayed formulae, and nine thematic breaks. Neither is exotic and a
CommonMark parser handles both without configuration - which is the point. The
specification's list was written by reading the corpus attentively, and it was
still incomplete. That is the argument for -A stated as a measurement rather
than as a prediction, and it is why the inventory was made a prerequisite of
the gate rather than a consequence of it.

### DG-TASKS-1-A through DG-TASKS-1-D - editor task scope and implementation

Resolved (2026-09-24): **a small dependency-free VS Code extension calls the
existing CLI; one tested prose-diagnostic matcher serves VS Code, Vim and
Emacs; and the other editor adapters remain highlighting-only.** Concretely,
this selects A2, B1, C1 and D1.

The VS Code package therefore provides compile, executable-build and run tasks,
a run command, compiler discovery and a document formatter. Its one authored
`extension.js` invokes `buchar.exe`; it contains no BUCHAR grammar or semantic
rule and needs neither a dependency tree nor a bundler. The executable is
resolved from `buchar.path`, then `PATH`, then the per-user installation at
`%LOCALAPPDATA%\Programs\Buchar\buchar.exe`, and a failed search reports those
locations.

The diagnostic stays in the compiler's existing GCC-shaped prose form. A
fixture with a long message containing both a colon and numbers is compiled by
the editor conformance check, which applies the matcher declared in the VS Code
manifest and verifies its file, line, column, severity and message captures.
Vim and Emacs restate that same contract in their native error formats. This is
deliberate checked duplication until a separately designed structured
diagnostic interface can replace it.

Rejected for this phase: **declarative support alone**, because it still asks a
new user to discover and author `tasks.json`; **a language server**, because
live diagnostics depend on the unresolved meaning of syntax checking;
**structured diagnostic output**, because that is a cross-language CLI schema
and belongs to a BUCLE phase; **all-editor execution support**, because Pulsar
would need a second executable extension while Notepad++ and
KSyntaxHighlighting provide no comparable native hook; and **TypeScript with a
bundler**, because this thin process adapter gains no proportionate benefit
from generated code and a dependency supply chain.

## The website publishes what the compiler produces and owns only its own words

`DOCS/WEB-1` was raised as one phase for the whole public site. The gates below,
resolved with the maintainer on 2026-10-01, split it along a line the tree
already draws: everything a site would show *about the compiler* is already a
derived, checked artefact of this repository, and everything else is editorial
writing this repository has no source for. Measured before deciding:

- The rendered corpus is self-contained static HTML - `out/docs/html/`, 2.4 MB,
  no `<script>` in any page - and carries the `bucle:shell-*` injection points
  `DG-HELP-1-K` provided for exactly this.
- `release.py` writes `<name>-release.json`, `<name>-SHA256SUMS.txt` and the
  winget manifest, which are the download page's data.
- The examples carry their own results, 444 tracked files under CC-BY-4.0
  (`DG-LICENCE-I`), and every one of the 45 `main.bu` files opens with a
  `# Demonstrates:` header.
- No text in `docs/` or `README.md` addresses students, teachers, engineers or
  industry. The purpose and audience pages are new writing, not a rendering.
- Free GitHub Pages serves only public repositories, and `origin` is private
  until `OTHER/IP-1`.

### DG-WEB-1-I - where the site is developed

Resolved: **(C) a split.** This repository produces everything that states a
fact about the compiler or changes with a release; a separate site repository
holds the authored pages, the site shell, news and deployment.

The deciding requirement is the maintainer's: the compiler's development record
- `docs/todo.md`, the phase logs, the phase index - must not carry the site's
development. The evidence then removed the case for the alternative rather than
weighing against it: the built site has to leave this repository anyway, because
the HTML is never committed here, and free hosting needs a public repository
this one will not be before `OTHER/IP-1`.

Rejected: **(A) everything in this repository**, which puts templates, landing
drafts, news and deployment phases into the compiler's record and rules out free
hosting before publication. Rejected: **(B) a separate project consuming raw
inputs**, which copies the marks, the licence texts and the example results into
a second tree where they drift, and invites a second renderer. Rejected: **(D) a
submodule or subtree**, whose pin moves are ref-writing operations no agent may
perform, and which every worktree would have to initialise separately.

What the split does not change: the landing page's claims are checked against
`docs/languages/buchar/user/current_limits.md` by reading, under any of the four.
No tool performs that check, and the export carries the page's Markdown so the
site repository can read it.

### DG-WEB-1-J - how the site receives the compiler's artefacts

Resolved: **an export folder**, `out/web-export/<version>/`, written per release
and never committed, with a manifest naming the version, the commit and the hash
of every file it holds.

Rejected: **the site build reading a tagged checkout of this repository**. It
needs no new script here, but the site's build then has to know this
repository's layout and breaks without warning when that changes; the export is
the one place the layout is stated. Chosen on complexity as well: the export
copies files that already exist.

### DG-WEB-BUCHAR-LEXER-A - the export carries the BUCHAR lexer

Resolved (2026-10-25), with the maintainer, at `buchar-lang`'s request: the
site highlights BUCHAR it publishes itself, the study page of
`DG-AIEVAL-TRANSFER-A` first, and `DG-HELP-1-I`'s lexer stays here, the site
holding no copy. **The export writes `tools/buchar_lexer.py`, a standalone form
of the renderer's lexer**: the derived keyword sets frozen into it as literals,
the class taken from the live `BucharLexer` with `inspect.getsource`, and the
file refused unless, loaded by path in an isolated interpreter with only
Pygments, it lexes every shipped `buchar` fence and example source exactly as
the renderer does. The path, the class `BucharLexer` and the alias `buchar` are
export contract, stated in `web_export.py` and named by the site's build; a
rename is a change in both repositories. The manifest stays format 1: the file
is hashed like every other, and nothing describes it there.

Amended (2026-10-25, `DOCS/WEB-BUCHAR-LEXER-FIX`): **the file is loaded without
writing anything.** The check's importlib loader cached bytecode beside it, so
the export hashed an interpreter-specific `tools/__pycache__/*.pyc`, and a site
loading it the same way would have written one into its verified import. The
file's docstring now gives `compile` and `exec` into a fresh module as the way
to load it, the check runs that recipe verbatim, and the export is refused if
loading leaves anything beside the file.

The renderer's own file cannot be exported as it is: it reads
`buchar_lexspec.cpp` from this tree on import and exits without it. Not taken:
**the keyword set kept in the tree**, refreshed by a command and checked by a
gate, so the file could be copied byte for byte - it reverses `DG-HELP-1-I`'s *nothing
to remember*; **the renderer loading the generated file**, which makes the
documentation render produce an importable artefact; **`docs/assets/`**, which
publishes the file as a download and puts it in the installer's render too.

### DG-WEB-1-A - hosting and domain

Resolved at the level of the class: **a free static host behind a project
domain** - `A2`, widened from "a forge's static pages" to include a static host
that is not a forge. The host itself and the domain name stay open and belong to
the site repository; the domain keeps its registration lead time.

Every artefact is static, so nothing needs a server. GitHub Pages allows a 1 GB
site with a soft 100 GB monthly transfer; Cloudflare Pages allows 20,000 files
and 25 MiB per file on its free plan; one version of the site is about 13 MB.
**The installer does not go on the site**: `buchar.exe` alone is 92,985,064
bytes, over the 25 MiB per-file limit, and where a release is downloaded from is
`DG-SIGN-1-D`'s channel, not this gate's.

Rejected: **(A1) a host's default domain**, an address that cannot survive
moving hosts. Rejected: **(A3) a server of the maintainer's own**, including a
home computer - infrastructure to run, and a download page that is down
whenever the machine is. Rejected: **a paid shared host with a database CMS**,
which keeps editorial content in a database outside Git, brings plugins to
patch, and ships analytics defaults that must be audited against the phase's
no-tracking constraint. A Git-backed browser editor over the site repository
remains available if editing in a browser comes to matter.

### DG-WEB-1-K, -L, -M, -N - example pages

Resolved: every published example gets a page generated from an authoring
master, the way `buchar_ai_guide.md` is generated - what the example is for,
what it demonstrates, its highlighted source, its console output, and selected
figures with captions. A brief paper per example.

**-K: extend `render_snippet_docs.py` with an example source kind**, rather than
writing a second renderer: one master format and one staleness gate, already
wired into `validate_agent_docs.py`. The cost is stated where it is paid. The
renderer accepts only active harness cases under `tests/`, and the examples are
deliberately not cases - `DG-EX-C` gives them no goldens, and
`check_examples.py` asserts only that each compiles and exits zero. The tool
therefore gains a second validation contract beside its first, and must keep
the two apart: an example snippet is never evidence of a compiler outcome.
Rejected: **a sibling renderer**, two master formats and two staleness gates.

**-L: masters in the documentation tree**, as
`docs/languages/buchar/authoring/examples/<bundle>/<nn>_master.md` generating
`docs/languages/buchar/examples/<bundle>/<nn>.md`, mirroring the AI guide. The
renderer's master discovery is non-recursive today and has to widen. Rejected:
**masters beside each example**, because `install_set.py` installs example
directories whole, so the master would ship.

**-M: the pages ship in the installer as well as on the site.** They join the
shipped set - `DG-INSTALL-1-H` amended first, then `shipped_docs.py` - so
`BUCLE/HELP-1` renders them for both destinations and the Markdown copy reaches
an agent working in a user's own project. A page joins once it exists:
`shipped_docs.py` refuses a member absent from the tree.

**-N: one example per bundle first**, six pages, proving the format before the
remaining 39 are written. The six are the ones that prove the most of it: each
has several runs and several figures, and one has films - `basic/03_machin_pi`,
`physics/04_projectile`, `math/01_newton_raphson`, `symbolic/01_differentiate`,
`data/05_plot_a_solution`, `pde/05_fdm_parabolic_evolution`. Rejected: **the
first example of each bundle**, which reads as a progression but includes
`basic/01_hello`, one console line and no figure, so it proves nothing.

**-K's form: the header binds the example.** A master's `snippet-doc` header
names one example folder, and `example-source`, `example-console` and
`example-figure` take paths relative to it - so the renderer refuses any file
outside that example, and one master describes one example by construction.
Rejected: **extending the `snippet` directive** with an `example` outcome and
repository-relative paths on every line, which mixes the two validation
contracts in one directive and ties a page to no example in particular.

**-J's command: `src/scripts/windows/packaging/web_export.py`, beside
`release.py`.** A standalone command run after a release, writing the manifest
`buchar-lang`'s importer asks for. Before any release it still exports - the
documentation, the examples and the identity - with no `release/` and
`publishable: false`, so the site has a real export to build against. Rejected:
**a step inside `release.py`**, which cannot be forgotten but leaves no export
until a release is cut. Rejected: **beside the renderer in `tests/docs/`**,
which keeps documentation tooling together but puts release data in a
documentation tool.

### DG-WEB-3-A, -B, -C, -D - benchmark pages

Resolved (2026-10-12), with the maintainer, before `DOCS/WEB-3` was built.

**-A: (A1) pages in the shipped corpus.** Each recorded cross-language
benchmark has a page generated from a master, beside one method page per set,
and they join `shipped_docs.py`, so the installer and the site carry them alike
(`DG-WEB-1-B`, B1) and the site's build needs no new section. The figures are
the one part with no shipped home: an example page's figures resolve because
`examples/buchar/` ships beside `docs/`, and `benchmarks/` does not ship. The
renderer therefore copies each figure a page shows from the benchmark's
`content/` into the rendered tree beside the page, by one rule in
`shipped_docs.benchmark_figure_destination`, which `check_release_current.py`
reads too. Nothing new enters the install set or the export, so this is not
class Q. Rejected: **shipping `content/` as an image component beside `docs/`**,
the examples' own shape, which changes `install_set.py` and adds an export
section for files the docs component can carry. Rejected: **(A2) a web-only
export section**, which breaks B1. Rejected: **(A3) records and figures only,
pages written by the site**, which has the site state facts about the compiler
that `DG-WEB-1-I` gives to this repository.

**-B: (F1) a standard-library SVG writer** in `benchmarks/generate_content.py`.
It draws only the three kinds of figure the pages need - time relative to C++
with the reference row drawn apart, seconds against size on log-log axes, and a
paired comparison - is byte-deterministic by construction, and needs nothing
installed. Its lane colours were checked for colour-vision separation against
`docs.css`'s light and dark grounds, and an SVG carries its own
`prefers-color-scheme` block, which is the only theme rule `docs.css` has, so an
`<img>` follows its page. Rejected: **(F2) matplotlib**, a heavy dependency
styled apart from `docs.css` whose SVG must be made deterministic by hand.
**(F3) BUCHAR's `io.plot`** is reconsidered when it gains bar charts; until
then, a figure about the compiler would also be drawn by the compiler under
test.

**-C: (R1) one reference machine, re-recorded for each release.** A record is
the reproducible artefact, not the run: timings are never reproduced byte for
byte, so `--record <machine>` keeps the results with the commit, the dirty
state, the compilers, their versions and flags, Python and NumPy, the CPU, the
OS, the date, the trials and the sizes, and every page shows it. The release
routine records every benchmark on the reference machine from a clean tree
before the release commit is chosen, and `check_release_current.py` refuses a
record made from a dirty tree, older than a change to its benchmark's sources
or the set's driver, or not what its content was drawn from.
`generate_content.py` refuses a benchmark holding two records rather than
choosing between them. Rejected: **(R2) several machines side by side**, which
shows spread but doubles what must be recorded and explained. Rejected: **(R3)
a recording for every benchmark change**, always current, but a slow
recording per change.

**-D: one generated method page per set.** The rules every benchmark keeps -
one program per lane, a reference row never ranked or a C++ oracle, the
smallest of `--trials`, one LLVM with `-ffp-contract=off` for C++, every answer
checked, one machine per release - are stated once, for a reader outside the
repository, on the method page, and a benchmark's own master states only what
is particular to it. `benchmarks/cross_language/README.md` links to that page
for the rules and keeps the driver and authoring material a contributor needs.
Rejected: **the method repeated on every page**, which drifts. Rejected: **the
page pulling its rules from the README**, which keeps the README the authority
but publishes text written for a repository reader.

### DG-WEB-4-A - the oneMKL lane, and the `buchar` set's pages

Resolved (2026-10-12), with the maintainer, before `DOCS/WEB-4` was built.

**(K2) published, marked optional.** The linear-solve page shows the in-tree
solvers, the SuperLU pack every installation ships, and the oneMKL lane. That
lane is labelled *optional* in every legend and on every page that names it,
and the record carries its provider's name and version, read from the table of
the library the run loaded, and its licence, the Intel Simplified Software
License. The page links `howto/enable_external_direct_solvers.md` for how to
enable it. It is what the provider ABI is for, and showing it is the point;
the cost is a lane a reader reproduces only with Intel's library. Rejected:
**(K1) in-tree and SuperLU only**, every figure reproducible from an install,
but silent on what an external provider buys. Rejected: **(K3) everything
unmarked**, which reads as though oneMKL ships, and it does not.

**The set's pages: a method page and one page per benchmark.** `DG-WEB-3-D`'s
method page per set holds the rules - one program and several implementations,
the in-process clock, every answer's status and residual checked, one thread,
optional backends marked, one machine. `linear_solve.md` carries the speed,
accuracy and quality modes as sections of one page, because accuracy is read
against speed: a method cheaper per iteration can still be slower to an
answer. Rejected: **a page per mode**, which splits that comparison across
pages. Rejected: **one page without a method page**, which departs from
`DG-WEB-3-D` for a set of one.

### DG-WEB-5-A - the offline header is the slot the site fills

Resolved: **(W3) a slot with fallback content.** `bucle:shell-header`, a single
marker the site inserted its header at, became the pair
`bucle:shell-header-begin` ... `bucle:shell-header-end`. Between them is the
offline header - a top bar carrying the brand, moved out of the sidebar - and a
site that wraps the page replaces everything in the slot with its own header.
Offline the bar is the corpus's only identity; on the site it is gone, so a
documentation page shows the mark once.

The measured problem: the brand was the first child of `nav.sidebar` on every
page, so on the site it sat directly under the site header's own mark. The site
may only insert at the markers, so the fix had to be the renderer's. The rule
the pair states is general - whatever only the offline copy shows goes inside
the slot - and `render_html_docs.py --self-test` refuses a page with no slot,
two slots, the old single marker, or a brand outside the slot.

Rejected: **(W1) a web variant of every page**, a `--target web` render without
the brand. It gives up DG-HELP-1-K's *one generator, two destinations, same
bytes*, and `check_release_current.py`, which sees rendered docs only through
commit and dirty state, could not notice the two variants drifting. Rejected:
**(W2) a marked offline-only region** the site drops: the same bytes too, but a
rule for one element rather than for the relationship, which is that the site's
header replaces the offline one. The cost W3 pays is a changed offline layout,
and a site wrapper that must replace the slot rather than insert at a marker -
one still searching for the old marker by substring finds the begin marker and
keeps the offline header beside its own.

### DG-WEB-6-A - the technology pages ship

Resolved (2026-10-12): **(T1) a section of the shipped corpus.** The four pages
describing how the compiler is built - the front end, the semantic layer and
BIR, the LLVM back end, and the JIT - live in `docs/technology/`, are named in
`shipped_docs.py`, and form the sidebar group *How BUCHAR is built*.
`DG-INSTALL-1-H` was amended to admit them. The site carries the installer's
set (`DG-WEB-1-B`, B1), so shipping them is also how the site gets them, and
the renderer, the closure checks and the export needed no new kind of page.

Rejected: **(T2) pages in the web export only.** It leaves the installer as it
was, but breaks B1 - the site would carry pages the installed corpus does not -
and needs a second page set in the export and on the site. A reader of the
installed documentation is as entitled to them as a visitor.

### DG-WEB-6-B - architecture only, until the source is published

Resolved (2026-10-12): **(P1) architecture only.** The technology pages
describe mechanisms - the grammar language, the AST machine, BIR, the tiers of
lowering, the runtime model, the JIT - and carry no source excerpt and no
repository path, so nothing in them depends on what `OTHER/IP-1`'s `DG-IP-B`
withholds. They are revisited when `OTHER/IP-1` lands.

Rejected: **(P2) architecture with source excerpts and paths.** It is more
convincing to a technical reader, and it publishes parts of a tree whose
publication has not been decided.

Amended (2026-10-14, `DOCS/UPDATE-34`, at the maintainer's request): **the
reader is someone who installs BUCHAR, not someone who reads BUCLE.** Excluding
source and paths was not enough: the pages explained mechanisms in the
spelling of languages that reader cannot see - grammar markers, the AST
machine's registers, the list of semantic passes. Every term on the pages is
now either something a BUCHAR user can see or type, a public LLVM concept, or
explained in plain words where it first appears, and a mechanism is named by
what it does, never by its spelling in a BUCLE description language. For the
same reason the pages describe the compiler and not the language, so
`buchar-for-ai.md` leaves them out: an agent writing BUCHAR gains nothing from
them, and their vocabulary is not BUCHAR's.

### DG-WEB-7-A - editor downloads sit with the release record

Resolved (2026-10-12): **(E1) with the release record, and no marketplace
yet.** A release carries one download per editor adapter - the `.vsix` as it
is, and a zip each for Vim, Emacs, KSyntaxHighlighting, Notepad++ and Pulsar,
holding an installation-shaped `editors/`, its `LICENSE` and an install note -
under `editors/` beside its record. The record's artefacts and its
`SHA256SUMS.txt` list them, and the web export carries them under
`release/editors/`, the one place the site may take download data from.

`release.py` makes them, not `web_export.py`: the record and its checksums are
written once, and the export must carry that record byte for byte, so a
download added at export time could not be listed by the record that vouches
for it. They are made from the staged image's `editors/`, which is what the
installer ships, so a download says nothing the installer does not - Emacs
therefore ships as source, not as `build_package.ps1`'s `.elc`, which is tied
to the Emacs that compiled it. Two inputs are release-step products nothing
rebuilds on its own, the `.vsix` and the Pulsar package, so each download is
compared with `editors/` when the release is cut and again by
`check_release_current.py`.

Rejected: **(E2) a new export section in every export.** It is present before
a release, but the site may not publish download data from an export that is
not publishable, so it gains nothing. Deferred: **(E3) also publish the `.vsix`
to Open VSX and the VS Code Marketplace.** It makes the package installable
from inside the editor, at the cost of a publisher account each and an
outward-facing act that is the maintainer's; it is reconsidered after
`OTHER/IP-1`.

### DG-WEB-15-A, -B - the remaining error pages

Resolved (2026-10-16), each as the specification recommended:

- **(A1) Each page draws on a pair written for it**,
  `tests/buchar/cases/compile/err_<code>_bad` and `err_<code>_good`, short
  programs written to be read, as the `guide_diag_*` pairs were. A regression
  case is shaped by the defect it pins rather than by a reader, and nine codes
  had no case that reported them first. The names carry the code, so they need
  no numbers from the maintainer's block. Not taken: (A2) the existing coded
  cases, each with a new repair beside it.
- **(B1) The error pages follow the examples and benchmarks in
  `buchar-examples-for-ai.md`.** The language file keeps the index, whose
  table names every page and whose text names `buchar explain`: an agent that
  hits a code has the compiler, and the command prints the page. The language
  file stays one an agent can read, inside the 500 KB of `DG-WEB-9-B` as
  amended, and the placement `DOCS/WEB-13` gave the first seven pages - after
  their index in the language file - moves with them. Not taken: (B2) the
  budget raised to about 600 KB, and (B3) a third file of error pages.

Decided with them: **a page may show a module of its case.** Three rules are
about modules - a private name used outside its module, a module whose
declared name does not match its import path, two modules sharing a file
name - and the second is reported in the module, not in the program. A
`snippet` on an error page may name another source of its case by its path
inside the case, `"file"`; with a `code` it is held to the coded rule against
the diagnostics located in that file, and a `case-diagnostic` naming the same
file quotes one, located by that path. Not taken: the module described in
prose only, which leaves the second rule without a page.

Decided with them, too: **B0030's message is made ASCII in this phase.** It
printed `'SI' → 'CGS'`, which the console delivered to its golden as
mojibake, and a page may not quote a mangled message - the renderer now
refuses a non-ASCII diagnostic. The arrow became `->` at its two sites, so
every code has a page. The other non-ASCII messages, the dashes of the view,
`dynarray` and string-slice refusals among them, are left as they are: no
page quotes one. Not taken: the page deferred to a phase that makes every
diagnostic ASCII.

### DG-WEB-14-A - an Activity is proven, not shown

Resolved (2026-10-16): **each Activity of BUCHAR by Example is solved by a
case the harness runs, and the page does not show the solution.** A solution
is the page's program with exactly the change the Activity asks for, in a case
named for the page's own: `<case>_activity`, and `<case>_activity_<step>` for
each further state an Activity asks the reader to reach - the compiler's
refusal before a repair, a second solver, a run without arguments. A compile
error and a runtime error are outcomes as much as printed output, so a case may
be any of the three, and a compile-pass one must have a run golden. An
`activity` directive under the page's *Activity* binds each case and renders
nothing: the renderer refuses an Activity bound to no case, a case named for no
program the page shows, `case-source` on a solution, and a solution no page
binds. The page keeps the exercise, and the harness keeps the answer under
parity, so an Activity can no longer go stale unseen.

Not taken: **the solutions rendered after each task**, which proves the same
and spoils the exercise; nor **Activities left as prose**, compiled once by
their author and by nothing after.

### DG-WEB-13-A - an error page is one command away

Resolved (2026-10-16): **(A1) the index pages, and `buchar explain <code>`.**
Each documented diagnostic code has a page - the refused program, the message
quoted from its case's golden, why, and the repair - and the diagnostics page
is their index, rendered from the language's registry so it lists exactly the
codes marked documented. `buchar explain B0023` prints the page from the
canonical Markdown the installation already carries under `docs/markdown/`, so
a message's code reaches its explanation offline, as `rustc --explain` does,
and nothing is embedded in the binary a second time. The command is core and
knows no code or language: the cut CLI passes its language key, and a
manifest's `tools.explain` registers it, so PASCALLI and BUBAS, which have no
pages, do not offer it. `check_install_image.py` runs it against every page
the image carries.

Decided with it: **the seven pitfall pairs became the first seven pages**, and
`diagnostics_and_pitfalls.md` became the index rather than a second copy of
them; the other codes stay `documented: false` until a page is written.
`check_diagnostic_codes.py` holds `documented` equal to the set of page masters.

Not taken: **(A2) the index pages alone**, which leave a message naming a
code with no offline way to its page. Nor **the pages embedded in the
binary**, which would let `explain` answer from a build tree, at the cost of
rebuilding the compiler for a documentation edit and carrying each page twice
in the image.

### DG-WEB-11-A..D - BUCHAR by Example

Resolved (2026-10-15), each as the specification recommended:

- **(A1) A page is a whole program.** It shows one compile-pass program
  entire, minus the repository banner, and the output the harness compares
  it with. A reader or an agent can copy it and it runs, which a region of a
  larger case cannot promise. Not taken: (A2) a region of a case, as the guide
  does.
- **(B1) Its cases are named for the book**,
  `tests/buchar/cases/compile/rbe_<nn>_<topic>/`, as the `guide_*` cases are,
  so they need no numbers from the maintainer's block and say what they
  teach. `case-source` refuses any other case. Not taken: (B2) numbered cases.
- **(C1) The book joins `buchar-for-ai.md` after the guide.** Whole programs
  are what an agent copies. Not taken: (C2) the book replacing the guide, and
  (C3) the book left out.
- **(D) The chapter list is the proposed twenty**: hello world and formatted
  output; primitives; bindings; custom types; conversions; flow of control;
  functions; strings; collections; vectors and matrices; units and
  dimensions; symbolic computation at compile time; linear systems and sparse
  matrices; finite differences; modules and the standard library; status
  values instead of exceptions; files and data; plotting; the command line
  and the outside world; using the `buchar` tool. The pilot is chapters 1, 11
  and 12.

### DG-WEB-10-A - the documentation takes the Learn shape

Resolved (2026-10-14): **(A1) five groups - Get started, Learn, Use, Go
deeper, For AI.** The sidebar and the index of the shipped documentation are
grouped as `rust-lang.org/learn` groups its material, plus BUCHAR's own slot
for agents: *Get started* (the first steps, the comparison with Python, MATLAB
and Fortran, the limits, editor support), *Learn* (the guide, symbolic
workflows, and the examples), *Use* (the references, units, diagnostics,
style, performance, the command line), *Go deeper* (how the compiler is built,
external solvers, what a compiled program carries, and the benchmarks), *For
AI*. Each index group is an `h2` with a stable id, which the site's Learn hub
links to; a label may change, an id may not. Every shipped page is in exactly
one group, and a group names only pages that ship - the renderer refuses
either disagreement, so there is no catch-all group a forgotten page can fall
into. BUCHAR by Example and the error index join *Learn* and *Use* when they
ship, not before.

Decided with it: **an index card carries the page's own lead sentence.** It
had carried `shipped_docs.REASON`, the reason a page is in the set, so the
index of an installation showed gate and phase codes to its reader. The lead
sentence is what the examples index already used, and it cannot drift from
the page.

Not taken, as the gate stated them: **(A2) Rust's own names, Get started /
Read / Grow / Master**, which a Rust reader recognises and a physicist does
not; and **(A3) today's groups, reordered.**

### DG-WEB-9-A - the agent evaluation stays internal

Resolved (2026-10-14): **(A2) the evaluation is kept internal and the page
only instructs.** *Using BUCHAR with an AI coding agent* tells a reader which
files to copy, where they go, and what each holds, and shows the `AGENTS.md`
template as it ships; it states no result. The evaluation is a maintained
asset all the same - `tests/ai_eval/` holds the tasks, a checker of each, the
protocol and a record per release and model - so the measurement is repeated
and kept, and only its publication is withheld.

Not taken, as the gate stated them: **(A1) the record published with the
model named, its date and its tasks** - the specification's recommendation,
on the ground that a dated record cannot overstate; and **(A3) the results
stated without naming a model.** Either can be taken later without new
measurement, because the records already exist; the decision is about
publication only.

Amended (2026-10-21, `DOCS/AIEVAL-1`, at the maintainer's decision): **A1 for
a record labelled as a pilot.** `buchar-lang`'s headline beat *Code an AI can
write* needs a page to link, and the site states nothing the import does not
carry. The pilot's record is published with the agents, the models, the date
and the tasks named, under a heading and a summary that say it is a pilot;
*Using BUCHAR with an AI coding agent* still only instructs. The release
records under `tests/ai_eval/records/` stay internal. `DOCS/AIEVAL-2`'s study
takes A1 for its own record when it lands.

Amended (2026-10-22, `DOCS/AIEVAL-TRANSFER`): **A1 holds, on the website
rather than in the shipped documentation.** The evaluation left this
repository for `buchar-aieval`, the canonical checkout's sibling
(`DG-AIEVAL-TRANSFER-A`), and its results reach `buchar-lang` as that
repository's export. The installation ships no result; *Using BUCHAR with an
AI coding agent* still only instructs.

### DG-AIEVAL-1-A..F - the agent-evaluation pilot

Resolved (2026-10-21), all as recommended:

- **A - a pilot first.** `DOCS/AIEVAL-1` runs the four existing tasks once
  per cell and publishes as a pilot; the pre-registered study is
  `DOCS/AIEVAL-2`. Not taken: the study first, with nothing to link until it
  lands; one phase holding both, which merges a fast page with a long
  campaign.
- **B - publication** is `DG-WEB-9-A`'s amendment above. Not taken: A3,
  results without a model named; or building the page and keeping it
  internal.
- **C - two agent tools**: Claude Code with `claude-opus-5-5`, and Codex CLI
  with its default model, named exactly in the record. Two vendors make one
  result harder to dismiss for little more harness. Not taken: Claude Code
  alone; two Claude models.
- **D - lanes**: BUCHAR, C++, Python, Octave and Wolfram. C++, Python and
  Octave get their standard library only - a language against a language -
  and Wolfram its built-ins, which are the language. The BUCHAR lane holds the
  required for-ai files only, without `buchar-examples-for-ai.md`. Octave is
  named as Octave, never as MATLAB. Not taken: a physicist's toolset (NumPy,
  SymPy, Octave's `symbolic`); the BUCHAR examples file.
- **E - isolation**: a run folder outside every repository, a fresh headless
  session per run with the agent tool's user configuration excluded, web
  tools off, and a network scan of every transcript. Not taken for the pilot:
  Windows Sandbox, where the Wolfram activation and both agents' logins would
  have to be rebuilt inside the image; `DOCS/AIEVAL-2` may take it.
- **F - the page**: a new `ai_eval` set in `DOCS/WEB-3`'s benchmark pipeline,
  in *Go deeper*, excluded from both for-ai bundles. It reuses the record ->
  content -> master -> shipped page path and its staleness checks. Not taken:
  *For AI*, which instructs; a separate pipeline; a hand-written page, whose
  numbers could drift from the record.

Amended (2026-10-22, `DOCS/AIEVAL-TRANSFER`): **F is reversed.** The page,
its record and its content left the shipped set with the study; `buchar-aieval`
renders the same page, byte for byte, into its export (`DG-AIEVAL-TRANSFER-A`).
A-E stand as the record of how the pilot was run.

### DG-AIEVAL-1B-A..C - the for-ai set an agent reads in few requests

Resolved (2026-10-21), all as recommended. The pilot's BUCHAR sessions held
20-37k tokens of documentation but spent 8-19 requests reaching it, so the
cost is round trips, not reading.

- **A - line ranges in the index, and an essentials file read whole.** The
  index names each section's file and line range, so one grep gives a `Read`
  its offset and length; the essentials file carries what a typical program
  needs in one read. Not taken: `buchar explain <topic>`, a core CLI command
  and a generated topic table that save no more than the ranges do, and whose
  lookups the eval wrapper would count as toolchain calls.
- **B - four files named `buchar_ai_*`**: essentials, index, reference,
  anthology. The names describe their roles and sort together, and renaming
  costs least before the release. Not taken: three files with the reference
  merged into the anthology, which reverses `DG-WEB-9-B` and makes the
  required copy four times larger; the old names kept beside one new file.
- **C - the essentials file is a snippet-first master**, each snippet from a
  passing case, with the Python comparison and the limits pages appended.
  Not taken: assembling it from selected guide headings, which writes no new
  prose but lands near 25-30k tokens.

### DG-AIEVAL-TRANSFER-A - the study leaves, its results reach the site as an export

Resolved (2026-10-22), by the maintainer: **the agent evaluation moves to
`buchar-aieval`, a private repository beside the canonical checkout, and its
results reach `buchar-lang` as a verified export (X1).** The study is a study
of BUCHAR, not part of developing it, so it is kept internal and only its
results are published, on the website. `buchar-aieval` writes
`export/<record>/` - the page, its tables and figures, the record, the task
texts - with a `manifest.json` of each file's SHA-256, and `buchar-lang`
imports it as it imports this repository's export (its SB2). The for-ai files
stay here: they ship in the installer, and the study evaluates them as a user
receives them, from an installed image. This reverses `DG-AIEVAL-1-F`'s page
in *Go deeper*, and `DG-WEB-9-A`'s amendment of 2026-10-21 now binds that
export rather than the shipped documentation. The logs of `DOCS/AIEVAL-1` and
`-1B` stay, as records of this repository's commits.

Not taken: **(W1) `buchar-internal/`**, which has no history to carry the
study's pre-registration commit; **(W3) `buchar-lang`**, whose repository
would carry the agent drivers and transcripts; **(X2) the site reading the
record**, which duplicates the table logic and proves no record; **(X3) a
hand-written page**, whose numbers can drift from the record.

### DG-WEB-9-B - the language and its examples are two files

Resolved (2026-10-14): **(B1) split.** `buchar-for-ai.md` carries the
language, which is the comparison with Python, the guide, the limits, the
diagnostics, the references and the command, and nothing else, under 400 KB;
the example and
benchmark pages are `buchar-examples-for-ai.md` beside it, in the shipped
set's order, under a header of their own. The single file was 1.66 MB, three
quarters of it example pages, so an agent read the language by search rather
than as a document. `index.md` names headings of the language file only, and
`README.md` lists the examples file as an optional copy.

Amended (2026-10-15, `DOCS/WEB-12`, at the maintainer's decision): **the
language file's budget is 500 KB.** BUCHAR by Example joined it after the
guide (`DG-WEB-11-C`), and the whole book took it to 432 KB, past the 400 KB
this gate first named. The aim stands - one file an agent can mostly read, a
quarter of the single file it replaced - and whole programs are what an agent
copies, so the budget moved rather than the book. `check_rendered_image.py`
now refuses a language file past it. Not taken: the book as a third optional
file, or appended to the examples file; either would have left an agent that
copies only the required files without it.

Rejected: **(B2) one file, unchanged**, for the reason above. Rejected: **(B3)
the examples left out**, since `markdown/` carries them: an agent working in a
user's project has no `markdown/` beside it, so whole programs would be one
installation path away rather than one copy.

## Editor syntax adapters share tests, not another language authority

### DG-EDITORS-A - authority and drift control

Resolved (2026-09-17): **hand-author each editor-native adapter and check all
of them against one shared BUCHAR fixture corpus.** The canonical grammar stays
the authority on accepted syntax, and the existing VS Code TextMate grammar is
the reference for lexical token classes. Five native formats are a small enough
surface that direct adapters remain easier to inspect than a generator, while
shared fixtures make omissions and accidental language inventions visible.

Rejected: **an editor-neutral generated inventory.** It would create a new
canonical format, emitter ownership, and regeneration workflow before the
adapters reveal which distinctions their engines can actually share. Rejected:
**Tree-sitter first.** It would improve editors that consume Tree-sitter but
would not generate Notepad++ UDL, KSyntaxHighlighting XML, Vim syntax, or Emacs
Font Lock definitions, so most adapters and their drift problem would remain.
Generation can be reconsidered after real adapter maintenance demonstrates a
stable common subset.

## A public release needs one licensor and one act of publication

Open-source licensing is a grant, and a grant needs a grantor who can hold
rights. The notice files, the SPDX headers, the trademark carve-out and the
contribution regime are all downstream of naming that person and of deciding
what reaches the public in the single irreversible act that publishes it.

### DG-LICENCE-A - the copyright holder

Resolved (2026-09-20): **Pavel Mokry, the natural person, is the sole copyright
holder of every component**, and the project names travel separately as marks
rather than as holders.

A copyright notice is declaratory, and getting one wrong forfeits nothing. A
licence grant is not. `Copyright ... North Bohemian Computing Factory` states
that the licensor is an entity that does not exist, and a review that cannot
identify the licensor treats the component as unlicensed. The tree said exactly
that in 1,068 banners and in four MIT `LICENSE` files. Trading as a sole trader
supplies no second person either, because a sole trader's business name is the
natural person's own name.

The record supports the person and nothing else: all 980 commits carry one
author at a personal address, the history begins 2025-08-05, and the Wolfram
sources the standard library is being ported from already read
`:Copyright: by Pavel Mokry`. One holder also makes L4 a single mechanical pass
over roughly 1,500 files rather than two, and it leaves a clean path to a future
company - a sole holder assigns or exclusively licenses economic rights in one
contract, and every Apache-2.0 grant already published stays valid, because an
open-source grant survives a change of owner.

Four riders travel with the decision and bind later stages:

- Source banners spell the holder without diacritics (`Pavel Mokry`); the prose
  files - `LICENSE`, `COPYRIGHT`, `README.md` - use the accented spelling. L4
  rewrites about 1,500 files by script, and non-ASCII bytes have repeatedly
  broken tooling here that opens a file in the platform's default encoding.
- The year is the years of the work in the file, so 2025-2026 for code. The
  1995 origin belongs in `README.md` as history, not in a licence line: a span
  reaching back to a student project and across 2000-2026 work that overlaps
  employment invites questions in the one place where they are most expensive.
  Narrowing the span also settles the 624/440/4 banner inconsistency.
- `North Bohemian Computing Factory`, and any successor name, are project
  identity. They belong to `DG-LICENCE-E`'s trademark policy and never to a
  copyright line.
- Publication waits on a written statement from the maintainer's employer that
  it asserts no rights in the named works. Czech law places the exercise of
  economic rights in an employee work with the employer and extends that regime
  to computer programs, so an acquirer or an enterprise review will ask whether
  any part of the compiler, or any Wolfram package feeding the standard
  library, arose in the fulfilment of duties. The evidence here is good, but a
  one-page statement is cheap before a dispute and unobtainable after one.
  Nothing recorded here is a legal opinion and the instrument needs a qualified
  reviewer.

Rejected: **North Bohemian Computing Factory as the holder now.** Making it
true means incorporating first and then assigning from the person anyway, so it
is the same decision behind a delay, with a window in which published files name
a licensor who does not exist. Rejected: **a split by component**, an entity for
the compiler and the person for the Wolfram-derived standard library. A split
earns its cost when owners or their licences genuinely differ; here one person
holds everything, and the split would double the banner rule, the SPDX map and
L4's mechanical pass while inviting the one question a provenance record exists
to prevent.

### DG-LICENCE-B - publication scope

Resolved (2026-09-20): **a filtered history.** One `filter-repo` pass over the
history at publication keeps the real single-author commit record for the
published paths and removes the withheld paths and the junk blobs from every
commit. The public repository then becomes the development repository, and a
small private one holds the withheld documents.

Two facts fixed this. The first is that the choice was never between rewriting
and not rewriting: the history carries six `.git.zip` blobs - complete nested
copies of the repository's own object store - and the largest is 102.0 MiB,
above the 100 MiB per-file limit a public host enforces. A full-history push is
refused before any policy question arises, so a rewrite is mandatory under every
option. The second is that L1's premise was too broad. `docs/visions.md` carries
no commercial content and `docs/todo.md` carries one sentence of it; the
licensing and publication strategy is owned by the campaign specification
`docs/references/development/logs/other-licence.spec.md`. The withhold list is
therefore small.

Withheld to the private repository: the campaign specification
`docs/references/development/logs/other-licence.spec.md`, which states an
unresolved provenance risk in the maintainer's own words and must not precede
its own closure; and the working queue `docs/todo.md`, whose open gates and
deferred sections read to a prospective user as instability rather than as
discipline, replaced publicly by a derived `ROADMAP.md` stating what exists and
what is known missing. Purged from every commit: the six `.git.zip` blobs, every
`.claude/settings.local.json` version - they carry a host user name and local
paths - `session_claude.txt`, and a stray harness archive. Published: the phase
logs apart from that one specification, which are the provenance record
`PROVENANCE.md` will cite; this document;
the agent policy files, which are an asset rather than a liability, because a
repository whose root carries a review discipline and hundreds of logged
agent-assisted phases demonstrates the very thing the language is documented
for; and the language guides, tests and examples.

Two constraints follow. Commit messages survive a path filter, so the pass
includes a message scan: 980 subjects carry internal phase codes and one quotes
the Cholesky finding verbatim. And the push is the last act of the campaign,
after L3 closes the provenance question and L4 and L5 have written `LICENSE`,
`COPYRIGHT` and `NOTICE`, so that the first public commit already carries its
licence. The filter writes refs and is the maintainer's to run.

Rejected: **a curated public repository with a fresh initial commit.** It is the
safest to prepare and the most expensive to keep: a 150,000-line initial commit
is the shape that makes a reviewer ask where the code came from, it discards the
dated record that answers the AI-assistance question best, and it buys a
permanent two-repository synchronisation for a single maintainer, after which
the public tree slowly stops being the one that is built and tested. Rejected:
**publishing this repository with its history unchanged**, which the 102.0 MiB
blob makes impossible, and which would publish host paths, the monetization
document and an open provenance finding. Rejected: **deferring the scope
decision**, which leaves L3 through L7 blocked on the gate with the shortest
window.

### DG-LICENCE-C - the provenance of the native sparse Cholesky

Resolved (2026-09-21): **the two implicated routines are rewritten from the
published descriptions, and the citation names the publications rather than two
source packages.**

The finding was one comment line. `buchar_direct_chol_rt.c` opened by saying its
two algorithms were up-looking, *"Davis's `cs_chol` and `LDL`"*, which names two
LGPL-2.1+ packages and reads as an acknowledgement of them. The code below it
corresponds structurally in two places - the row pattern computed as a reach in
the elimination tree, and the tree itself built by path-compressed union-find -
and diverges in every other respect an independent implementation would: epoch
marking rather than sign-flipping, this project's workspace-and-status
allocation model, a structural-symmetry test with no counterpart, and column
counts obtained by running the row-pattern walk twice instead of by the
near-linear skeleton-matrix algorithm.

Neither set of observations settles it, and that is the point: the algorithms
are published mathematics, mathematics is not protected, but Davis's book prints
CSparse's source, so "implemented from the book" and "adapted from LGPL source"
look identical from outside. The question is therefore not about the code, it is
about how the file was written - and **no record of that survived.** The
maintainer's answer was that he could not say with confidence, two years and
several hundred phases later.

So the file was not left resting on a claim nobody could check. The row-pattern
routine now walks each tree path twice, once to measure it and once to fill the
block it reserved, and needs no buffer of its own - which removes the
double-ended single buffer and the "they cannot collide" argument that was the
clearest shared expression. The elimination tree is now a union-find with its
search and link steps written out separately over a dedicated `ancestor` array,
which is the form the published description states rather than the fused walk
that reused the marking array. The output of both is bit-identical to what they
replaced, so the change is expression and not behaviour: 1,175 BUCHAR compile
parity cases, the direct-solver provider lanes and the runtime-fragment audits
all pass unchanged.

Rejected: **rewriting the citation alone.** It is the cheaper half and it is
what the CRC-32 in `bucle_bud_rt.c` correctly gets - there the reference is a
public-domain one and naming it converts a resemblance into a documented
derivation. Here naming a publication could not do that work, because the
uncertainty was never about which algorithm it is. Rejected: **licensing the
component compatibly**, which pays a permanent architectural price in the one
file it is cheapest to rewrite, and concedes a derivation nobody established.
Rejected: **leaving it and recording the risk**, which puts an open provenance
finding under an Apache-2.0 grant and hands it to the first reviewer who opens
the file.

**The rule this leaves behind is the one worth keeping.** A file states its
derivation while it is being written, because the author's account is evidence
only while it is contemporaneous; reconstructed years later it is a guess, and a
guess costs a rewrite. `tests/docs/check_stdlib_provenance.py` enforces that for
the standard library - the part of the tree most likely to restate work that
exists elsewhere, and the part whose inputs are private to the author and so
unavailable to a reader who wants to check. Every module carries a
`# Derivation:` line opening with one of three relations - `original.`,
`derived from ...`, `independent of ...` - and an allowlist rather than a
heuristic, so an unforeseen relation fails and gets added by someone who had to
think about it.

Its first application corrected a claim already in the published tree.
`stdlib/pde/fdm.bu` opened *"A port of the Wolfram packages
FDM/LinearParametric.wl and FDM/NonlinearParametric.wl"*, and that is not what
happened: those packages are the maintainer's own, unpublished and not destined
for publication, and they settle what the module must accept rather than how it
solves anything. `BUCHAR/7-9`'s own log says as much in detail - the
Lagrange-basis stencils replaced the original's Taylor-expand-and-solve, and the
chain-rule factorisation is a departure from the specification - so the module's
header was contradicting the best independence evidence the repository holds
about it. The record now states the relation instead.

The audit's separate concern, that one file in 116 of those Wolfram sources
carries `:Author: Roman E. Maeder` over a `:Copyright:` naming the maintainer,
closes with it. The name is a 2001 copy-paste artefact from learning to write
Wolfram packages; the file is an autoloader with no BUCHAR counterpart, it is
not in this repository, and it is not published. It is deliberately **not**
relabelled: if that skeleton did come from a third party, rewriting the author
line to the maintainer's own name is the one edit that would create an exposure
where none exists. A file that is never a source for anything published needs no
repair.

### DG-LICENCE-D - the component licence map

Resolved (2026-09-21): **one licence for the code and one for the editors.**
`Apache-2.0 WITH LLVM-exception` governs the compiler infrastructure, the three
language implementations, the runtime, the standard library, the canonical
inputs, the generated products, the tests, the examples, the build system and
the documentation; `MIT` stays on `editors/`; `graphics/` is carved out by
`DG-LICENCE-E`; `third_party/` is untouched.

**The exception is the decision, not the licence.** Apache-2.0 alone fails the
one requirement the concept document states plainly - that the runtime create
no uncertainty for someone compiling proprietary, academic, closed *or GPL*
software. It fails twice. This compiler embeds runtime code in every program it
builds, so Apache-2.0's attribution conditions would travel into that program;
and Apache-2.0 is incompatible with the GPLv2, so a GPLv2 program could not be
built with it at all. The SPDX-registered `LLVM-exception` answers both in
fifteen lines whose operative text names no project: it waives sections 4(a),
4(b) and 4(d) for portions embedded into object form *as a result of compiling*,
which is exactly this case, and it waives the conflicting sections for a
combined work with GPLv2 software. The LLVM and compiler-rt code already inside
every emitted binary carries the same words.

Choosing a *registered* exception is also what let L4 run once. An exception
drafted here would have had to be drafted before L4 stamped it into 1,492 files,
which would have pulled `DG-LICENCE-F` forward into this stage; adopting a
registered one leaves F its actual subject, which is the policy statement over
the component list finding B fixed, not the licence text.

**The exception is carried by the whole repository rather than by the runtime
alone**, and that is a deliberate departure from the concept's four-way split.
The boundary between code that reaches a user's binary and code that does not is
not where the directory tree is: `llvm_runtime.cpp` constructs runtime function
bodies in the backend with IRBuilder, a header included by a fragment is runtime
as much as the fragment is, and `finalize_program_runtime` materialises one
module out of contributions from both sides. A boundary that must be redrawn
every time a definition moves is a boundary that will eventually be wrong in a
file nobody thought to check, and the exception costs nothing where it does not
apply, because it waives only this project's own claim in a case that never
arises. This is the shape LLVM itself uses, for the same reason.

**`docs/` takes the code licence rather than CC-BY-4.0**, which is the concept's
other correction. Four documents under `docs/languages/buchar/` are *generated*
by `render_snippet_docs.py` from harness cases, so a CC-BY-4.0 stamp on them
would relicense content derived from Apache-2.0 sources - not a theoretical
mismatch but a false statement about four shipped files. The rest of `docs/` is
inseparable from the code it documents: guides carry snippets a reader copies,
and the phase logs quote source. One identifier over the pair removes the
question of which licence a copied snippet carries.

Three secondary rules follow, and each is a measurement rather than a
preference. **The holder is spelled `Pavel Mokry` in every SPDX tag**, prose
files excepted - not because a Markdown file cannot hold `ý`, but because the
tag is a machine field compared for equality across 1,492 files, and splitting
its spelling by file type would make one holder look like two to a scanner.
**The year is `2025-2026` everywhere**: deriving a range per file from the
history was implemented and measured, and it yields `2026` for 5,924 of 6,110
tracked files, which buys a header that goes stale on the next edit in exchange
for nothing. **Three categories carry no tag** and are covered by a directory
statement: JSON, which has no comment syntax; test case sources, whose goldens
pin the line and column of every diagnostic, so a header would move every one of
them; and `.tpl` templates, whose text *is* generated output, so a comment at the
top of one lands in the middle of a generated file rather than describing the
template.

Rejected: **the concept's four-way split** - plain Apache-2.0 for the compiler,
the exception for the runtime alone, CC-BY-4.0 for documentation - for the
boundary and the generated-guide reasons above. Rejected: **`MIT-0` for
`examples/`**, so that a user could paste an example with no attribution
obligation at all. The LLVM exception already removes every obligation from what
a user *builds*, the remaining case is source-level copying of files that exist
to be read, and a third identifier over 199 files is a permanent cost for it.
Rejected: **dropping MIT from `editors/`** in favour of one repository-wide
identifier. Four integrations already declare MIT, the two VS Code extensions
are packaged for a marketplace under it, and a syntax highlighter is the one
artefact whose licence should cost a distributor no thought at all.

### DG-LICENCE-E - the marks

Resolved (2026-09-21): **`graphics/` is carved out of the source licence and
governed by `TRADEMARKS.md`**, under `LicenseRef-BUCHAR-marks`, which grants
named permissions and reserves the rest.

Apache-2.0 section 6 already withholds trademark rights, so the source licence
never let anyone *call* their build BUCHAR. It says nothing about the artwork,
which is copyrightable material like any other file: under a blanket source
licence a fork could lawfully recolour the mark and ship it, and only trademark
law - unregistered here - would answer. A licence that permits modification and
redistribution of a mark grants precisely the permission a trademark policy
exists to withhold, so the two cannot both be true of the same directory.

What the carve-out must *not* break is what fixed its shape. Two VS Code
extensions carry `icon.png`, a hand copy of a mark, inside an MIT package built
for a marketplace - `OTHER/EDITORS-2` packaged and validated them locally and
left publishing open; `graphics/web/` exists to be embedded in pages that are
not this project's. A carve-out that reserved everything would have made those
two packages unredistributable before they were ever published. So the permission is
an explicit list rather than a reservation with exceptions: redistribute
unmodified with an unmodified distribution, reproduce unmodified when writing
about the project, scale proportionally within the documented palette and
clear-space rules - and, reserved, modification, use as another party's
identity, and any claim to be the official implementation.

`North Bohemian Computing Factory` lands here too, because `DG-LICENCE-A` sent
it to the trademark policy - but **the policy's answer is to explain the name,
not to claim it.** It is the development initiative this work was carried out
under: an effort to build a universal compiler front-end infrastructure and the
languages that stand on it, with one member, Pavel Mokry, who wrote the code
and holds its copyright. A one-member initiative and its member are the same
rights-holder, so moving the copyright line to the person changes who is named
and nothing about who has held anything, which is the honest description and
also the one that best supports the grant. `TRADEMARKS.md` records it as
provenance and claims no trademark in it: a reader who meets the name in the
history, in an old file header or in the `nbcf` package identifier is owed an
explanation, not a restriction.

That is a correction to how this was first drafted. The first text called the
name's presence in the copyright line a mistake, which is a characterisation
rather than a fact and not one a licence file should make about its own
project's history. The licensing defect `DG-LICENCE-A` fixed was that a
*reviewer* cannot tell from outside whether a name denotes a rights-holding
entity, and the repair for that is to say what the name is - which costs
nothing and answers the question - rather than to disown it.

Rejected: **`CC-BY-ND-4.0`**, which is a registered identifier and would have
been machine-readable. ND blocks a downstream packager from resizing a mark for
a distribution's menu entry or a registry's thumbnail - a use this project would
grant on request - so it converts a rule into an email, and it still needs a
separate policy for the names. Rejected: **leaving `graphics/` under the source
licence** and relying on Apache §6, which is one identifier fewer and grants
exactly the copyright permission the policy exists to withhold.

### DG-LICENCE-F - the compiler-output policy

Resolved (2026-09-21): **the statement is operative in a notice and explained
in a document**, and the notice is the one that ships. `NOTICE-COMPILED-PROGRAM.txt`
sits beside the compiler, is written to be copied into a user's own package,
and states the component list and the obligation; `docs/legal/compiler-output.md`
carries the reasoning, the table and the correction below; `bucle licence`
prints the summary from a running compiler.

`DG-LICENCE-D` had already settled the exception text, so what was left was
the statement over the component list finding B fixed. Fixing that list is
what decided the shape.

**The list has exactly one obligation in it.** An `--emit exe` program
contains the user's code, this project's runtime, the LLVM Project's
compiler-rt builtins and libunwind, the mingw-w64 C runtime, and mingw-w64's
Win32 and UCRT import stubs. The LLVM Exception waives attribution for the
second and third, because embedding them *is* compiling and that is the case
the exception names. It does not reach mingw-w64, whose runtime carries a
binary-redistribution condition. So the whole policy is one sentence plus one
file name - and mingw-w64 supplies the file, `COPYING.MinGW-w64-runtime.txt`,
whose own text says a binary package may simply copy it to satisfy the
requirement.

**The asymmetry is the part worth writing down, and neither the concept
document nor L1 reaches it.** The exception covers compiling, not linking. So
the compiler's output is unencumbered while the compiler *executable* - which
links LLVM, LLD, libc++, libunwind and compiler-rt as ordinary libraries -
is subject to Apache-2.0 section 4 in full, for the LLVM Project's code and
for this project's alike. That is why there is a notice *pair* rather than one
notice, and why the stricter of the two is the one about this project's own
binary. A single document would have had to hedge every sentence about which
case it meant.

**One audit statement did not survive.** Finding B recorded that mingw-w64's
own terms are absent from the configured toolchain root and live only in the
mingw-w64 source tree llvm-mingw builds from. They are present, under
`x86_64-w64-mingw32/share/mingw32/`; the audit looked at the root only.
Staging the right one is therefore a copy from a path the build already knows,
which is what let `DG-LICENCE-G` make it mandatory rather than aspirational.
The correction is recorded in `docs/legal/compiler-output.md` rather than left
in a phase log, because the claim it replaces is the reason the gate existed.

Rejected: **the notice pair alone**, with the reasoning inline as
`providers/superlu/licenses/NOTICE-buchar-superlu-pack.txt` carries its own.
That file is the right shape for a packager, who is already reading a build
recipe. Here the second audience is someone deciding whether to adopt the
compiler at all, and "your output is unencumbered" is the answer to their
question, not a legal artefact to go looking for. Rejected: **the document
alone**, which leaves an install image carrying no statement, and
`DG-INSTALL-1-H` is explicitly a decision to ship only part of `docs/`.
Rejected: **writing a notice beside every emitted executable**, which would
make `--emit exe` produce a file the user did not ask for and perturb every
output directory in the case corpus, to say something the user only needs
once.

### DG-LICENCE-G - the notice mechanism

Resolved (2026-09-21): **authored notices, verified against the artefacts**,
and the sysroot's licence texts are ordinary members of the presence check
that already governs its twelve libraries.

**Authored rather than assembled**, because assembling moves the drift rather
than removing it. A build step that concatenated verbatim texts under an
authored preamble would guarantee the shipped notice matches a manifest - and
the manifest is hand-written too, so it can disagree with what is actually
linked exactly as prose can. The failure mode is identical and the machinery
is real. What closes the gap is reading the artefacts, which is what
`tests/runtime/check_license_notices.py` does: it walks the staged sysroot and
the staged `licenses/` directory and fails if a staged file is named by no
notice, if a notice names a file that is not staged, if `toolchain.json`
links a library no component group accounts for, or if a verbatim text is
present but is not the text it claims to be.

That is the discipline `tests/providers/check_direct_providers.py` already
applies to the SuperLU pack, where MC64's absence is checked against the DLL's
own symbol table rather than trusted to the packaging script - which L1 named
as the standard the rest of this campaign should be held to. The checker's
own negative controls were run: hiding a staged notice, adding an unclassified
file to the sysroot and truncating a verbatim text each fail it.

**The staging is as strict as the libraries and no stricter.** `LICENSE.TXT`
and `COPYING.MinGW-w64-runtime.txt` joined `_MG_SYSROOT_FILES`, so a toolchain
missing either sets `_MG_MISSING`, stages no sysroot, and leaves `--emit exe`
failing at run time with a diagnostic. The former `if(EXISTS ...)` copy was a
silent no-op, which is the defect; a `FATAL_ERROR` would have been the
opposite one, because a configure that dies over a text file while merely
warning about a missing `libmingwex.a` is a rule whose reason nobody will
remember. A sysroot without its notices is unusable in the same way and for
the same reason as one without `crt2.o`, and it is now treated the same way.

**The in-product surface is one shared implementation**, not three generated
ones. `licence` is the only subcommand with no language dimension, so it lives
in `bucle_cli_cmd_engines` and the fused CLI and every cut CLI register the
same factory. The alternative - emitting a per-language copy through
`emit_tools.cpp` like the other five commands - would have put three identical
licensing statements in the submitted tree with nothing to keep them equal,
which is the defect this gate exists to prevent, one level in. The template
change is fixed scaffold text and therefore belongs in `main.tpl`, which is
why no emitter variable was added.

The command is spelled `licence`, matching `third_party/*/licence.mit` and the
campaign's own name. No `license` alias is registered: change discipline rule
15 forbids a compatibility layer the phase contract does not require, and one
spelling is the choice a reader can rely on. `LICENSE` and `LICENSES/` keep
the other spelling because REUSE and SPDX fix those file names.

Rejected: **assembling the notices from a component manifest**, above.
Rejected: **authored with no checker**, which is what the SuperLU notice is
and is defensible for a file one person maintains beside one DLL; over a
thirteen-file set staged from three trees it is the shape that goes stale the
first time `defaultLibs` gains an entry, with nothing to say so.

`DG-INSTALL-1-E` is **not** closed here, which is a change from this
specification's plan. Whether provider packs are redistributed is a packaging
decision with a licence input, and the input is now delivered: the notice
obligations are written, `providers/superlu/licenses/` already reasons about
MC64, and an external provider is a DLL loaded at run time rather than a part
of any program this compiler emits. `BUCHAR/INSTALL-1` makes the call with
that in hand.

### DG-LICENCE-H - the contribution regime

Resolved (2026-09-23): **a contributor licence agreement, in an individual and
a corporate form, carrying a written undertaking that every contribution stays
available under an OSI-approved licence.** Issues, questions and design
discussion need no agreement of any kind; code does.

The gate is usually presented as a choice between three instruments, and that
framing hides where the decision actually lies. Apache-2.0 section 5 already
makes a submitted contribution inbound-equal-to-outbound, with the section 3
patent grant, and it needs no signature. So the question was never how to
obtain an inbound licence - the tree has had one since L4 - but what to add on
top of it, and there are only two candidates. A **DCO** adds an attestation
that the contributor had the right to give what they gave. A **CLA** adds
rights the outbound licence does not carry, of which exactly one matters: the
right to sublicense, and therefore to offer the same code commercially.

**The trigger is the commercial licence, and it is the only thing that could
have forced a CLA.** Every other line in the concept document's sections 2.6, 3
and 4 survives a DCO untouched: Apache-2.0 permits proprietary derivative
works, so professional tooling, premium numerical libraries and a hosted
service may all contain contributed code without any agreement beyond the
repository licence. What a permissive inbound licence cannot do is let this
project *sell* a licence over someone else's contribution, because selling a
licence requires the right to sublicense it. The maintainer holds the
dual-licensing option open as a plan rather than as a listed alternative, and
that settles it. The instrument cannot be retrofitted: a contribution merged
without it is a permanent hole in whatever commercial offering is built later,
repairable only by tracing its author, which succeeds while there are five
contributors and fails at fifty.

**The friction argument does not apply to the contributions this project
wants.** The standard case against a CLA is the drive-by fix abandoned at the
signature page, and it is a real effect. It is also an argument about a
contribution this repository is not seeking: a single-maintainer compiler with
a phase-gated process, a parity harness and 1,180 BUCHAR cases pays the same
review cost for three words as for three hundred lines, and a typo is better
reported as an issue, where the fix still lands and neither side pays for it.
For the substantial contribution the project does want - a standard-library
module, a numerical kernel, a platform port - a signature is an ordinary
professional step that its author will not notice. The effect the objection
describes is therefore a filter here rather than a loss, and it filters in the
direction the project wants.

**The strongest argument for the CLA has nothing to do with relicensing.**
Czech law places the exercise of economic rights in an employee work with the
employer and extends that regime to computer programs, which is the same rule
that binds the maintainer's own position under `DG-LICENCE-A`'s fourth rider.
Applied to contributors it means an employed engineer or academic may grant a
licence they do not hold, in good faith, and the project discovers it only when
the employer appears. A DCO obtains that person's *certification* that they had
the right, which improves the evidentiary position and cannot make a void grant
good. A corporate CLA obtains the grant from the party that actually holds the
rights. With a European and largely employed contributor population in
prospect, that is the difference between a document from the rightsholder and a
statement from someone who believed they were one - and it is why the corporate
form, not the individual one, is the one this decision is really about.

**The undertaking in clause 6 is what makes the instrument honest**, and it was
the condition on adopting it. A CLA with no explanation is read against Elastic,
MongoDB and HashiCorp, and the reader supplies the motive; silence is what
creates the suspicion, not the agreement. The clause reserves what this project
actually wants - "the Project may additionally offer the same material under
separate commercial terms" - while making it a breach of the project's own
agreement to do what those three did, because SSPL, the Elastic License and BSL
1.1 are none of them OSI-approved. Accepting a constraint in the same document
that grants the rights is a stronger answer than asking to be trusted, and it
costs nothing that was wanted. Its limit is stated in `CONTRIBUTING.md` rather
than glossed: it does not promise Apache-2.0 in perpetuity, only an
OSI-approved licence, so a later move to AGPL-3.0 remains open and would be
felt as a tightening by some users. Published versions stay under the licence
they were published with, because those grants are irrevocable.

Rejected: **the DCO.** It is the better instrument for a project seeking wide
casual contribution and no commercial licence, which describes neither half of
this one, and its attestation does not reach the employee-work case that the
corporate form answers. Its per-commit record is genuinely attractive against
this repository's other provenance machinery - the `# Derivation:` rule, the
`ALLOWED_CRT` allowlist, notices verified against artefacts - and clause 5 of
the individual form carries the same representations into the agreement, which
is where they now live. The `Signed-off-by` trailer stays welcome as a habit
and carries no rights.

Rejected: **direct contribution under Apache-2.0 section 5 alone.** It is what
the tree already had, and it leaves nothing on the record saying the
contributor was entitled to contribute - the question a diligence review asks
fourth and the one an employer's counsel asks first.

Rejected: **a relicensing sentence in `CONTRIBUTING.md` without a signed
agreement.** A CLA in substance with no signature: contributors read it as one
and object, while its formation by the act of opening a pull request is exactly
the question not worth testing. Rejected: **copyright assignment.** Continental
systems do not treat authorship as transferable the way a US-style assignment
assumes, moral rights are not assignable, and the licence form obtains
everything this project needs. Rejected: **a CLA above a size threshold.** It
makes a judgement call in the middle of every review and leaves a tree in which
some files are sublicensable and some are not, which is the state the
instrument exists to prevent.

The GitLab split - a DCO on the open tree and a CLA on the proprietary one -
was considered and is the one hybrid with a serious precedent. It is not
adopted, because it answers the relicensing question for a proprietary
repository that does not exist yet while leaving the open tree unsublicensable,
which is the half the commercial plan needs. Nothing about this decision
prevents it later for a separate product repository.

Amended (2026-10-06, `OTHER/LICENCE-8`, at the maintainer's request): **the
contributor chooses the covered scope at signature** - every contribution
(Option A), or only the contributions named in a schedule and extended by a
signed supplement (Option B). This does not reopen the rejected size
threshold. That option failed because a reviewer judged coverage per pull
request and the tree could end up with uncovered files. Here the scope is fixed
in writing before review, and the agreement binds the maintainer not to merge
material outside it, so every accepted contribution is still covered. Option B
serves the contributor - typically an organisation - who will license one
delivered feature but not a standing future.

### DG-LICENCE-I - the example results

Resolved (2026-10-01, `BUCHAR/7-20B`): **what an example program writes under
its `results/` is CC-BY-4.0, and BUCHAR's plot writers state it inside each
file when the program asks them to.** The program, its configs and everything
else under `examples/` stay under the source licence.

The results are made for one purpose: the *Examples* section of the project
web, where a figure, film or PDF is looked at, copied into a slide, or put into
a paper by someone who never sees the directory it came from. Apache-2.0 can
govern an image, but its conditions are written for software. Section 4 asks a
redistributor to carry the licence text and the NOTICE, which nobody does for
a figure in a slide. CC-BY-4.0 is the licence written for this case: reuse,
adaptation and redistribution with attribution, which is all the project asks
of a figure. The SPDX identifier is registered, and Creative Commons' legal
code is in `LICENSES/` beside the other texts.

The terms travel inside the file because a figure is copied without its
directory. `io.plot.listplot`'s `plot_options` carries `copyright` and
`licence`, and the SVG, HTML, film and PDF writers each turn them into the two
SPDX tags in their own comment syntax. Both are empty by default, and an empty
field writes nothing. The library states no licence of its own, because a
figure belongs to whoever wrote the program that drew it, for the same reason
`docs/legal/compiler-output.md` leaves compiled output unencumbered. A
console, a solution table, or a `.csv` or `.bud` the example reads back carries
no tag, because a comment line would change the output it demonstrates.
COPYRIGHT covers those.

Rejected: **one generic `notice` list of comment lines.** It is more general,
but it hands the correctness of the SPDX spelling to every caller, and a
checker can then no longer tell a statement from a remark. Rejected: **new
writer entry points that take a notice.** They leave the options record alone
and double the surface a caller chooses between. Rejected: **exempting
`results/` and stating the licence only in COPYRIGHT.** It costs nothing and
leaves exactly the copied figure, the case this decision is for, with no
statement. Rejected: **stamping the files after the run in the example
checker.** The tracked file would no longer be what the program writes. And
rejected, for the licence itself: **Apache-2.0 WITH LLVM-exception**, the
directory's existing licence. It would have needed no new text, but it asks
for a NOTICE no reuser of a figure carries.

---

## A signature identifies the publisher; it does not buy silence

`DG-INSTALL-1-G` chose an Authenticode-signed image and left the certificate
class open. `OTHER/SIGN-1` takes the remainder, and all five of its gates
resolved on 2026-09-25. Its G1 stage verified every programme term the phase
had been written against, and that verification is the reason they resolve the
way they do — three of those terms had expired, and two of the options on the
table turned out not to exist as described. The dated findings are
`docs/references/phases/other-sign-1-g1-findings.md` and the procurement paths
are `docs/references/phases/other-sign-1-g2-identity.md`; what follows is the
rationale, and those pages are the evidence.

**The order mattered.** The phase specified verification before acquisition
because the wrong certificate class is discovered late and cannot be exchanged.
It was written expecting to confirm what it believed; it instead falsified
enough of it to change two decisions. That is the argument for the stage
existing, and it is worth carrying to the next phase that must act on terms set
by somebody else.

**The one fact that reorganised this phase.** Extended validation no longer
carries immediate SmartScreen reputation. Microsoft removed that behaviour in
2024, and an EV-signed file now accrues reputation on the same terms as an
OV-signed one. Every published argument for paying EV's premium rested on it,
including this repository's own at `DG-INSTALL-1-G`. What survives is the
half that mattered more: reputation attaches to the certificate rather than to
the file hash, so a signature still carries across releases and across the
installer, the compiler and the viewer alike. Signing remains necessary. It is
the *class* of certificate that stopped buying anything, not the signature.

So the phase's deliverable is stated more narrowly than when it was written.
A signature makes the publisher identifiable and the artefact verifiable. It
does not promise a silent first run under any option, and a release note that
implies otherwise is wrong on the current facts rather than merely optimistic.

### DG-SIGN-1-A - the signing identity

Resolved (2026-09-25): **a standard certificate issued to Pavel Mokry as a
natural person.** The publisher Windows names is the copyright holder
`DG-LICENCE-A` already resolved to, and the project acquires no second legal
identity in order to publish a compiler.

The decision was the maintainer's to take and the phase withheld a
recommendation throughout, so what is recorded here is the option set it was
taken over and why the others were set aside - not an argument for the outcome.
G1 and G2 between them changed that set substantially: of the three options the
gate was written with, one was eliminated outright and one lost its entire
rationale, and two candidates the gate never had were added.

**What the choice costs, stated plainly.** Reputation must be built, so early
users of the first release will still see a SmartScreen warning. After G1/F1
that is true of every option, which is what made this a choice about identity
rather than about the download. The publisher shown is a personal name, which
is accurate: one natural person holds the copyright and signs the release.

What G1 settled is the option set it is taken over, which had two errors.
**A3, a managed signing service, is eliminated.** Azure Artifact Signing admits
individuals from the United States and Canada only, and admits organisations
only with three or more years of verifiable operating history. The maintainer
is a natural person in the EU with no entity, so both doors are shut, and a
company formed for this release would fail the history test by construction for
three years. The option was worth verifying precisely because its price was an
order of magnitude below a certificate; it is recorded as closed so it is not
reconsidered from the same assumption.

Rejected: **A2, forming a legal entity and then buying EV.** It lost its
engineering argument with the fact above and became a choice about what the
project is — an entity, its liabilities, its procurement standing, and the
commercial position `DG-LICENCE-B` reserved — carrying weeks of validation and
no download benefit over A1. `DG-LICENCE-A` kept the path to a company open
deliberately, and this decision does not close it: economic rights still move
in one contract, and a company formed later can buy its own certificate. What
is rejected is forming one *in order to sign*, which was the only reason this
phase had to propose it.

Rejected: **an EV certificate to a natural person under the CA/Browser Forum's
sole-proprietor procedures**, which at least one CA issues with no registered
entity. This option the gate never had, and after the reputation change it
differs from a standard individual certificate in label rather than in effect —
at roughly twice the price, weeks instead of days, and needing an attestation
from a notary, accountant, or attorney. The one thing EV still uniquely buys is
kernel-mode driver signing, and this project signs no drivers.

Rejected, and this is the one worth recording at length: **an open-source
code-signing certificate.** G2 found it, the gate never had it, and it is
issued to a natural person at roughly a fifth of a standard certificate's
price — around EUR 29 a year against EUR 100-240 — while being publicly trusted
and accruing SmartScreen reputation like any other. For a project of this shape
it is the obvious choice, and it was rejected for two conditions that are not
obvious.

It names the publisher `Open Source Developer` rather than a personal name
alone. That satisfies the objective that the publisher not be *unknown*, so it
is not disqualifying — but the publisher string is the one thing this phase
exists to establish, and it is not a neutral choice of what the publisher is
called.

The condition that decided it is that the certificate is **revoked if the
issuer determines it has signed commercially distributed software.**
`DG-LICENCE-B` set the publication scope with named components reserved for
commercial terms and `DG-LICENCE-H` chose a contribution regime that keeps a
commercial tree sublicensable. Taking this certificate would settle, for a
recurring saving of roughly EUR 100 a year, a question the project twice took
care to leave open. It is a licensing decision wearing a price tag, and that is
the wrong place to take one.

The asymmetry finished it. Revocation is not expiry: it destroys the publisher
identity and every reputation accrued against it, which is the asset
`DG-INSTALL-1-G` chose signing to build. The saving is small, recurring, and
recoverable at any time by switching; the loss is sudden, total, and triggered
by a determination the project does not make. Nothing prevents adopting this
certificate later if the commercial reservation is ever given up.

### DG-SIGN-1-B - key custody

Resolved (2026-09-25): **the key lives on hardware the maintainer holds, and
signing is a manual release step on the maintainer's machine.**

The argument was that a key no automation can reach cannot be used by a
compromised automation, and that this matches a pipeline in which every
ref-writing and publishing act is already the maintainer's. G1 found the
CA/Browser Forum reached the same conclusion for the same reason and made it
mandatory: since June 2023 the private key of every publicly trusted
code-signing certificate must be generated and held on certified hardware. The
decision is therefore partly not ours to take.

Rejected: **a cloud key with a CI identity permitted to sign.** A CI that can
sign can sign anything it builds, including a change nobody reviewed, which is
a materially larger surface than this project has. G1 adds that the option is
not freely available either — it requires selecting a cloud-signing product at
purchase time, so it is a property of the identity rather than a later
deployment choice.

**Within B1, the key sits on a physical token or card the maintainer holds**
(2026-09-25), rather than in a CA-operated HSM released by a one-time code.
Both satisfy the hardware mandate and neither is reachable by a compromised
automation, so the choice was which failure to own: a physical object that can
be lost or destroyed, ending that certificate, or a dependency on a service and
an account that can be locked or unavailable at release time. The first is the
maintainer's own to prevent and fails only when the maintainer fails; the
second can fail on a release day for reasons nobody here controls. It is also
the literal reading of B1 — "hardware held by the maintainer" — and the option
that most plainly cannot sign without someone physically present.

The cost is accepted rather than mitigated: there is no backup of the key,
because a backup is a second copy of the publisher's identity, and the property
that makes the key safe is the one that makes it unrecoverable.

### DG-SIGN-1-C - what is signed

Resolved (2026-09-25): **every shipped PE** — `buchar.exe`, `bu_help.exe`, the
installer, and the uninstaller the installer generates.

A user who inspects any file sees one publisher, and reputation accrues across
all of them rather than against the installer alone. The cost is one signing
invocation per artefact, and `DG-INSTALL-1-D`'s Inno Setup generator signs the
uninstaller through its own `SignTool` directive, so the count is lower than
the artefact list suggests.

Rejected: **the installer only.** It leaves two executables unsigned on disk
after installation, which is where a security tool and a curious user both
look, and an unsigned uninstaller is an unsigned executable the user runs later
on a machine where the publisher was already trusted.

**Amended by measurement (2026-09-29, `OTHER/SIGN-1B`): the set is six.**
`bu_help.exe` left the image with `DG-INSTALL-1-I`'s reversal, and
`BUCHAR/INSTALL-2` added `buchar_direct_superlu_v1.dll`,
`buchar_direct_onemkl_v1.dll` and `libsuperlu.dll`. All three are this
project's build output and code a user runs, so the reasoning above covers them
unchanged: `buchar.exe`, the three libraries, the installer and its
uninstaller.

### DG-SIGN-1-D - the download path

Resolved (2026-09-25): **a direct download with a published SHA-256, plus a
winget manifest.**

It covers both populations — the reader who clicks a link and the one who types
an install command — and winget is the path that avoids the browser download
warning entirely, which holds whatever `DG-SIGN-1-A` resolves to. G1 established
that the two halves are one piece of work and that neither waits on the
certificate: a `winget-pkgs` installer manifest requires `InstallerSha256`, the
same hash the download page publishes, and imposes no signing requirement on an
`exe` installer. `SignatureSha256` applies to `appx` and `msix` packages, which
this project does not produce.

Rejected: **adding Scoop or Chocolatey**, which is more manifests to keep
current at every release and two more places a stale version can persist;
and **direct download only**, which leaves nothing for a user who prefers a
package manager.

### DG-SIGN-1-E - anti-malware false positives

Resolved (2026-09-25): **submit each release to Microsoft and to a multi-engine
scan before announcing it, and publish a route for a user who hits a
detection.**

A statically linked compiler that writes object files and links executables is
a plausible heuristic match, and a detection found after announcement is found
by a user. The cost is about an hour per release.

Rejected: **react when reported.** G1 removed what made it defensible. The
documented channel is the Microsoft Security Intelligence portal, submitting as
a software developer; there is no self-service publisher-reputation reset, and
Microsoft states it operates no known-list or false-positive-prevention
programme. So reacting late appeals through the same portal, with no published
turnaround and no faster lane. It does not shorten the wait; it moves the wait
to after users have met the detection.

### What these gates do not settle

Two obligations follow from them and belong to whoever owns the release
calendar rather than to any phase here.

**Renewal is now frequent enough to need tracking.** CA/Browser Forum ballot
CSC-31 cut the maximum validity of a code-signing certificate to 460 days for
certificates issued from 1 March 2026, down from 39 months. A renewal therefore
falls inside the supported life of a single release rather than once across
several, and there are credible reports of publisher reputation resetting when
a certificate is renewed. Nothing in this repository tracks that date.

**Reputation is less durable than the model assumes.** Alongside renewal
resets, publishers have seen warnings return after a CA migrated subscribers to
a new intermediate. Neither behaviour is documented and neither is one this
project can plan around, which is the concrete reason the release note states
what the signature does and stays silent about what Windows will do with it.

---

## A compiler binary can name itself and does not name its builder

Two properties a release is the first thing to test. A binary that carries the
directory it was built in is not reproducible — two worktrees produce different
bytes from one commit — and it publishes the maintainer's layout to everyone
who receives it, which a signature turns from an inconvenience into a
disclosure. A binary that carries no version and no commit cannot answer the
first question any support or audit conversation asks. `BUCLE/REPRO-1` closed
both; the gates below own the rationale and its phase log carries the
measurements.

### DG-REPRO-A - what an absolute-path scan refuses

Resolved: **the repository root and the build tree root, not every absolute
path.**

The wider rule is the one the phase was specified with, and measurement showed
it cannot pass and never could. Every binary this repository links also carries
the path where llvm-mingw itself was built, out of the prebuilt mingw-w64 CRT
and libc++abi archives — 87 occurrences in `buchar.exe`, and 69 in
`example_lexer_text.exe`, which embeds no runtime fragment at all. That second
number is the proof: those strings are the toolchain's, they arrive in anything
linked against it, and nothing short of rebuilding the toolchain removes them.
A scan of drive-rooted strings also matches compressed and relocation bytes, so
the wider rule would need a noise filter before it could state anything.

`tests/runtime/check_reproducible_paths.py` therefore answers exactly the
question this build controls: did *we* put a path in. It knows the repository
root and the build tree root, searches for both in every spelling and in both
UTF-8 and UTF-16LE, and fails on a hit.

`BUCLE/REPRO-2` kept that rule and widened what it is applied to, in three
ways that the rule itself did not change. The scan reaches `out/package/` as
well as a staged image, so a library built for a benchmark lane and never
staged is no longer unscanned. A zip is opened and its members scanned, because
a byte search over a container reports clean whatever the container holds —
measured on the shipped `.vsix`, where a string present in its
`extension/package.json` appears nowhere in the container's own bytes. And the same scan runs over
every tracked file under `--tracked`, because the disclosure has a second
route: a path typed into a document, which is how four phase logs came to carry
one.

The narrow rule survives that widening, but its *roots* had to grow, and the
reason is worth stating because it is not obvious. A binary can only carry the
root of the tree that built it. A document can carry a sibling worktree's root,
or a path under the author's profile directory that no compiler ever wrote — so
`--tracked` refuses every worktree `git worktree list` reports, the directory
holding them, and the user profile. It refuses no more than that: fifty tracked
files name a drive-rooted path and almost all of them mean it, from the
`C:\Windows\System32` a child-process test spawns to the fixed account Windows
Sandbox runs as. The wider rule fails over text for the same reason it fails
over binaries.

Those roots are read from the environment and never written into a tracked
file, since writing one down is the disclosure the checker exists to prevent.
The cost is that the answer is machine-specific — a checkout elsewhere refuses
that machine's roots and cannot see a path this one left. That is acceptable
because the scan is the author's guard at the moment of writing, which is the
only moment at which the path can still be removed cheaply. Where a file
genuinely cannot be edited — a phase log, which DT5 makes immutable, or agent
safety configuration whose subject *is* a path — it is excused by name and with
a reason, never by pattern, so that the next file to acquire one still fails.

Rejected: **any absolute path, against a recorded vendor baseline**, in the
style of `program_instruction_baseline.json`. It catches more — a hardcoded
install prefix, say — at the cost of a baseline that churns on every toolchain
upgrade and has to be read rather than re-recorded, to guard against a leak
nobody has yet produced. Rejected: **both rules at two severities**, which buys
the same coverage and hands the release gate two outcomes to interpret instead
of one. Either remains available the day a leak of the second kind appears;
neither is worth its upkeep before then.

### DG-REPRO-B - where the version comes from

Resolved: **`project(... VERSION)` stays the single hand-set source, and only
the commit is derived.**

`PROJECT_VERSION` already exists, and it is already the name
`BUCHAR/INSTALL-2` will consume for `out/install/<version>/` and the VSIX
filename. A second place to write the number would be a second place to forget
it. CMake derives the commit beside it at configure time and writes both into
one generated translation unit, which `version`/`--version` states.

Rejected: **a root `VERSION` file**, readable by a packaging script without
invoking CMake. That convenience is real but small, and it buys two files that
must agree. Rejected: **`git describe --tags`**. This repository carries no
tags, so it would decide a tagging policy as a side effect of wanting a version
string, and would still need a fallback for a tagless or `.git`-less tree.

**Amended (2026-09-28): a build number is derived beside the commit.**
`git rev-list --count HEAD` - the commits reachable from what was built - is
printed by `version` as `build <n>`. The gate's sentence stands with one word
changed: the *version* stays hand-set, and now two facts are derived rather
than one.

It is allowed because it is derived. A counter written into `CMakeLists.txt`
and bumped by a hook - which is the form the request first took - would dirty
the worktree on every commit, need a commit of its own to record the bump, and
conflict on one line at every merge. A count over the commit graph has none of
that and keeps this phase's own property exactly: two worktrees at one commit
compute the same number, so they still produce identical bytes.

What it buys is ordering. Two releases compare by a number rather than by a
hash nobody can rank without the repository, which is what a support question
actually asks. What it costs is that the number is branch-relative: it counts
from HEAD, so it is monotonic on `main` and `integration` and is
integration's count plus N on a phase branch, where two parallel branches can
collide. Counting from `main` instead was rejected - it would make a phase
build report the release line's number, which is a more misleading answer than
an ambiguous one. A release is cut from the release line, where the question
has one answer.

Rejected: **a tagless `git describe`-style ordinal**, for the reason the
original resolution gives - this repository carries no tags and a version
string should not decide a tagging policy. Rejected: **a timestamp**, which
orders builds rather than commits and breaks reproducibility outright.

**Configure time rather than build time** is the part of this worth
remembering. A build-time stamp would relink every CLI on every build to re-read
one string, and it would still be wrong for the case that matters: a commit is
normally made *after* the build that produced it, so a binary names its parent
commit either way. The rule that follows is a release-procedure rule, not a
code one — re-run `cmake --preset ...` before a release build, and the recorded
commit is the one being released.

## A name a user wrote is not a name the linker may resolve

A program module owns exactly one runtime (P5), so it carries every symbol its
fragments and IRBuilder bodies reference beside everything the program declared.
Until `BUCHAR/1-42` a top-level declaration reached both BIR and the native
symbol table under its source spelling, which put the user's namespace and the C
runtime's into one table. Every language had the defect, because the naming was
core's: `var pow: int = 2 ^ 3;` in BUCHAR and `var printf: integer;` in PASCALLI
both produced an accepted compile and a program that segfaulted.

The phase's own subject was the second of those spellings. What made it worth a
general answer is that the failure is **silent at every gate a compiler has**.
Under opaque pointers a call through a `ptr` is well-formed IR, so a module
holding `call double @pow(double 2.0, double 3.0)` against `@pow = global i64 0`
passes both the BIR and the LLVM verifier; `bucle compile` exits 0 and writes
the binary. The three observed outcomes — a segfault, a silently wrong program,
and an internal diagnostic naming `main` — differ only in which symbol was hit.

BUCHAR had already answered a narrower form of this question. `BUCHAR/3-9` gave
every module export a length-prefixed, injective link name so two valid
qualified imports could not collide in the linker, and `BUCHAR/7-4`'s F2
restated that the length prefixes, not the absence of dots from identifiers,
are what carry injectivity. That reasoning stopped at *export against program
declaration* and never asked what a program declaration collides with when the
whole runtime is in the module beside it.

### DG-1-42-A - where the link identity is established

Resolved: **in core, for every language at once.**

The alternative of refusing the collision in semantics was rejected for what it
would hand the user. The names a program module may contain are core's
implementation detail — 63 come from the runtime fragment headers alone,
including `pow sin cos exp log round floor free malloc remove send recv bind
listen accept socket rand` — and that set grows with every fragment added. A
reserved list over it would refuse `var log`, `var send`, `var round` and
`var free`, and would retroactively invalidate a working program each time a
fragment arrived. It also cannot be scoped to the names a program actually
reaches without making acceptance flow-dependent: adding a call elsewhere in the
file would refuse a declaration that compiled before.

Fixing it in BUCHAR alone was rejected because the naming is not BUCHAR's.
PASCALLI reproduces the fault from core's own generic lowering, and its
case-insensitive identifiers widen the surface rather than narrow it — `Strlen`,
`STRLEN` and `strlen` fold to one canonical spelling, and
`character_scalar_leaves` has carried an `IsDigit` that canonicalizes onto CRT
`isdigit` since long before this phase. BUBAS is unaffected, and by accident
rather than by design: its variables are allocas and its functions already carry
a `bubas_fn_` prefix.

Detecting the collision in the backend and renaming or refusing there was
rejected twice over. It has no source location, it arrives after semantics
accepted the program, and it is flow-dependent in the same way the reserved list
is.

### DG-1-42-B - which layer mints it

Resolved: **lowering, where the repository already mints link names.**

There are two layers at which a bare source name merges with a runtime one, and
only the earlier choice closes both. In LLVM, a global variable and a runtime
declaration of one spelling become one symbol. In BIR, *before the backend runs
at all*, a find-or-create by name merges a user routine with a bodiless runtime
stub into a single `bir::Function`: `def write_newline() -> int: return 7;` made
core's newline writer a function that returns 7 and writes nothing, and a
PASCALLI `function Strlen` beside a fixed string produced `runtime error 8`.

A backend-side transform cannot separate those two — by then they are one
entity — so it would have fixed the reported case and left its twin. Minting the
name in lowering closes both, and costs less code: no BIR contract field and no
change to `bir_to_llvm.cpp`, because outside lowering a BIR entity's name is only
printed and quoted in diagnostics. `impl_source_link_name` is language-neutral
(LA1): it encodes no language's naming policy, only the requirement that a source
name not be spelled as a runtime one. A lowering that has already made a name
injective — a BUCHAR module export — does not pass it through a second time.

The price paid knowingly is readability. A BIR dump and an LLVM module now name
a user's `trig` as `__bucle.src.4.trig`, and 20 BUCHAR deep goldens moved to say
so. That was accepted because the alternative spends the same readability on a
repair that is half as large.

## A backend that cannot see a declaration must still not invent its shape

`Op::FnAddr` takes the address of a function by name. When the name is one the
BIR module carries, the address is that function's; when it is not - a runtime
fragment's symbol, an imported unit's subprogram - the backend declares it and
the linker resolves it, exactly as `Op::GlobalAddr` does for a global whose
definition lives in another module.

Until `BUCLE/LOWER-1` the two siblings disagreed about where the shape of that
declaration comes from. `GlobalAddr` read its pointee from the instruction's own
type. `FnAddr` computed the same thing, discarded it on the next line, and
declared `void()`:

```cpp
llvm::Type* ptrTy = I.ty ? lowerType(I.ty, C) : llvm::PointerType::get(C, 0);
(void)ptrTy;
```

A `void()` declaration is adequate for a name only ever handed on as an opaque
pointer, and under opaque pointers nothing in LLVM objects to it. It is wrong for
a name anything later *inspects*. BUCHAR's `defineElemWitnessPtr` fills the body
of a witness the collection fragment declares, reads two arguments off it, and
found a function with none: `bucle compile` died with SIGSEGV before writing
anything, and a compiler that segfaults tells the author nothing about which of
twenty-two `fn_addr` sites did it.

The workaround was for every caller to declare the name itself first, which
`assoc_elem_desc` did under nine lines of comment explaining why. That is a
convention no mechanism held, on a core op all three languages reach.

### BUCLE/LOWER-1 - what an undeclared `Op::FnAddr` means

Resolved: **an external reference, declared with the signature the instruction
already carries.**

The premise that made this look like a design question was that the backend
cannot know the signature. It always could. `bir::Builder::fn_addr(name,
fnPtrTy)` takes a pointer to the function type, `bir_type` returns exactly that
for a sem `Function` or `Procedure`, and all twenty-two producers in core and in
BUCHAR build it that way. The type was in `I.ty->params[0]` at every call - the
same slot `GlobalAddr` reads eleven lines below.

Refusing an undeclared `FnAddr` in the backend was rejected for the reason SG1
gives generally: `bir_to_llvm.cpp` translates BIR and holds no source location,
so its refusal can name an instruction index and no program text. The case it
would have to refuse is also legitimate - a fragment's symbol is *supposed* to be
undeclared here - so refusing would have made the declare-first crutch permanent
rather than removable. The defect it was proposed against is already refused
where a diagnostic can be positioned: three `set_lower_error` sites
(`BUCLE/CALLBIND-1`) reject taking the address of a subprogram lowering never
declared.

Hardening each definer against a zero-argument function was rejected as treating
the symptom. It repairs the one crash shape observed and leaves the class - a
wrong-signature declaration still miscompiles whatever *calls* it - and the guard
would have to be repeated in five BUCHAR definers and in every one a future
language writes.

The shape the inference depends on is checked rather than trusted. The BIR
verifier rejects an `FnAddr` whose type is not a pointer to a function type,
naming the callee, so a producer that passed a bare function type is refused at
the layer that can still say which instruction did it instead of reaching the
emitter's last-resort `void()`. That last resort stays, because a verifier the
caller bypassed is not a reason to dereference nothing.

`assoc_elem_desc`'s pre-declaration is removed in the same change, which is what
gives the new path coverage: `t957_assoc_contract` compiles an `assoc` with a
string element, so ordinary BUCHAR source now reaches the fallback that used to
be unreachable by construction. The emitted module is unchanged in content - the
witness definition's position in it moved, and nothing else.

## Two maps answer one question, so one statement connects them

`LoweringContext` records where a symbol lives twice. `slots` maps a symbol to
the address of its storage, which every read, write and GEP goes through.
`symToGlobal` maps a symbol to a named BIR global, which is where that storage
actually is for a module-level declaration or a cross-module import. Connecting
them is one step - the global's address, at the pointer type the global's own
type gives - and it is the step that decides what a global-backed slot *is*.

That step lived inside core's `ensure_slot`, which is reached only from an
identifier lowering. A language needing a base pointer for a spelling that
lowers no identifier therefore could not call it, and BUCHAR restated it twice:
`GlobalValueLowerer` priming a program's own top-level global at its declaration,
and `impl_buchar_lower_resolved_subscript` priming an imported one under a
qualified subscript (`BUCHAR/1-44`). Both were correct; neither was checked
against core.

### BUCLE/LOWER-2 - who owns materialising a symbol's slot

Resolved: **a generic core entry point, `impl_materialize_global_slot`, that
`ensure_slot` and the languages both call.**

The deciding fact is that the restatement was not one copy but a copy and a
*variant*: the subscript site reproduced core's global branch exactly, while the
declaration site needed the same address hoisted into the entry block, because it
primes a slot where the global is declared and some uses are already emitted. A
shared entry point covers both with one parameter and keeps the hoist decision at
the call site, where the reason for it is visible. Leaving them restated would
have left one concept stated three times, with the two language copies free to
diverge from core and from each other.

Exposing it widens no boundary that was not already open. `lower_ops.hpp` is the
export surface core already offers the language trees - roughly sixty `impl_*`
entry points, of which `impl_source_link_name` is the precedent for a helper a
language calls rather than an op the generator dispatches - and the function names
no language and reads nothing but the generic context, so LA1 is satisfied by
construction rather than by review.

Giving `LoweringContext` a member instead was rejected, although it describes the
thing better: what is being maintained *is* an invariant between two of the
context's own fields. The context is a data holder whose only members are two
pure reads, and a member that emits BIR instructions would be new in kind for
that type - it would move an emission decision out of the one file that owns
lowering decisions, to buy a cleaner noun for six lines.

Declining the phase was a real option and is what `BUCHAR/1-44` shipped, on the
grounds that `t1152` detects the drift by asserting a qualified and an
unqualified spelling of one export against each other. It was rejected because
that detector covers one of the two sites: a core change reaching the declaration
site is caught by nothing designed for it. Both sites are now proven to reach
core rather than assumed to - disabling the hoisted branch alone fails
`t523`, `t524` and `t634`, and removing the subscript call alone fails `t1152`.

The third apparent restatement is not one. PASCALLI's `ensure_symbol_slot` in
`bir_lowerer.cpp` allocates a scalar and never consults `symToGlobal`, and
`BirLowererVisitor` is constructed nowhere: the live PASCALLI entry is
`generated_lower_entry_checked`. It is a legacy reference implementation, and
removing it is not this phase's to do.

## Signedness is a language's promise, and core keeps it only when told

`BUCHAR/1-52` found a `uint64` at or above 2^63 printing, dividing, ordering
and converting to `float` as the negative `int64` with the same bits. Core
lowering asked one question of every integer - is it an integer - and answered
with signed instructions. BIR already had `UDiv`, `URem` and the unsigned
predicates; nothing chose them.

### DG-1-52-B - who decides that an integer operation is unsigned

Resolved: **core logic, switched on by the language.** `unsignedIntegers` at
the top of a lowering contract says that a 64-bit integer kind
`isUnsignedIntKind` names is read as unsigned. With it set, core divides, takes
remainders, orders, converts to `f64`, prints and stringifies such a value
unsigned, and an integer operation is unsigned when either operand is: the
other operand is then no wider, so this is C's conversion, and it is the one
BUCHAR's join already states (`uint64 + int` is a `uint64`). A narrower unsigned
value is zero-extended into 64 bits and exact under the signed instructions, so
only the wide one decides. The dynamic interpreter and the generated engine
copy the setting onto `LoweringContext::unsignedIntegers`, and the generator
emits it only when it is set.

Rejected: **always on, keyed on the kind alone.** PASCALLI's `byte`, `word` and
`longword` share BUCHAR's kinds and, by `BUCHAR/1-13`'s choice, its 64-bit
representation, without promising its range. The kind alone would read a
wrapped PASCALLI negative as a huge number and turn `b < i` with `i = -1` from
false to true - a changed answer, not a changed instruction. Rejected: **both
operands unsigned.** It keeps PASCALLI still, but leaves BUCHAR's `n > i` for a
`uint64` `n` and an `int` `i` signed, contradicting the language's own join.
Rejected: **BUCHAR Tier C.** It copies a generic op into a language (LA2).

What settles it is that the representation is shared and the promise is not.
The promise is the language's to make, so it is stated once, in the language's
contract, and the logic that honours it stays generic.

### DG-1-52-C - who writes an unsigned 64-bit value

Resolved: **BUCLE, Tier A.** `bucle_print_u64` and `bucle_string_from_u64` live
in the BUCLE string fragment beside `bucle_fixed_string_print`; the second
builds the language's own ARC string through the `bucle_string_arc_from_bytes`
adapter. Core names them directly, so a language that sets `unsignedIntegers`
supplies no writer of its own. Rejected: **Tier-B keys** (`PrintU64`,
`CastStrU64`) naming language wrappers over the same doors - the scalar-writer
pattern, but a second vocabulary for a spelling no language decides
differently.

### DG-1-66-A - who chooses an unsigned `min` or `max`

`BUCHAR/1-66` found integer `min` and `max` still calling the language's
`MinInt`/`MaxInt`, which compare `int64_t`, so `max(2^63, 2^62)` was `2^62`.

Resolved: **core, inline, on the unsigned arm only.** When either operand is
`impl_is_unsigned_wide`, core chooses the answer itself in a hoisted slot and
two branches - a negative signed operand first, then an unsigned compare - and
the signed arm still calls `MinInt`/`MaxInt`, so its BIR is unchanged.
Rejected: **Tier-B twins** (`MinUInt` naming `buchar_min_u64`), for
DG-1-52-C's reason - a second vocabulary for a choice no language makes
differently. Rejected: **realizing BIR's declared `Op::Select`** in the builder
and `bir_to_llvm` - new shared BIR surface for one builtin, when the
slot-and-branch form `and` and `or` already use becomes a `select` under
mem2reg.

### DG-1-60-F - where a shift's meaning is decided

`BUCHAR/1-60` gave BUCHAR shifts. Core already lowered PASCALLI's `shl` and
`shr` to a bare LLVM `shl` and `lshr`, which make a count outside 0..63 poison:
`1 shl 64` printed whatever x86 happened to leave.

Resolved: **core owns the count rule in every language, and a language states
only the signedness of `shr`.** A negative count traps through
`bucle_arith_negative_shift`, and is a compile error where the source states
it, beside the zero-divisor check; a count of 64 or more saturates. A narrow
result is reduced to its type's width. Core shifts a signed value right
arithmetically; `logicalShiftRight` in a lowering contract makes it logical,
and PASCALLI sets it, because Pascal's `shr` is. Rejected: **Tier-B flags for
the count rule too**, which would let a language keep poison by configuration.
Rejected: **a BUCHAR Tier-C op**, a copy of a generic op (LA2) that leaves
PASCALLI's shifts undefined.

The count rule is not a language's to vary for the reason a zero divisor is
not: no language that lowers through BUCLE has undefined behaviour, so none
can want the poison. Which way `shr` fills is a promise the language makes, as
DG-1-52-B's signedness is, and it is stated once, in its contract.

## A diagnostic code names a rule, and the language owns it

`BUCLE/DIAG-CODE-1` gave a semantic diagnostic an optional stable code, so a
message can name the page that explains it, as `rustc`'s `E0308` does. The
measurement and the phases are in
`docs/references/phases/bucle-diag-code.md`. Core carries the code and prints
it; every code belongs to a language and is listed in
`languages/<lang>/diagnostics/<lang>_diagnostics.json`, which
`tests/diagnostics/check_diagnostic_codes.py` holds equal to the call sites.
`BUCHAR/8-2` coded every BUCHAR semantic diagnostic a case reaches, under
DG-DIAG-CODE-C.

### DG-DIAG-CODE-A - the printed form

Resolved: **`path:line:col: error[B0001]: message`, printed only where a code
is assigned.** An uncoded diagnostic prints exactly as before, so the mechanism
moved no golden but the one its proof coded. The three editor matchers and the
snippet renderer accept both forms, each with a fixture.
Rejected: **`error: [B0001] message`**, which every matcher already accepted
but which puts the code inside the message an editor shows. Rejected: **no
printed code**, registry and pages only, which costs nothing and leaves the
reader no way from the message to its page.

### DG-DIAG-CODE-B - numbering

Resolved: **one capital letter per language and a four-digit number, issued in
sequence and never reused** - `B0001` onward for BUCHAR. A retired code stays
listed with status `retired`, and the checker refuses it at a call site. A
check that moves between passes keeps its code. Rejected: **ranges by
subject** (`B2xxx` types, `B3xxx` dimensions), readable until a range fills,
and misleading once a check moves layer.

### DG-DIAG-CODE-D - messages core emits

Resolved: **a core call site passes a neutral key, and each language maps it
to its own code**, as a Tier-B op takes its runtime names from `lower.json`.
`helpers::addKeyedDiagnostic` records the key; a language registers each pair
with `registerDiagnosticKeyCode` and lists the key as its code's `core_key`;
the printer resolves it under the language being compiled. Core never holds a
code (LA1), and each language words its own page. Rejected: **a core range,
`C0001` onward**, one page shared by languages that word the rule differently.
Rejected: **core messages left uncoded**, which leaves a language unable to
document a rule it enforces through core.

### DG-DIAG-CODE-C - granularity

Resolved: **one code per rule the user broke**, as `E0308` covers every
mismatched type. Every message template that reports one rule takes that rule's
code, at every call site that reports it, so `B0056` is every wrong argument
count and `B0049` every write to an immutable binding. A message that wraps a
reason - `'@solve' cannot solve this: <why>` - takes the code of the rule the
outer template states. Where one call site reports several rules, the code is
chosen where the message is, never at the site that relays it. A rule splits
only where its repairs differ: writing an immutable parameter (`B0050`, declare
it `ref` or `own`) is not writing an immutable binding (`B0049`, declare it
`var`), and a private module name (`B0064`) is not an unknown one (`B0063`).
`8-2` issued 108 codes this way, `B0002` to `B0109`.
Rejected: **one code per message template**, close to 400 codes for the 387
call sites `8-2` reached, most of whose pages would be one sentence. It would also have had to
carry a code through every reason a relaying site appends. And it fails the way
B1 cannot repair: merging two template codes leaves a retired number behind for
good, while a rule's code can always be split later by issuing a new one.

## A core message spells a type in the language's words

A message written by a core semantic op is read by a program's author, who
knows the type by its source spelling, not by `Type::name`, the core's key
(`list<int>`, `dynarray<float>[3]`). `BUCLE/TYPE-SPELL-1` resolved how core
reaches that spelling without learning it.

Resolved: **a language registers a type speller, and core consults it.**
`registerTypeSpeller(language, fn)` in `include/bucle/compiler/sem/type_spelling.hpp`
records it; `spellType(sem, type)` applies the one registered for
`sem.languageKey`, which both modes set, and answers the key for a language
that registers none. The spelling stays the language's (LA1); core holds the
seam and one call per quoted type. The rule a message reports stays written
once, in the core op, so a code `BUCHAR/8-2` assigns to it reaches the core
site through its neutral key (DG-DIAG-CODE-D). Rejected: **the language
reporting such arguments before the core check**, which copies the core's
compatibility rule - string-like arguments, the widening lattice, tagged-union
boxing, function arguments - into the language, where a drift reports a
mismatch twice or not at all. Rejected: **spelling at print time**, the way a
diagnostic code is resolved, which needs this same registry and also makes a
`SemDiagnostic` carry `Type` pointers whose lifetime must outlast the pass.

## A compiler's standard output belongs to what the user asked for

Every BUCLE CLI printed a two-line banner - the product line and the copyright
line - to standard output before dispatching any command. `buchar run` wrapped
the program's own output in it, `buchar fmt main.bu > tidy.bu` wrote a file
that did not parse, `--version` could not keep its promise that the first line
is the one to parse, and the harness, the `fmt` tests and 763 goldens carried
the banner, including its copyright year. `CLI/BANNER-1` resolved where it
goes, who prints it, and how it is spelt.

### DG-BANNER-1-A - when the banner prints

Resolved: **only by `version`/`--version`, and above the usage screen a bare
invocation prints.** Every other command writes nothing of its own to standard
output but what was asked for. `version` keeps its first line - product and
version - and states the banner below the version block, beside the licence
pointer. A bare invocation prints the banner above the usage text, on the
stream the usage text already used.

This is the convention of gcc, clang, rustc and go, and it is the GNU Coding
Standards' rule: `--version` states the name, the version, the origin and the
legal status - the copyright line included - on standard output, and a normal
run states none of it. Python moved `--version` to standard output in 3.4, and
javac followed for `--version`, for the reason this gate does: a script reads
it. The tools that print a logo on every run - MSVC `cl`, `csc`, `dcc32`, Free
Pascal - each carry a switch to suppress it, and every build system passes it.

Rejected: **standard error on every command**, the option the phase was filed
recommending. It cleans the pipe but keeps the copyright year in every error
golden, so the corpus moves every January, and it gives a successful compile a
stderr line that Windows PowerShell 5.1 turns into a terminating
`NativeCommandError` under `$ErrorActionPreference = 'Stop'` with `2>&1` -
which is how `buchar_sandbox_gate.ps1` calls the compiler. FFmpeg's MSVC detection
shows the other cost: `cl` writes its version to stderr and its usage to
stdout, and the two interleave. Rejected: **standard output except for `run`
and `fmt`**, which mends the two reported symptoms and leaves the commands
disagreeing with one another. Rejected: **standard error with a `--nologo`
switch**, the MSVC model, which keeps a banner nobody's automation reads at the
price of a flag every caller must remember.

### DG-BANNER-1-B - who prints it

Resolved: **one core function beside `version`, which every CLI calls with its
own product line.** `bucle::cli::write_banner` in
`include/bucle/cli/cmd/version_command.hpp` writes the two lines;
`make_version_command` takes the product line with the product name. The
fused CLI passes its own; `src/gen/templates/tools/main.tpl` passes
`<Language> - <manifest acronym>` into each cut CLI, so core names no language
(LA1). It follows `licence` (`OTHER/LICENCE-5`) and `version`
(`BUCLE/REPRO-1`): a statement every binary makes is written once, so two
binaries from one build cannot state it differently - the drift
`OTHER/LICENCE-4` found between the handwritten main and the template.
Rejected: **two hand-synchronised copies**, which is the arrangement that
drifted.

### DG-BANNER-1-C - the tagline is ASCII

Resolved: **every product tagline spells its apostrophe as ASCII `'`.** The
BUBAS and PASCALLI `acronym` in `manifest.json` used U+2019, which a Windows
console in its OEM code page prints as `BUBASâ€™s`, and which the file banners
generated from it, and the handwritten banners copied from those, carried
into 180 files. BUCHAR and BUCLE already used ASCII. The manifests are the
canonical input, so they changed and their products were regenerated; the
handwritten banners changed with them, so the tree spells each tagline once.
Typographic apostrophes in ordinary comments are prose and are not a tagline.

## A grammar is enough to see its tree

A teacher who writes a `.bg` grammar for a classroom language has no
language provider, so `bucle parse` can syntax-check that language's programs
but never build a tree: the AST factory knows only node types a provider
registered as compiled C++ classes. The `CLI/BUCLE-LAB` campaign builds a small
tool that closes this gap, for the *For teachers* section of `buchar-lang.org`.
It was scheduled on 2026-10-30, and its phases and their open gates are in
`docs/references/phases/cli-bucle-lab.md`.

### DG-BUCLE-LAB-A - the tool's name

Resolved: **`bulab`**, the BUCLE grammar lab. The name says that the tool is for
experimenting, which leaves room for what the campaign adds after parsing: views
of the tree, a schema check, and the grammar's FIRST sets.

Amended (2026-11-03, `CLI/BUCLE-LAB-6`, at the maintainer's request): **the tool
is `bglab`, the BUCLE Grammar Lab.** The rename followed `BUCLE/GRAMMAR-EXT-1`,
which made `.bg` the grammar file extension, so the tool's name now begins with
the extension of the files it reads. It is just as short, and it keeps *lab*.
The tree JSON format became `bglab-tree/1`. The installer AppId stayed the same,
so an installed `bulab` upgrades in place. Closed phase logs keep `bulab` as
history.

Rejected: **`bup`**, the shortest, because it is the name of an established
backup tool built on Git's packfile format, packaged by Debian and openSUSE;
**`buparse`**, which says exactly what the first phase does and nothing about
the rest; **`bugram`**, which puts the grammar first but reads as a word of its
own; and **`buclemini`** and **`buparser`**, which name the tool's relation to
`bucle` rather than its use.

### DG-BUCLE-LAB-B - how a grammar without a provider builds a tree

Resolved: **schema-free generic nodes now, an optional schema later.** The
grammar is the only input: the tool collects every node type and field name the
grammar's assembler snippets use and registers each type as a generic node, so
`CREATE RA LetStatementASTNode` works with no file beside the grammar. A later
phase adds an optional schema that checks node types, fields and the
scalar-or-child role of each. The generic node is language-independent, so it
may live in core under LA1; its registration is the tool's opt-in, and `bucle
parse` keeps refusing an unregistered type.

Rejected: **a schema required from the start**, which catches a misspelt field
but makes a student write a second file before seeing any tree; **schema-free
only**, which never teaches that an AST has a contract; and **the three built-in
languages only**, which links their AST nodes without LLVM but gives a
teacher's own grammar no tree, the one thing the tool is for.

### DG-BUCLE-LAB-C - what the tree looks like, and how the work is cut

Resolved: **all four views, in four phases, each a step up in what a teacher can
do.** A box-drawn text tree and a versioned JSON form come first, because every
later view is a rendering of the same model and the JSON is what tests and the
editor read. Graphviz DOT, Mermaid and a self-contained HTML/SVG viewer with a
built-in tidy-tree layout follow, together with distribution and the teaching
material, because a picture is what the site shows. A live tree beside the
grammar in VS Code is third. The schema check and a FIRST-set report close the
campaign. The maintainer asked for few phases with a real step each, rather than
one phase per view.

Rejected: **one phase per view**, which multiplies branches and logs for steps
that share one model and one test runner; and **one phase in stages**, which
leaves the tool unreleasable to teachers until the last stage closes.

### DG-BUCLE-LAB-1-A - where a grammar's lexer settings come from

Without a manifest the interpreting lexer had no string and no comment
delimiters at all, so a teacher's grammar using `@` could never match.

Resolved (2026-10-30): **`#lexer` directive lines in the grammar, handled by the
lexer, overriding the manifest everywhere.** The maintainer proposed the
directive form so that the grammar parser, which "works and is precious", is not
touched. Each line is `#lexer <key> <JSON value>` in the vocabulary of a
manifest's `generator.lexer.spec`, plus `delimiter`, which adds one element of
`delimiters`. The lexer captures a directive its owner registered - its whole
line, raw - instead of tokenising it, as it already swallows `#include`; the
grammar parser registers `lexer`, so its rules never see the lines, and a
program-source lexer, which registers nothing, behaves as before. One function,
`apply_lexer_directives`, merges the lines over the manifest's specification in
every reader - `bucle gen` and the dynamic `lex`, `parse` and `compile` - and in
`bglab` over its C-like defaults, so the generated and the interpreting lexers
see one specification. A key the lines state wins; delimiter lines replace the
delimiter list as a whole; an unknown key, a wrong type or a key stated twice is
refused at its line.

Rejected: **a clause-list header** (`lexer ignore case, string '"' to '"' ...;`),
which reads well but changes the grammar language and its parser; **built-in
defaults or flags only**, which leave a Pascal- or BASIC-like toy language
without its own comments or case rule, or state in a second spelling what the
manifests already say; **a lexer INI**, whose numbered sections and numeric
token ids are heavy for a student; and **the header only where no manifest
exists**, which keeps one authority per run but was not the maintainer's choice:
an override that every reader applies identically keeps parity as well, and is
the step towards a grammar that states its own lexer.

### DG-BUCLE-LAB-1-B - where `bglab` sits in the policy

Resolved (2026-10-30): **a *Tool kinds* subsection in `AGENTS.md` and its two
mirrors**, naming the fused CLI, the language cut CLIs and the grammar workbench
with what each may link and expose. `bglab` compiles nothing, so P1-P6 do not
reach it; giving it a provider, a semantic pass or LLVM is a gate.

Rejected: **one sentence beside the cut-CLI rule**, shorter but easy to read past;
and **no policy change**, which leaves "`bucle` alone exposes both modes"
literally true while inviting a future agent to read `bglab` as a breach of it.

### DG-BUCLE-LAB-1-C - the command surface and the JSON contract

Resolved (2026-10-30): **subcommands and one view flag.** `bglab check
<grammar>`, `bglab parse <grammar> <source>... [--tree text|json] [--flatten]
[-o <file>]`, `bglab version`, with `bucle parse`'s exit codes (2 usage, 3
grammar, 4 source). It is `bucle`'s own shape and tree-sitter's (`generate`,
`parse`); a view is a value of `--tree`, so `CLI/BUCLE-LAB-2` adds `dot`,
`mermaid`, `svg` and `html` without new flags. The JSON document is
`{"format": "bglab-tree/1", "source", "root"}`; a node is `type`, `fields` in set
order, and `token`, `line`, `column` when it was created on a token, with
`lexeme` only when it carries the token's text.

Rejected: **flags only**, as `antlr4-parse G.g4 rule -tree input` does, which
leaves no room for `check`; and **one flag per format**, as `tree-sitter parse`
spends `--xml`, `--cst` and `--dot`, which makes formats mutually exclusive
flags and adds one with every view.

### DG-BUCLE-LAB-1-D - what `bglab` says about itself

The shared `version` and `licence` commands were compiled into the LLVM-linked
engines library, and their text is a compiler's: `version` states an LLVM
version and points at `licence`, which says the executable contains LLVM and
LLD.

Resolved (2026-10-30): **the shared `version` now, `licence` with
`CLI/BUCLE-LAB-2`.** `version` and the build facts moved into `bucle_cli_version`,
an LLVM-free library the engines link publicly, and `make_version_command` took a
`VersionScope`: `Compiler`, the default and byte-identical to before, or `Tool`,
which states no LLVM line and no `licence` pointer. `licence` waits because its
text is a legal statement about a redistributed binary, which depends on how
`bglab` is distributed and is the maintainer's to review.

Rejected: **both now**, which writes legal text before distribution is decided;
and **a `bglab`-local version block**, the two-copies arrangement
`DG-BANNER-1-B` rejected because it drifted.

### DG-BUCLE-LAB-2-A - how `bglab` reaches a teacher

`bglab.exe` is 2.6 MB and imports only `KERNEL32` and the Universal C Runtime,
so it is a product of one file. The BUCHAR image carries LLVM, a sysroot and a
standard library; a teacher who wants to watch a grammar work has no use for
them.

Resolved (2026-10-30): **three channels from one set of components** - `bglab`
in the BUCHAR installer and portable zip, and a `bglab`-only signed zip and
Inno Setup installer of its own. The maintainer asked for the third channel
beyond the two the gate offered. `CLI/BUCLE-LAB-2` adds the components to
`tests/packaging/install_set.py`, so the BUCHAR image carries them; a new phase,
`CLI/BUCLE-LAB-5`, produces the standalone product from the same components,
because it roughly doubles the release-path work - four artefacts in
`release.py`, their signature records, a sandbox install of a second installer.

The standalone product comes from **one CPack configuration with a product
switch**: `cpack --config CPackConfig.cmake -D CPACK_BUCHAR_PRODUCT=bglab`,
with `cpack_project_config.cmake` - already CPack's per-generator hook - setting
the name, AppId, component list and installer extras for that product. The
installer compiler and the signing step stay stated once, and one run yields
both the zip and the installer.

Rejected: **the installer only**, which makes a teacher install a compiler to
get a grammar tool; **the zip only**, which leaves a BUCHAR user without the
tool the documentation they installed describes; **a second configure-time
CPack configuration**, which restates the installer compiler and signing
settings that DG-BANNER-1-B's two-copies argument says will drift; and **a
hand-written `bglab` Inno Setup script**, which contradicts DG-INSTALL-1-D's
reason for CPack - that the installer reads the components rather than a
second list of files.

Amended (2026-11-01, `CLI/BUCLE-LAB-5`): **two products, two images, no
`bglab` in the BUCHAR installer.** The maintainer withdrew the first channel:
a compiler for physicists and a grammar workbench for teachers serve different
readers, and neither installer should carry the other's tool. The BUCHAR image
loses the `bglab` and `bglab_starters` components; the `bglab` image carries
them with its own guide and notices. The rest stands - one build, one CPack
configuration switched by `CPACK_BUCHAR_PRODUCT`, the installer compiler and
signing stated once, and a zip and an Inno Setup installer per product. How the
products separate is DG-BUCLE-LAB-5-A; how the site receives the second one is
DG-BUCLE-LAB-5-B. The rejected **zip only** option's objection, a BUCHAR user
without a tool their documentation describes, no longer applies: the BUCHAR
documentation no longer describes `bglab`.

### DG-BUCLE-LAB-2-B - where the teaching material lives

Resolved (2026-10-30): **the starter grammars in `examples/bglab/`, the guide
in `docs/howto/`.** Each starter is a directory holding a grammar, a source and
a `results/` folder with what `bglab` drew from them, exactly the shape of a
BUCHAR example. Its results are CC-BY-4.0 under DG-LICENCE-I's reasoning: a
tree picture is copied into a slide or a handout away from its directory. A
checker compares `results/` with what the current `bglab` draws, so a figure
never shows a tree the tool no longer builds. The guide is a page of the
shipped corpus and the starters a component of the image, because DG-BUCLE-LAB-2-A
puts `bglab` in the BUCHAR installer, and a tool shipped without its guide is
the capability nobody can reach that DG-INSTALL-1-E refused.

Rejected: **one teaching folder under `docs/`**, which gives a tree picture a
second licence rule beside the examples' own; and **the harness cases as the
starters**, which costs nothing new but makes the site cite test fixtures and
lets a test change move teaching material.

Amended (2026-11-03, `DOCS/BGLAB-1`): the guide is one page of a set rendered
from masters, every starter has a page of its own, and the pages' fragments
come from `doc_` cases written to be shown (DG-BGLAB-1-A, -B). The starters
stay the teaching material; a `doc_` case is a fragment's proof, not a
starter.

### DG-BUCLE-LAB-3-A - how the editor finds `bglab`, and which source goes with a grammar

Resolved (2026-10-31): **the `bglab.path` setting, then `PATH`, then the BUCHAR
installation; a `// bglab-sample: <file>` comment in the grammar, else a
remembered pick.** The search order is the BUCHAR extension's for
`buchar.exe`, ending at `%LOCALAPPDATA%\Programs\Buchar\bglab.exe`, where
DG-BUCLE-LAB-2-A's installer puts the tool; `CLI/BUCLE-LAB-5` adds its own
installation directory to the list. The comment is an ordinary grammar
comment, so neither the grammar language nor its parser changes, and the
pairing travels with a starter or a handout to every student who opens it. A
grammar without one asks once with a file picker, the answer is remembered for
the workspace, and *Choose Sample Source* changes it.

Rejected: **the setting and `PATH` only**, which leaves a student with a fresh
installation and no `PATH` entry to find the setting first; **the setting
only**, the same, always; **a pick only**, which keeps the grammar text
untouched but lets no pairing travel with it; **a settings map of grammar
globs to sources**, shareable through `.vscode/` but heavy for a student; and
**an `input.txt` beside the grammar as a fallback**, the starters' own
convention, which picks a source silently for a grammar whose author never
named one.

### DG-BUCLE-LAB-3-B - who draws the tree in the editor

Resolved (2026-10-31): **the webview hosts `bglab --tree html`, and the page
states each source token's position.** Every `#t<k>` span of the page's source
pane carries `data-line`, `data-col`, `data-end-line` and `data-end-col`, in
`bglab`'s own 1-based byte columns, the end one past the token's last byte. The
extension adds a content-security policy and a bridge script to the page; on a
node click the bridge reads the node's `data-first` and `data-last` tokens and
sends their positions, and the extension selects that range in the source
editor. The layout and the span rule therefore stay in one implementation, and
the reveal never counts characters through markup.

Rejected: **the page as it was, with offsets counted by the bridge** from the
text of the spans before `#t<first>`, which needs no change to `bglab` but
makes the reveal depend on the page's markup and on how a browser decodes it;
and **a webview renderer over `--tree json`**, more interactive across saves,
which writes the tidy-tree layout and the span rule a second time in
JavaScript, and still could not reveal a span, because `bglab-tree/1` records
where a node's token starts and never where any token ends.

### DG-BUCLE-LAB-4-A - the schema `--ast` reads

Resolved (2026-10-31): **a language's AST JSON, read through a documented
subset.** `bglab` reads `batches[].nodes[].name` and each node's
`fields[].name` and `.kind` (`scalar` or `child`), and ignores every other key,
so a shipped `languages/<lang>/ast/<lang>_ast.json` is a schema unchanged and
the smallest schema a student writes is `{"batches":[{"nodes":[...]}]}`. A
field's `type` is not checked, because a generic node holds text, and a
declared field a tree never sets is no mismatch, because the format cannot say
a field is required.

Rejected: **the AST JSON with every key required**, which makes a student
write the C++ namespace, visitor and registration names the generator needs;
and **a `bglab`-native schema format**, the shortest to write, which still
needs the AST JSON reader for its acceptance case and so states one contract
in two formats that can drift.

### DG-BUCLE-LAB-4-B - the reach of the grammar report

Resolved (2026-10-31): **FIRST and FOLLOW at every fork.** A fork is every node
of the grammar graph with an alternative - a choice between a rule's
alternatives, and the way into, around or out of a bracket. A branch that can
be empty begins with FOLLOW of its rule, which is the full LL(1) condition and
shows the dangling `else` that FIRST sets alone call LL(1). FOLLOW is computed
in core, beside the FIRST solver both parsers share
(`compute_follow_sets` in `predict_dispatch`), and only `bglab check --sets`
calls it: neither parser reads it and the `predict` check is unchanged, so
`bucle` behaves as before and the generator has nothing to emit. The maintainer
made that the condition: a report that changed what `bucle.exe` does would
have had to reach both parsers through the generator.

Rejected: **FIRST at `predict` forks only**, exactly what the parser enforces,
which reports nothing for the shipped grammars and four of the five starters,
since none of them has a `predict` fork; **FIRST at every fork**, which reuses
the solver unchanged but calls a fork with an empty branch LL(1) when a token
after the rule also begins another branch; and **no report**.

### DG-BUCLE-LAB-4-C - how a mismatch names the snippet that made it

Resolved (2026-10-31): **the parser names each snippet as it runs it, and the
generic nodes say what it did.** A `SnippetSite` - rule, grammar file leaf,
line and column of the element the snippet follows - is announced to an
optional `SnippetObserver` before every snippet runs, and `GenericNodeSet`
takes optional `created` and `set` events. `bglab` keeps the site that was
current at each event, so every note names the one snippet that created the
node or set the field. Both hooks are opt-in, and `bucle parse` sets the
observer only for `--trace-snippets`.

Rejected: **matching by name in `bglab`**, with no core change, which finds the
`CREATE` of an unknown type exactly but can only list every snippet that sets a
field of a given name - in PASCALLI, `item` and `next` are set in many rules;
and **marker `LOG` instructions injected into each snippet and read back from
the engine's log**, which needs no core change but rewrites the grammar's
compiled snippets behind the parser's back.

### DG-BUCLE-LAB-4-D - how the snippet hook keeps parity

Resolved (2026-10-31): **both parsers announce the same sites, and a lane
compares them.** The maintainer required parity for DG-BUCLE-LAB-4-C. The
dynamic `CodeParser` takes the site from the grammar it read; the generator
writes one `SnippetSite` constant per snippet into each rule's node table, and
the generated parser announces it from `runSnippet`, which now runs every
snippet. One function, `grammar_file_leaf`, names the file in both. A provider
passes an observer to its generated parser through
`Provider::parse_file_observed`. `bucle parse --trace-snippets <file>` writes
one line per announced snippet in either mode; the frontend parity harness
compares the two modes' traces on every parity run, and
`tests/harness/check_snippet_trace_parity.py` sweeps every compile and frontend
source of the three languages.

Rejected: **the hook in both parsers without a lane**, parity by design that
nothing ever checks, which P6 forbids; **the hook in the dynamic parser only**,
the cheapest, which keeps parity only in the sense that no `bucle` output
depends on it; and **no exact provenance**, back to matching by name.

## A lexer specification means one thing

A manifest's `generator.lexer.spec` reaches two lexers: the one `bucle gen`
writes as C++, and the one the dynamic driver builds at run time. Each reader
once mapped the JSON itself, with its own defaults, so a key could mean one
thing to each, and parity broke at the first source line that used the
difference. `BUCLE/LEXER-1` measured three readers, four such differences and
a second copy of the builtin token names; its specification is
`docs/references/development/logs/bucle-lexer-1.spec.md`.

### DG-BUCLE-LEXER-1-A - where the specification is read

Resolved (2026-11-01): **one mapping, `bucle::parser::lexer_presets_from_spec`,
for every reader.** The dynamic `parse` and `compile` and `bglab` already called
it; `lex` and `gen` now do too. `gen` turns a delimiter's token back into its
name through the same table that resolves it, so a generated `lexspec.cpp`
still reads `TK_STRING`. Rejected: **aligning the three readers' defaults by
hand**, smaller, but it leaves the next key free to diverge in the same way.

### DG-BUCLE-LEXER-1-B - what an absent key means

Resolved (2026-11-01): **the engine's default** - `LexerSpec`'s, and
`DelimiterDef`'s for a delimiter: `handleDirectives` `true`, `includeDelims`
`false`. The mapping holds no table of defaults of its own to drift from.
Rejected: **directives off unless stated**, which `gen`, `bglab` and the
language how-to favour, but which gives the manifest a default the engine does
not have; and **no defaults at all**, a refusal for every omitted key, which
would have edited every shipped manifest. No shipped language relied on the
old `gen` defaults: each states `handleDirectives`, and the one generated
difference, `includeDelims` of a block comment, is never observed while
comments are skipped.

### DG-BUCLE-LEXER-1-C - a delimiter token that is not a builtin

Resolved (2026-11-01): **refused in every reader**, as a `#lexer` line already
was. The dynamic readers had dropped the delimiter silently and `gen` had
written the name verbatim into C++; the first is how a language once had no
character literals in dynamic mode (`BUCHAR/1-38`). Rejected: **skipped in
both**, consistent but silent.

### DG-BUCLE-LEXER-1-D - the second case rule

Resolved (2026-11-01): **the specification's `identifiersCaseSensitive` is the
authority; `gen` refuses a top-level `generator.lexer.identifiersCaseSensitive`
that differs from it.** `gen` alone had read the top-level key, as the fallback
when `spec` omitted its own. Every shipped manifest states both, equal.
Rejected: **ignoring the top-level key**, which would let a stale value sit in
a manifest unremarked, and **leaving the fallback**, which keeps the divergence.
### DG-BUCLE-LAB-5-A - how the two products separate

Resolved (2026-11-01), with the maintainer, after DG-BUCLE-LAB-2-A's amendment:

- **Each component names its product** in `tests/packaging/install_set.py`.
  The `bglab` components install `EXCLUDE_FROM_ALL`, so a plain `cmake
  --install` still stages exactly the BUCHAR image and every reader of
  `out/install/<version>/` is unchanged; the `bglab` image is staged component
  by component into `out/install/bglab-<version>/`. Amended (2026-11-03): each
  image carries its product's name, `out/install/<version>-buchar/` and
  `out/install/<version>-bglab/`, and so does each render,
  `out/docs/html-buchar/` and `out/docs/html-bglab/`.
- **The documentation moves with the tool.** `docs/cli/bglab.md` and
  `docs/howto/learn_grammars_with_bglab.md` leave the BUCHAR shipped set and
  form the `bglab` set in `tests/docs/shipped_docs.py`, rendered with its own
  index and navigation, with the canonical Markdown beside it and no agent
  bundle. A rendered page carries its product's sidebar, so a page cannot be
  copied from one set into the other.
- **The `bglab` notices sit in one `licenses/` directory.** Its image has no
  target sysroot, so the LLVM Project and mingw-w64 runtime texts, which
  NOTICE places with the sysroot, ship there as `LLVM-LICENSE.TXT` and
  `COPYING.MinGW-w64-runtime.txt`; NOTICE says so, `bglab licence` reports
  those paths, and `check_license_notices.py` checks the `bglab` image's
  `licenses/` against that list in both directions.
- **It installs to `%LOCALAPPDATA%\Programs\BUCLE\bglab`**, per user, with a
  fixed AppId of its own and one task, the PATH entry. A BUCLE folder leaves
  room for a later BUCLE tool beside it. The `.bg` extension's last search
  step becomes that directory's `bglab.exe`, replacing the BUCHAR one, since
  no BUCHAR installation carries the tool any more.

Rejected: **the documentation in both images**, which leaves BUCHAR describing
a tool it does not install; **the Markdown alone in the `bglab` image**, which
gives a teacher a weaker page than a BUCHAR reader gets; **the notices at the
sysroot path in the `bglab` image**, which keeps NOTICE's text but ships a
`lib/targets/` folder holding two text files and no sysroot; and
**`Programs\Bglab`**, the flat name, which the maintainer declined for the BUCLE
folder.

### DG-BUCLE-LAB-5-B - how the site receives `bglab`

Resolved (2026-11-01): **a `bglab/` subtree in the one export.** The maintainer
plans a `bucle/bglab` section of `buchar-lang.org`, reached from the Technology
page, and a Download page offering both installers. `out/web-export/<version>/`
gains `bglab/docs/` (the `bglab` set rendered), `bglab/examples/bglab/` (the
starters, beside the docs as in the image) and `bglab/release/` (the `bglab`
release record and checksums). `web_export.py --bglab-release-record` names the
record and refuses one cut from another commit than BUCHAR's. The manifest stays
format 1 and hashes the new files like every other, as DG-WEB-BUCHAR-LEXER-A's
addition did; the subtree's path is export contract.

Amended (2026-11-03, `OTHER/OUT-LAYOUT-1`, with the maintainer): **both products
are subtrees.** BUCHAR's pages, examples and release files moved from the
export's root to `buchar/`, the same shape as `bglab/`, while `identity/`,
`tools/` and `manifest.json` stay shared at the root. The manifest became format
2 and records `trust` and `publishable` under `products.<product>`, so the
bglab release's verdict is no longer only in its record. The format bump makes
a site import written for format 1 fail rather than look for paths that are
gone. Rejected: **keeping BUCHAR at the root**, which needed no site change but
left one product a subtree of the other's export. `--bglab-release-record`
became a second `--release-record`: each record names its product, so the
flag no longer has to.

Amended (2026-11-03, `DOCS/BGLAB-1`, DG-BGLAB-1-C): bglab's record lists the
`.bg` VS Code extension as an editor download, and `bglab/release/` carries
it, as `buchar/release/` carries BUCHAR's.

Rejected: **a second export folder** per version, which makes the site track two
imports and `check_release_current.py` two manifests for one release; and
**deferring the export**, which would have dropped the `bglab` pages from the
site's import the moment they left the BUCHAR set.

## bglab's documentation is generated like BUCHAR's

`DOCS/BGLAB-1` gave the bglab set the method BUCHAR's corpus already used: a
page with code is rendered from a master, and its program text and output come
from something the tool is run against, so a page cannot show an output the
tool no longer prints. Before it, both bglab pages were written by hand. The
gates were resolved with the maintainer on 2026-11-03.

### DG-BGLAB-1-A - where bglab's masters live

Resolved: **`docs/bglab/authoring/`, a product folder beside
`docs/languages/<lang>/authoring/`.** Masters for the two existing pages render
to their old paths, `docs/howto/learn_grammars_with_bglab.md` and
`docs/cli/bglab.md`, which the site links; new pages render under
`docs/bglab/` (`user/`, `reference/`, `starters/`, `technology/`). A bglab
master may render only a page of the bglab set, so a page cannot be generated
and then not shipped. Rejected: **`docs/languages/bglab/`**, which would make
the renderer and LA7 treat a tool as a language; and **masters beside each
page**, which scatters them over `docs/howto/` and `docs/cli/` and gives the
renderer a search pattern per folder.

### DG-BGLAB-1-B - what a bglab snippet may cite

Resolved: **a `doc_` case of `tests/bglab/cases/`, or the starter the master's
header names.** `bglab-file` shows a file of a case and `bglab-run` the
command its `case.json` runs with the output its goldens hold, and the
directive states the outcome - `pass`, `usage-error`, `grammar-error` or
`source-error` - which must agree with the case's exit code. A starter page
uses the `example-*` directives on its own starter. The `doc_` prefix is the
book's `rbe_` rule again (DG-WEB-11-B): a page draws only on a case written to
be shown, so a test changed for another reason cannot move teaching material,
which was DG-BUCLE-LAB-2-B's objection to citing cases. A case's arguments
name only files inside it, so the command a page shows runs on the files the
page shows. Rejected: **starters only**, which needs a starter for every
fragment a reference shows; and **hand-written blocks with a checker that runs
every `$ bglab` line**, cheaper but a second contract beside the snippet one.

A case shown on a page carries no licence header, because the output beside it
counts lines and columns from the file's first byte; `check_license_headers.py`
classifies `tests/bglab/cases/doc_*/` as such a fixture.

### DG-BGLAB-1-C - the VS Code extension the guide describes

Resolved: **the `.bg` extension ships in the bglab image and as a download in
bglab's release record.** An optional `bglab_vscode` component installs
`editors/bucle-grammar-bg-<version>.vsix`, the installer offers to hand it to
VS Code when `code` is on `PATH`, as BUCHAR's does, and `release.py` lists it
in bglab's record, so the web export carries it. DG-BUCLE-LAB-5-B's "bglab has
no editor download" is amended accordingly. Rejected: **dropping the section
from the guide**, which removes the editor half of what the campaign built;
and **a later phase**, which ships a guide describing a capability nobody can
reach - the objection DG-INSTALL-1-E raised.

### DG-BGLAB-1-D - which starters join

Resolved: **five**, chosen as a course after the existing five:
`06_dangling_else` (the conflict FOLLOW sets find and FIRST sets miss),
`07_own_lexer` (a Pascal-like language's lexer stated in `#lexer` lines),
`08_tree_contract` (a schema the tree meets, and one it breaks),
`09_identifier_or_call` (left factoring where a real language needs it) and
`10_tiny_imperative` (a small whole language). Every starter now keeps the
`--sets` report of each grammar, and a starter holding a schema keeps the
`--ast` run against it. Rejected: **three now, two later**, which would leave
the course without its capstone.

### DG-BGLAB-1-E - the stale internal grammar reference

Resolved: **corrected in this phase.**
`docs/references/frontend/bucle_grammar.md` called `&` the string placeholder;
the grammar parser reads `@` as a string and `&` as a character. The teacher's
reference is written from what bglab does, so the internal page is corrected
rather than copied.
