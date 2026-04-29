# BUCLE / BUCHAR Visions

This document captures long-term architectural visions for the project that go beyond the current implementation but inform every shorter-term design decision. It is not a roadmap. It is a record of the *why*.

---

## Vision: BIR VM / BIR ML — a language-free middle-end

### Author's vision

The original mission of BUCLE is to provide a general, conceptual, language-free infrastructure for building compilers. The frontend already meets that bar through .BGSYN grammars and the AST Engine (AST Assembler + AST Computer). The middle-end and the AST → BIR lowering pipeline, however, are still tightly coupled to C++ knowledge. The vision is to remove that coupling.

The author's reasoning, as stated:

1. **A compiler is a complex text-processing machine.** It needs different things at the front end and at the backend. Conflating their tooling is a mistake.

2. **The frontend is parsing-shaped.** It needs flexibility in the *objects* it produces (AST nodes of every conceivable shape) but the act of *assembling* them into a tree is mechanically straightforward. A stack VM with a small register file is the optimal substrate. This already exists as the AST Computer driven by the AST Assembler whose action blocks are embedded in .BGSYN grammars.

3. **The middle-end is decision-shaped.** The set of BIR instructions is fixed and not user-extensible. What changes between languages is the *control flow of decisions*: which AST nodes trigger which BIR emissions, under what semantic conditions, in what traversal order, with what block management. An assembler-style language is not the right tool here. The right tool is a small **macro-style language** that admits branching and looping naturally — call it the **BIR Macro Language (BIR ML)**.

4. **The middle-end needs an execution substrate.** A virtual machine — the **BIR VM** — that interprets BIR ML programs against an AST and produces semantic facts and BIR instructions.

5. **The two-backend pattern from semantic passes should be reused.** The semantic JSON interpreter has been refactored into a thin core with two backends: immediate interpretation (in `bucle.exe`) and C++ code generation (`bucle gen sem`). This pattern is sound. What is wrong is the *source language* — JSON is hard to read and complicated to interpret, even after compiling it into the typed `SemanticPackage` model.

6. **Use the existing parsing infrastructure for everything.**
   1. Define BIR ML in .BGSYN.
   2. Run it through the standard pipeline: .BGSYN → LexerSpecs → CodeParser → BIR ML source → BIR ML AST.
   3. Define a general main loop in the core engine that runs both semantic passes and lowering, exposing as many entry points as possible — analogous to how AST Assembler action blocks are launched on terminal/non-terminal events.
   4. Implement an interpreter over the BIR ML AST that drives the BIR VM.
   5. Implement a `cppgen` backend that converts a BIR ML AST into hardcoded C++ engines for language-specific CLIs.

7. **Unify aggressively.** Merge the implementation of the semantic passes with the AST → BIR lowering into one coherent intermediate infrastructure. They are conceptually the same kind of work — declarative rules driven by AST traversal — and there is no good reason to have two engines.

8. **Symbolic manipulation is the long-term destination.** BUCHAR will require features like solving linear equations, symbolic differentiation, and formula simplification. The middle-end infrastructure must be powerful enough to host those features, not just compile them away. BIR ML's instruction set should *anticipate* term-rewriting from day one.

9. **C++ as a generated artifact, not as a source language.** The author wants to avoid C++ in the *definition* of any language. C++ is to be used only through `cppgen` hardcode generators — as the high-performance compilation target of the language-defining sources, never as the source itself.

---

### Analysis (claude-opus-4-7, 2026-04-27)

This section records the analysis Claude was asked to perform at the time of the vision discussion. It is preserved verbatim as a reference for later refinement.

#### SWOT

**Strengths**

- *Conceptual coherence.* One infrastructure handling both semantic passes and lowering eliminates the artificial seam between them. In real compilers this seam is often where bugs hide.
- *Self-bootstrapping.* Using BUCLE's own .BGSYN parser to define BUCLE's own middle-language is an elegant validation of the frontend infrastructure. It also means contributors only need to learn one parsing model.
- *Proven dual-backend pattern.* The semantic-passes layer already shipped interpret + cppgen. Repeating that pattern for BIR ML is a known-working architecture, not a leap of faith.
- *Pedagogical value.* BUCLE becomes a compiler framework where every layer is data-driven and inspectable. That is genuinely rare and educationally powerful.
- *Decoupling.* Language designers can describe lowering without C++ literacy. BUCHAR contributors can iterate on symbolic rules without rebuilding the toolchain.

**Weaknesses**

- *Two pipeline migrations on top of an unfinished one.* Today there are: handwritten C++ semantic passes, generated C++ semantic passes, JSON-interpreted semantic passes. The plan adds: BIR ML interpreted lowering, BIR ML generated lowering, and folds semantic passes into BIR ML. The blast radius is large; one careless contract change can break four backends.
- *Scope conflation.* The plan bundles three different problems: (a) AST→BIR lowering (concrete, well-scoped), (b) semantic passes (already solved, just needs migration), (c) symbolic manipulation (open-ended research). These have very different design pressures.
- *Debugging cost.* Stepping through interpreted BIR ML, with imperative side effects on a BIR builder and an AST visitor, is materially harder than stepping through C++ in a debugger. The cppgen backend mitigates this but only in release mode.
- *Macro-language history.* Compiler macro languages (m4, GCC RTL, early MLIR) have a recurring failure pattern: they start simple, grow features under pressure, and end up looking like the language they replaced — with worse tooling. This is the dominant risk.

**Opportunities**

- *Differentiation.* "Define your compiler middle-end declaratively" is a marketable proposition. MLIR is heavyweight; TableGen is famously cryptic. A clean BIR ML could occupy a real niche.
- *Optimisation passes.* Once BIR ML exists, peephole optimisations and dataflow analyses become natural to express. BIR is small enough that a complete optimiser at this layer is plausible.
- *Cross-language reuse.* BUCHAR and BUCLE share BIR ML. New languages added later inherit the entire middle-end machinery for free.
- *Symbolic substrate.* If BIR ML has term-rewriting from the start, BUCHAR's symbolic features become "more rules," not "new architecture."

**Threats**

- *Reinventing existing systems.* Stratego/XT, ASF+SDF, Rascal, and to a lesser extent MLIR's PDL solve very similar problems. None of them dominated, which is informative — the design space is hard.
- *Symbolic manipulation is unbounded.* Each of the named features (linear equations, differentiation, simplification) is a research field with multiple book-length treatments.
- *Maintenance bus factor.* If the BIR ML interpreter, cppgen, and grammar all evolve, the cost of keeping them coherent grows quadratically.
- *Premature design lock-in.* Designing a language is much harder than designing an API. Getting BIR ML wrong on day one is expensive to undo on day 200.

**Honest read**

The vision is technically sound and architecturally beautiful. The biggest risk is not technical — it is *scope*. BIR ML (the lowering/middle-end DSL) should be separated from the symbolic manipulation question, treating the latter as a *future client* of BIR ML rather than a design driver for it. Otherwise BIR ML's instruction set will be pulled in directions that make it worse for both jobs.

---

#### BIR VM architecture

The VM has to serve two intertwined needs that should be designed separately.

**Need A — middle-end execution.** Walk the AST, query the semantic context, emit BIR. Fundamentally imperative with controlled side effects. Natural model: **register-and-stack** with typed slots.

- Typed registers (small file plus named locals): each holds one of `Value`, `Block`, `Node`, `Symbol`, `Scope`, `Type`, `Fact`, `Int`, `Bool`, `String`, `List<T>`. Type-tagged at runtime in interpret mode; statically typed in BIR ML source so cppgen emits clean C++.
- *Effect channel* to a BIR builder façade: `emit_alloca`, `emit_load`, `emit_store`, `emit_call`, `emit_br`, `emit_cond_br`, `create_block`, `position_at`, `enter_function`, `exit_function`. Available only in passes declared as lowering passes.
- *Query channel* to the semantic context: `lookup_symbol`, `resolved_type`, `const_value`, `owning_scope`, `resolved_call`. Read-only after semantic passes complete.
- *Mutate channel* for semantic passes: same surface as today's interpreter (`createSymbol`, `bindSymbol`, `setResolvedType`, etc.).
- *Loop/iteration constructs*: explicit `for child in field`, `for stmt in sequence`, `for case in case_items`. These hide the SequenceItemASTNode chain plumbing.

**Need B — symbolic manipulation.** Pattern-match against a tree, extract bindings, rewrite. Fundamentally declarative. Natural model: a **pattern/replacement engine**.

- A pattern syntax: `Add(?x, Const(0))` matches and binds `?x`.
- A replacement syntax: `?x` produces the matched subtree.
- Side conditions on bindings: `where type_of(?x) == Integer`.
- A rule database iterated to fixpoint by a driver.

**One VM or two?** Recommendation: **one core VM with a pattern-matching extension**. The imperative core handles control flow, traversal, and emission; pattern matching is a *single instruction* (`match expr with rules end`) whose body uses the same imperative constructs. This is how Rust macros and OCaml's `match` work and it has aged well.

**Symbolic-manipulation prerequisites** (anticipated in the data model so the symbolic future does not require a redesign):

1. *Structural equality* on AST/BIR nodes (`==` that walks subtrees).
2. *Constructive AST building* — currently AST is built only by the AST Computer during parsing. BIR ML needs `build_ast Add(?x, ?y)` to construct new subtrees from rule replacements.
3. *A driver that re-runs rules until fixpoint* — `simplify {rule1, rule2, ...} on expr` semantics.

---

#### Main loop and entry points

**Top-level driver:**

```
for each pass declared in the language manifest:
    establish pass context (mode, traversal, dependencies)
    fire on_pass_enter
    walk AST in declared traversal order:
        for each node:
            fire on_node_enter(node_type)        ← pre-order hook
            for each child field:
                fire on_field_enter(node_type, field_name)
                visit child (recursive)
                fire on_field_exit(node_type, field_name)
            fire on_node_exit(node_type)         ← post-order hook
    fire on_pass_exit
```

**Entry points (events) for BIR ML to hook:**

| Hook | When | Use case |
|------|------|----------|
| `on_pass_enter` / `on_pass_exit` | bracket each pass | initialise / finalise structures |
| `on_node_enter(T)` | pre-order on type T | scope creation, lvalue address binding |
| `on_node_exit(T)` | post-order on type T | expression value emission |
| `on_field_enter(T, F)` / `on_field_exit(T, F)` | bracket descent into a child field | block management for control flow |
| `on_subroutine_enter` / `on_subroutine_exit` | bracket function/procedure body | save/restore lowering context |
| `on_function_call` / `on_procedure_call` | resolved call dispatch | builtins, recursion handling |

The single most important architectural decision in the engine is **making field-level transitions first-class events**. Today's lowering achieves control-flow lowering by hand-coding `positionAtEnd(&then_bb)` *between* visiting CONDITION and THEN_BRANCH. A field-level hook lets BIR ML intercept that transition declaratively: "before descending into THEN_BRANCH, position at then_bb." Without it, control-flow lowering falls back to "embed C++ snippets in BIR ML," and the abstraction leaks.

---

#### BIR ML definition

Target: *small enough to fit on one screen*. First-cut sketch:

```
pass build_scopes preorder {
    on_node ProgramDeclarationASTNode {
        let s = create_scope(Global, owner=current);
        bind_owning_scope(current, s);
    }
    on_node CompoundStatementASTNode {
        let parent = enclosing_scope(current);
        let s = create_scope(Block, parent=parent, owner=current);
        bind_owning_scope(current, s);
    }
}

pass lower_main postorder {
    on_node ProgramDeclarationASTNode {
        let main = ensure_function("main", returns=i32);
        enter_function(main);
        visit DECLARATIONS;
        visit MAIN;
        if not block_terminated() then
            emit_ret(const_i32(0));
        exit_function();
    }

    on_node IfStatementASTNode {
        let then_bb  = create_block("if.then");
        let else_bb  = if has_field(ELSE_BRANCH) then create_block("if.else") else nil;
        let merge_bb = create_block("if.merge");

        visit CONDITION;
        let cond = value_of(CONDITION);
        emit_cond_br(cond, then_bb, else_bb or merge_bb);

        position_at(then_bb);
        visit THEN_BRANCH;
        if not block_terminated() then emit_br(merge_bb);

        if else_bb != nil then
            position_at(else_bb);
            visit ELSE_BRANCH;
            if not block_terminated() then emit_br(merge_bb);
        end

        position_at(merge_bb);
    }
}
```

**Operators to allow:**

- Control flow: `if/else/end`, `while/do/end`, `for x in collection do ... end`, `return`, `break`, `continue`.
- Pattern matching (later): `match expr with | Pat1 -> stmt | Pat2 -> stmt end`.
- Local bindings: `let x = expr;`.
- Field access on nodes: `node.FIELD_NAME`.
- Querying semantic facts: `resolved_type(node)`, `resolved_symbol(node)`.
- Emission: `emit_*` builtins.
- Block management: `create_block`, `position_at`, `block_terminated`.
- Traversal control: `visit FIELD`, `visit_all FIELD`, `skip_children`.

**Builtins** — be conservative. Start with the minimum needed for current Pascalli, grow from observed need.

- BIR construction: `const_i64`, `const_f64`, `const_cstr`, `alloca`, `load`, `store`, `add`, `sub`, `mul`, `sdiv`, `icmp`, `fcmp`, `call`, `ret`, `br`, `cond_br`.
- Type construction: `type_i32`, `type_i64`, `type_f64`, `type_void`, `type_fn`, `type_ptr`.
- Semantic queries: as listed.

**What NOT to put in BIR ML on day one:** generic recursion (only structural traversal), user-defined functions (only built-in passes/hooks), exceptions, mutable shared state beyond the semantic context. Each of these is a one-way door.

---

#### .BGSYN → BIR ML AST pipeline

The mechanical part is straightforward — done twice already (Pascalli, BUCHAR-fragments). The interesting parts are the modeling decisions.

1. **Define `birml_ast.json`** — the AST node contract for BIR ML. Node types: `Pass`, `Hook`, `LetStmt`, `IfStmt`, `WhileStmt`, `ForStmt`, `MatchStmt`, `EmitCall`, `VisitField`, `BinaryOp`, `Identifier`, `Literal`, etc. Run `bucle gen ast --language birml`.
2. **Write `birml.bgsyn`** — the grammar with embedded AST Assembler actions. Modules likely needed: `birml_passes.bgsyn`, `birml_statements.bgsyn`, `birml_expressions.bgsyn`, `birml_patterns.bgsyn`.
3. **Define `birml_sem.json`** — the semantic contract for BIR ML itself. Pass names unique, hook node-type references resolve to real AST node types in the *target* language, builtin names registered.
4. **Write the BIR ML interpreter** — `src/birml/interpreter.cpp` walks a BIR ML AST and executes it against a `Context` (combination of `bucle::sem::Context` mutate channel and `bucle::bir::Builder` effect channel). Reuse the skeleton of `src/sem/interpreter.cpp`.
5. **Write the BIR ML cppgen** — `src/core/cppgen/emit_birml_passes.cpp` takes a BIR ML AST and emits a C++ visitor doing the same thing. Each `emit_*` builtin maps to a `Builder::*` call; each `visit FIELD` maps to a recursive call.
6. **Wire the manifest** — `manifest.json` gains a `lowering.main` field parallel to `sem.main`. CMake gains `BUCLE_LANG_<LANG>_LOWERING_SOURCE=Dev|Stable` parallel to the SEM toggle.
7. **Migrate Pascalli's lowering one construct at a time.** Start with the simplest (`NumberASTNode → const_i64`). Side-by-side parity against today's C++ lowering using `run_sem.py`. Move up to control flow last, because that is where the field-level hook design will be stressed.

**Where the real risk sits** in this plan: step 1 is a hard design problem because every node type's structure is a commitment that propagates everywhere. Recommendation: do step 1 *twice* — a throwaway prototype that just covers Pascalli's needs, then a clean redesign once the throwaway has revealed what BIR ML actually wants to look like.

---

#### Recommended implementation strategy

Three steps in order of decreasing risk:

1. **Lowest risk, highest value.** Refactor today's C++ lowering into a *hook-table form* — same code structure, but driven by a hook table instead of hard-coded sequences. If this works, BIR ML becomes a way to *describe the hook table*, and the implementation effort drops dramatically. This decouples two risks: "is the architecture sound?" and "is the language good?".
2. **Medium risk.** Draft the BIR ML AST contract (`birml_ast.json`) and a .bgsyn grammar for a *minimal* BIR ML — just enough to express today's Pascalli lowering. This produces a concrete artifact to evaluate whether the language design fits.
3. **Higher risk.** Implement the interpreter and cppgen for BIR ML once the contract is stable. This is the most code, and it locks in design decisions, so do it only after steps 1 and 2 have produced a confident design.

The strongest single recommendation is **step 1 first, in isolation**. Solving "is the architecture sound?" before "is the language good?" is materially cheaper to back out of.

---

## Refined strategy (2026-04-27): Three-machine pipeline, JSON-first

### Author's refined position

After the initial discussion the author refined the plan along seven points. They are reproduced here verbatim because they materially change the strategy:

1. The proposed refactor of today's C++ lowering into a hook-table form is accepted as the first step.
2. Instead of designing BIR ML now, hook implementations should be expressed in **JSON** — extending the format already in use for semantic passes. BIR ML is deferred until the JSON-driven engine is solid.
3. The current `bucle::sem::Package` should be **extended** to cover lowering rules. A more proper name for the resulting layer should be considered — it is no longer purely "semantic".
4. Semantic passes and lowering should be **unified into a single intermediate virtual machine**. The existing semantic interpreter is the seed; lowering rules are added as a second class of passes against the same engine.
5. Once the unified intermediate phase is stable and its interpreter is debugged, **cppgen for the lowering side** is the natural next step — the same dual-backend pattern already proven for semantics.
6. **Only then** is BIR ML reopened as a question — its form, its grammar, its implementation path.
7. **Symbolic manipulation belongs earlier in the pipeline, not in BIR ML.** From the author's experience with numerical modelling, symbolic transformations (linear-equation solving, differentiation, simplification) operate on *mathematical expressions* and must complete before any numeric committal. By the time the AST reaches semantic passes (and certainly by the time it reaches BIR), symbolic structure is gone. Therefore symbolic work belongs to a **separate Symbolic VM that runs on the AST, between parsing and semantic analysis** — not embedded in the middle-end machinery.

The architectural philosophy summarised: **split the engines into a chain of compact, fixed machines with clear single-purpose contracts**. Each machine has a defined input shape, a defined output shape, and one job. The goal is to avoid uncontrollable, undebuggable code bloat by making every layer of the compiler small enough to fully understand in isolation.

### Why this refinement is materially better

The original plan packed three concerns into one new artifact (BIR ML): middle-end lowering, semantic passes, and symbolic manipulation. The refined plan separates them:

- **Lowering and semantic passes** become *one* engine with two pass classes (sem-pass and lowering-pass) sharing a substrate. The substrate is the existing JSON interpreter, extended.
- **Symbolic manipulation** becomes a *different* engine, sitting earlier in the pipeline, operating on AST shapes only. It does not need to know about BIR, basic blocks, or semantic facts.
- **BIR ML** is no longer the bottleneck of the plan. It is a question to revisit later, when the JSON-driven engine has surfaced what a "good lowering DSL" should look like in practice. This is the cheapest possible way to design a language: by first having a working interpreter for something coarser and observing its sharp edges.

The two big risks identified in the original SWOT — *scope conflation* and *macro-language history* — are both directly addressed:

- Scope conflation is dissolved by the three-machine split.
- Macro-language history is dodged by deferring the language design until a working JSON-driven prototype reveals the requirements.

The remaining risk is the cost of *extending* `bucle::sem::Package` and the interpreter to cover lowering. That is a known, well-bounded software engineering task. It is not a research problem.

### The three-machine architecture

```
Source text
   │
   ▼
┌─────────────────────────────┐
│ Machine 1 — AST Engine      │   (existing)
│ Stack VM driven by .BGSYN   │
│ action blocks (AST          │
│ Assembler / AST Computer)   │
└─────────────────────────────┘
   │
   ▼  raw AST
┌─────────────────────────────┐
│ Machine 2 — Symbolic VM     │   (future, optional per language)
│ Term-rewriting engine.      │
│ Pure AST-in / AST-out.      │
│ Linear-eq, differentiation, │
│ simplification rules.       │
│ Knows nothing about         │
│ semantics or BIR.           │
└─────────────────────────────┘
   │
   ▼  canonical AST
┌─────────────────────────────┐
│ Machine 3 — Intermediate VM │   (extension of today's sem engine)
│ Two pass classes:           │
│   • semantic passes         │
│   • lowering passes         │
│ Both expressed as rules     │
│ in JSON, executed by one    │
│ shared interpreter.         │
│ Two backends: interpret /   │
│ cppgen.                     │
└─────────────────────────────┘
   │
   ▼  BIR
┌─────────────────────────────┐
│ Machine 4 — LLVM Lowering   │   (existing C++, not in scope)
│ BIR → LLVM IR → exe         │
└─────────────────────────────┘
```

Each machine has a single clear contract:

| Machine | Input | Output | Owns | Must not know about |
|---------|-------|--------|------|---------------------|
| AST Engine | Tokens | AST | Tree assembly | Semantics, BIR, symbolic rewrites |
| Symbolic VM | AST | AST | Mathematical equivalence rewrites | Semantics, BIR, runtime |
| Intermediate VM | AST | BIR + sem facts | Names, types, lowering rules | LLVM specifics |
| LLVM Lowering | BIR | LLVM IR | Backend codegen | Source-level concepts |

The contracts are *strict*: the Intermediate VM does not import AST construction code; the Symbolic VM does not import BIR; the LLVM Lowering does not look at semantic context. Each machine is debuggable in isolation because its inputs and outputs are concrete artefacts that can be dumped, diffed, and tested with the harness already in use.

### Naming

The author flagged that `bucle::sem::Package` is no longer apt once it covers lowering rules. Options, in order of fit:

1. **`bucle::ipass::Package`** ("intermediate pass package") — emphasises that it holds passes for the intermediate machine, makes room for both sem-pass and lowering-pass without privileging either. Clean abbreviation for the namespace.
2. **`bucle::imv::Package`** ("intermediate machine VM") — names the machine, not the contents. Good if the engine itself wants its own namespace.
3. **`bucle::mid::Package`** ("middle-end") — very short but the term "middle-end" is loaded with prior compiler-literature meaning that may not match the local reality.
4. **Keep `bucle::sem::` and rename only the contents** — minimal disruption, but the namespace name then misleads new readers.

Recommendation: **`bucle::ipass`** or **`bucle::imv`**, chosen by the author. The mechanical migration is a search-and-replace on a stable codebase and a one-time event, so the cost is paid once. The clarity benefit is permanent.

The interpreter and cppgen artefacts inherit the naming: `src/ipass/interpreter.cpp`, `src/core/cppgen/emit_ipass_passes.cpp`, etc.

### Refined implementation roadmap

This supersedes the "Recommended implementation strategy" in the original analysis. The phases are deliberately small and gated.

**Phase A — Hook-table refactor of Pascalli lowering (no new infrastructure).**
Refactor `bir_lowerer.cpp` so that every visitor method dispatches through a hook table indexed by AST node type. The hook entries are still C++ function objects; the table is populated at startup. The behaviour and BIR/LLVM output must be byte-identical to today. This phase establishes the *call surface* that JSON rules will eventually fill. Validation: full sem harness green, no golden changes.

**Phase B — Naming and scope migration.**
Decide the namespace name (per the section above). Migrate `bucle::sem::Package` and dependent code in a single sweep. Add an empty `LoweringPasses` collection alongside the existing semantic-pass collection. No behaviour change. Validation: full build clean, sem harness green.

**Phase C — JSON contract for lowering passes.**
Extend `pascalli_sem.json` (or split into `pascalli_passes.json` if the author prefers) with a `loweringPasses` section. Define the additional opcode/operand kinds needed for BIR emission: `emit_alloca`, `emit_load`, `emit_store`, `emit_call`, `emit_br`, `emit_cond_br`, `create_block`, `position_at`, `block_terminated`, `enter_function`, `exit_function`, plus the field-level traversal hooks identified in the original analysis. Validate the contract by re-deriving today's lowering for a *single simple construct* (start with `NumberASTNode → const_i64`) entirely from JSON.

**Phase D — Interpreter extension.**
Extend `src/sem/interpreter.cpp` (or the renamed module from Phase B) to execute lowering-pass rules. The interpreter gains a "lowering mode" flag and a `bucle::bir::Builder*` channel parallel to the `bucle::sem::Context*` channel it already drives. Validate by running the JSON-defined `NumberASTNode` rule from Phase C and confirming it produces identical BIR to the C++ hook-table entry.

**Phase E — Construct-by-construct migration.**
Move Pascalli lowering from C++ hook entries to JSON rules, one AST node type at a time, in increasing complexity order: literals, identifiers, arithmetic, assignments, procedure calls (write/writeln), variable declarations, control flow, procedures/functions, labels/goto. Each migration is gated by sem-harness parity. The C++ hook table remains the fallback for any rule not yet ported.

**Phase F — cppgen for lowering passes.**
Once Phase E is complete (or substantially complete), implement `bucle gen ipass --language pascalli` (name follows the namespace decision) that emits hardcoded C++ from the JSON lowering rules — analogous to today's `bucle gen sem`. Validate by running the sem harness with `BUCLE_LANG_PASCALLI_LOWERING_SOURCE=Dev` (generated) vs `Stable` (interpreted) and confirming parity.

**Phase G — Symbolic VM (separate effort, separate timeline).**
Design and implement the Symbolic VM as a standalone engine. Inputs: AST. Outputs: AST. Rule format: TBD, but probably a different JSON schema optimised for term-rewriting (patterns, replacements, side conditions, fixpoint driver). This phase has *no* dependency on Phases A–F other than sharing the AST representation. It can begin in parallel with later phases of the lowering work.

**Phase H — Reopen the BIR ML question.**
At this point the project has: a working JSON-driven intermediate VM, observed pain points from extensive use, a working symbolic VM with its own rule format, and concrete data on what a "good DSL for the middle-end" should look like. *Now* the question of designing BIR ML can be answered with evidence, not speculation. The answer might be "yes, and here is the grammar"; it might also be "JSON is fine, the current readability complaint was solved by tooling." Either outcome is a win because it is informed.

### What this defers and what it preserves

**Deferred:**
- BIR ML grammar design (Phase H, after evidence accumulates).
- The BIR VM as a *standalone* concept — it becomes the Intermediate VM, which is just the existing semantic interpreter generalised. No new VM needs to be built.
- A unified treatment of symbolic and lowering rules — they remain separate engines.

**Preserved from the original vision:**
- Two-backend pattern (interpret + cppgen) for the intermediate layer.
- C++ as a generated artefact, not a source language.
- Self-bootstrapping: the language definition for any future BIR ML still goes through .BGSYN.
- Pedagogical clarity — every machine is small enough to teach.

**Achieved by the refinement that the original plan did not deliver:**
- Encapsulation: each machine has a strict contract.
- Bounded scope per phase: every phase is testable in isolation against the existing harness.
- No language-design lock-in until evidence justifies it.

### Status update

- 2026-04-27 (initial): Vision recorded. Baseline = Pascalli lowering Phases 1–7.
- 2026-04-27 (refinement): Strategy revised to defer BIR ML, unify semantic and lowering into one intermediate VM driven by extended JSON, and split symbolic manipulation into its own pre-semantic engine. Implementation roadmap rewritten as Phases A–H. No code has been written under the new plan; the next concrete action is **Phase A** (hook-table refactor of `bir_lowerer.cpp`) when the author chooses to begin.
