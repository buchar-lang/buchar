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

*Exists.* The stack VM driven by `.BGSYN` grammars and the AST Assembler / AST Computer action blocks. It reads tokens and produces a typed AST. It knows nothing about semantics, types, or BIR. Any language in BUCLE starts here.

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
one.

That is the shape to hold to when a shared facility meets a language boundary:
if only the *names* vary, the names are the defect, not the sharing. A textual
conversion table in a language's lowering JSON is a cost that grows with every
language and every op; a small named protocol the language implements is a cost
that is paid once. Prefer the protocol.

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

BUCLE is built to support multiple languages. Every language in the system shares the same parser infrastructure (.BGSYN + AST Engine), the same semantic analysis substrate, the same BIR, and the same LLVM backend. What differs per language is the grammar, the AST node types, the semantic policy, and the lowering rules.

**PASCALLI** is the proving ground — a procedural Pascal-dialect whose implementation deliberately prepares reusable infrastructure for BUCHAR. Work done for PASCALLI should, where reasonable, be extractable into BUCLE infrastructure. Language-specific policy stays in the language tree; genuinely shared helpers are promoted to BUCLE core.

**BUBAS** is the second implemented language — a ZX Spectrum-flavoured BASIC that exercises the state-machine lowering pattern, dynamically-typed numeric and string variables, and GOSUB/FOR-NEXT control flow. BUBAS proved that the Tier C language-library model works in practice: all 29 BUBAS-specific lowering ops and the full runtime live in the BUBAS language tree with no BUCLE core contamination. It serves as the reference for how a fundamentally different execution model can coexist cleanly with PASCALLI on the same pipeline infrastructure.

**BUCHAR** is the primary destination — a high-performance language for mathematical and scientific computing, with symbolic algebra, precise numeric types, direct hardware access where needed, and no runtime overhead except what the source program explicitly requests. BUCHAR is where the Symbolic VM earns its existence, where BIR ML's instruction set must be rich enough to express algebraic pattern matching, and where the wide-language infrastructure must be fast enough to compile production numerical code.

Any language added beyond PASCALLI and BUCHAR inherits the full BUCLE stack for free, including the Intermediate VM machinery and the LLVM backend. The incremental cost is: grammar + AST contract + semantic rules + lowering rules. No new C++ infrastructure.

---

## C++ as a generated artefact

A language implemented in C++ must be maintained in C++. A language described in `.bgsyn` + JSON + (eventually) BIR ML is maintained at the description level; the C++ is generated once and replaced whenever the description changes.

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
universal path rule.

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

**Amended (2026-09-24): `bu_help.exe` joins it.** DG-INSTALL-1-I below chose to
render the documentation at read time, which needs a viewer in the image. The
amendment does not reopen the gate's reasoning, because none of it applies: the
viewer carries no language surface, links no LLVM, and is a few megabytes
rather than a second 89 MB compiler. What the gate rejected was shipping a
*second CLI* whose commands the audience cannot use. `BUCLE/HELP-1` specifies
the viewer and carries its own gates.

### DG-INSTALL-1-B - installed layout

Resolved (2026-09-24): **flat - everything in the executable's own directory.**
`buchar.exe`, `bu_help.exe`, `lib/targets/`, `languages/buchar/stdlib/`,
`docs/`, `examples/`, `editors/` and `licenses/` sit side by side.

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

Resolved (2026-09-24): **the image ships the canonical Markdown, and
`bu_help.exe` renders it to HTML on demand and serves it on loopback.**

The gate as originally written offered three options and the maintainer
rejected all three, for one reason each. Markdown read in VS Code's preview
serves only a reader who has VS Code and knows where the preview is, and
Markdown is not a format physicists exchange. HTML rendered at packaging time
puts a second copy of every page in the image, with rewritten links, drifting
from the canonical text - which is the specific thing the campaign's own
constraint forbids, because a defect then has two homes and the packaged one is
the one the reader sees. A PDF handbook needs pandoc and a TeX engine on the
packaging machine and paginates a 3,543-line guide with code blocks badly.

Rendering at *read* time is a fourth option none of the three anticipated, and
it is worth stating why it is not merely a variation on the second. The
objection to packaging-time HTML is about *copies*, not about HTML. Moving the
render from the packaging machine to the reader's machine removes the copy
entirely: the image carries the same bytes the repository authors, nothing
rewrites a link, and the rendered page exists only for as long as it is being
read. The constraint is satisfied rather than traded against.

Its cost is a renderer this project owns and a second binary to ship, audit and
sign. Both are real and both are stated where they are paid: `BUCLE/HELP-1`'s
DG-HELP-1-A decides whether the renderer is written here or vendored, and
`OTHER/SIGN-1`'s DG-SIGN-1-C covers the second artefact.

### DG-INSTALL-1-J - how VS Code support reaches the user

Resolved (2026-09-24): **package `buchar-language-bu-<version>.vsix` at release
from the same commit as `buchar.exe`, ship it in `editors/`, and have the
installer's optional component run `code --install-extension`.**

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
`docs/references/phases/other-licence.md`. The withhold list is therefore
small.

Withheld to the private repository: the campaign specification
`docs/references/phases/other-licence.md`, which states an
unresolved provenance risk in the maintainer's own words and must not precede
its own closure; and the working queue `docs/todo.md`, whose open gates and
deferred sections read to a prospective user as instability rather than as
discipline, replaced publicly by a derived `ROADMAP.md` stating what exists and
what is known missing. Purged from every commit: the six `.git.zip` blobs, every
`.claude/settings.local.json` version - they carry a host user name and local
paths - `session_claude.txt`, and a stray harness archive. Published: the phase
logs, which are the provenance record `PROVENANCE.md` will cite; this document;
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

**Configure time rather than build time** is the part of this worth
remembering. A build-time stamp would relink every CLI on every build to re-read
one string, and it would still be wrong for the case that matters: a commit is
normally made *after* the build that produced it, so a binary names its parent
commit either way. The rule that follows is a release-procedure rule, not a
code one — re-run `cmake --preset ...` before a release build, and the recorded
commit is the one being released.
