# BUCLE / BUCHAR Visions

This document captures the long-term architectural vision for the project.
It records the *why* behind design decisions, not implementation roadmaps.
Roadmaps belong in `todo.md`; completed phases belong in `done.md`.

---

## Core philosophy

BUCLE exists to make compiler construction principled, inspectable, and reusable across multiple languages. It is not a framework tied to one language. It is infrastructure for building language implementations that share the same conceptual substrate — parsing, semantic analysis, lowering, code generation — so that the cost of adding a new language is proportional to what is *new* about that language, not to the full cost of a compiler.

The guiding constraint is: **every layer of the pipeline must be small enough to fully understand in isolation.** A system built from fixed, compact machines with clean contracts between them is easier to debug, easier to teach, and easier to extend correctly than an equivalent system built as a monolith. When something breaks, the question "which machine is responsible?" should have a short answer.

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
remain language-owned until the B1 decision establishes a shared contract.

PASCALLI uses `PascalString { i64 len, i64 cap, i8* data }` as its ARC-managed heap
string. BUCHAR uses `BucharString` with an identical layout but independently defined
in its own runtime file, satisfying LA1 and LA4 as an interim measure. When the B1
runtime ownership decision concludes:

- Extract `BucleString { i64 len, i64 cap, i8* data }` into `llvm_runtime.cpp` as a
  generic BUCLE string type, alongside the existing generic I/O and ARC helpers.
- Both PASCALLI and BUCHAR deprecate their own struct definitions and reference
  `BucleString` via a shared getter (e.g. `getBucleStringStructTy`).
- Each language retains its own ARC type descriptor (`kPascalStringDesc`,
  `kBucharStringDesc`) and destructor, since ARC type identity must remain distinct per
  language — a PASCALLI string and a BUCHAR string are different types in the ARC registry
  even when their payloads have the same layout.
- All language-specific string runtime functions (`pascal_string_from_literal`,
  `buchar_string_from_literal`, etc.) continue to live in the language runtime files.

This extraction should coincide with the B1 decision, not precede it. The motivation is
not performance — the struct layout duplication is trivial. The motivation is
documentation: a named `BucleString` in `llvm_runtime.cpp` makes the shared string
protocol visible and prevents future languages from inventing incompatible layouts.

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

---

## Dimensional polymorphism

BUCHAR's physical-dimension system rests on one invariant: **a quantity is an `f64` magnitude at runtime; its dimension exists only in the semantic layer and is fully resolved before lowering.** Everything dimensional is compile-time. This is what makes a future *generic* `quantity` cheap rather than dangerous.

A generic `quantity` should mean "a quantity carrying a fresh compile-time *dimension variable*," not "a runtime value of unknown units." The first is a type-system feature with zero runtime cost; the second would break the `f64`-only invariant and is explicitly not the goal. Under the correct reading, a record of generic quantities has an invariant struct layout (`{ f64; f64; … }`) regardless of which dimensions are later bound — so dimensional polymorphism is a purely semantic problem (representation, unification, specialisation), with none of the ownership hazards that, for example, ARC string fields carry.

The motivating use is reuse across physical theories: a transformation such as the Legendre transform should be written once, knowing nothing about `meter`, `joule`, or `kelvin`, yet still be dimensionally checked at every concrete application. That requires dimension *variables* and *unification* over the dimension vector space (the same idea as Andrew Kennedy's units-of-measure, as realised in F#). Fields of a generic record are typed by dimension *expressions over a shared variable set* — the Legendre result's `dual : D_F/D_x`, `potential : D_F` are related, not independent — so the mechanism is a small constraint system, not one fresh hole per field. Each concrete instantiation unifies the supplied dimensions against the schema and must leave **no** free variable; an under-determined instantiation is a compile error.

Two boundaries keep this disciplined. First, it is **constrained** generics: dimension variables only, never arbitrary type parameters. This honours the existing decision that BUCHAR has no general generic type system (Matrix uses a special-cased `storage=` parameter, not type generics). Dimensions form a clean algebraic domain — a free abelian group of rational exponents over base dimensions — so unification stays decidable and total. Second, the *type* feature is separable from the *algorithm* feature. Declaring and instantiating dimension-polymorphic types needs only inference; writing reusable symbolic transformations over them (`@d`, `@solve`, `@sub`, `@simplify`, exported as a typed compile-time `block`) is the Symbolic VM's job. The Symbolic VM is where these earn their full expressive power, but the type feature stands on its own and should land first.

The unit *system* (SI vs CGS) is a separate axis already handled: a `dim` name is system-independent, and the concrete unit scales resolve at the `using SYSTEM:` site, not at the type declaration. So a record whose fields have *known* dimensions is already system-agnostic today. Dimensional polymorphism is for the case where the dimension itself is unknown until instantiation — a strictly larger, later feature.

**Withdrawn as an execution phase (2026-08-11).** The above stands as a reading of the design space; it is no longer scheduled work. It was planned as BUCHAR-5/5-13, renumbered to BUCHAR/2-2 in the 2026-07-07 domain regrouping, and removed from `docs/todo.md` on the date above. What removed it is that its motivating use — writing the Legendre transform once and having it dimensionally checked across mechanics and thermodynamics — is answered by BUCHAR/3-2O's `@dimcheck` at a fraction of the cost. A generic `quantity` would have proved that recipe correct by *inferring* a unit signature for it, which needs dimension variables in the semantic `Type`, a unification engine over the dimension vector space (Kennedy's abelian-group unification, as in F#), and specialisation at every instantiation. `@dimcheck` proves the same recipe correct by *checking* it against relations the author states, which is membership in a quotient of a rational vector space — Gaussian elimination, decidable, and entirely inside `languages/buchar/sem/` with no change to the type system at all. Inference buys the shorter source text; checking buys the same guarantee. Given the two, the guarantee was the point.

Two things were given up with it and are recorded so the choice can be revisited rather than rediscovered. Dimension-polymorphic **types** — a `record` whose fields are typed by dimension expressions over a shared variable set, instantiated per use — remain inexpressible; `derive` sidesteps the need by having every output of one invocation originate in one recipe, which couples them structurally instead of by a constraint system (see `docs/references/phases/buchar-3-3.md`, *Cross-field coupling*). And the decision gate DG-5-I-poly, which would have chosen the unification engine, is withdrawn unopened. The one piece that survives is the smallest: a bare `quantity` annotation taking its dimension from a mandatory initializer, which needs no variables and no unification, and is now Stage 1 of BUCHAR/3-2Y because `@dimension`/`@units` need a type to materialise into.
