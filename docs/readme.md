<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../graphics/web/buchar_mark_on_dark_400.png">
  <img src="../graphics/web/buchar_mark_on_light_400.png" alt="The BUCHAR mark: a bold B with a claw hammer inlaid" width="84">
</picture>
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../graphics/web/bucle_mark_on_dark_400.png">
  <img src="../graphics/web/bucle_mark_on_light_400.png" alt="The BUCLE mark: the same B with a mallet" width="84">
</picture>

# BUCHAR / BUCLE Documentation

This `docs/` tree collects the working documentation for the BUCLE
compiler-building infrastructure and the languages built on it. If you have
arrived here first, the shortest statement of what each name is and what it is
for is [`README.md`](../README.md) at the repository root.

## What BUCLE is

**BUCLE** - *BUCLE's Unified Chassis for Language Engineering* - is the shared
compiler chassis every language here stands on:

* grammar-driven frontend construction
* AST Engine based AST building
* shared semantic-pass infrastructure
* BIR - BUCLE's Internal Representation
* LLVM-based backend and executable emission

**It exists so that a language is described rather than implemented.** A
grammar and a few JSON files say what the language is, and the frontend,
semantic passes and lowering are generated from that description - so the work
of adding a language is proportional to what is new about it. Each machine in
the pipeline hands the next one an artefact you can read and diff, which is what
makes a defect answerable by "which machine is responsible?".

The pipeline, which [`README.md`](../README.md#how-it-works) draws in more detail, is:

```text
source text
-> AST
-> semantic analysis context
-> BIR
-> LLVM IR
-> object / executable
```

## What BUCHAR, PASCALLI, and BUBAS are

Three languages on one chassis. The first is the point of the exercise; the
other two are how the chassis is kept general.

* **BUCHAR** - *BUCHAR's Universal Computational Hammer for Analysis and
  Research* - is the long-term target language: statically typed and compiled,
  for scientific, modelling, symbolic and physics-oriented programming. Its two
  distinguishing features are physical dimensions in the type system, which turn
  a joule/watt confusion into a located compile error, and a symbolic engine
  that runs at compile time and folds its results into the binary at no run-time
  cost. [`languages/buchar/readme.md`](./languages/buchar/readme.md)
* **PASCALLI** - *PASCALLI's Academic Study Chassis for an Applied
  Learning-oriented Language Implementation* - is the simpler proving ground
  used to develop and stabilize reusable BUCLE infrastructure without losing
  sight of future BUCHAR needs. It is also the worked reference for adding a
  language: complete, and small enough to read end to end.
  [`languages/pascalli/readme.md`](./languages/pascalli/readme.md)
* **BUBAS** - *BUBAS's Ultrasimple BUCLE Applied Syntax* - is a ZX
  Spectrum-flavoured Tiny BASIC language, which demonstrates BUCLE support for a
  language that does not fit neatly into structured Pascal-like control flow:
  line numbers and `GOTO` are dispatched by a state machine rather than by
  nested blocks. [`languages/bubas/readme.md`](./languages/bubas/readme.md)

## Documentation map

The map is grouped by what a reader came to do. The words it uses are in the
[glossary](./glossary.md).

### Use BUCHAR

* [`languages/buchar/readme.md`](./languages/buchar/readme.md) — the BUCHAR
  landing page: getting started, the book, the reference pages, the error codes
* [`languages/buchar/user/getting_started.md`](./languages/buchar/user/getting_started.md)
* [`languages/buchar/by_example/01_hello_world/01_hello_world.md`](./languages/buchar/by_example/01_hello_world/01_hello_world.md) — *BUCHAR by Example*, one concept per page
* [`languages/buchar/overview/buchar_ai_guide.md`](./languages/buchar/overview/buchar_ai_guide.md) — the exhaustive syntax reference
* [`languages/buchar/user/current_limits.md`](./languages/buchar/user/current_limits.md) — what the compiler does not do yet
* [`editors/buchar.md`](./editors/buchar.md) — BUCHAR support for eight open-source editors
* [`howto/enable_external_direct_solvers.md`](./howto/enable_external_direct_solvers.md)

### Understand the compiler

How it is built, for a reader outside the repository. The technology pages
ship with a release.

* [`technology/front_end.md`](./technology/front_end.md)
* [`technology/semantics_and_bir.md`](./technology/semantics_and_bir.md)
* [`technology/llvm_back_end.md`](./technology/llvm_back_end.md)
* [`technology/jit.md`](./technology/jit.md)
* [`design_principles.md`](./design_principles.md) — what every decision answers to
* [`decisions/readme.md`](./decisions/readme.md) — the decision record: why each part is the way it is, with the options rejected
* [`references/architecture/compiler_pipeline_overview.md`](./references/architecture/compiler_pipeline_overview.md)
* [`references/architecture/dynamic_vs_hardcoded_modes.md`](./references/architecture/dynamic_vs_hardcoded_modes.md)
* Status pages, generated from each language's feature catalogue:
  [BUCHAR](./languages/buchar/overview/implementation_status.md),
  [PASCALLI](./languages/pascalli/overview/implementation_status.md),
  [BUBAS](./languages/bubas/overview/implementation_status.md)

### Extend it

Adding a language, writing a grammar, and the reference pages of each layer.

* [`howto/add_a_new_language.md`](./howto/add_a_new_language.md) — with PASCALLI as the worked reference
* [`howto/write_a_language_grammar.md`](./howto/write_a_language_grammar.md)
* [`howto/use_ast_assembler_in_syntax_description_files.md`](./howto/use_ast_assembler_in_syntax_description_files.md)
* [`languages/readme.md`](./languages/readme.md) — the three languages' documentation trees
* Concepts:
  [AST Engine](./concepts/ast_engine.md),
  [AST Computer](./concepts/ast_computer.md),
  [AST Assembler](./concepts/ast_assembler.md),
  [AST node definitions](./concepts/ast_node_definitions.md),
  [AST node generation](./concepts/ast_node_generation.md),
  [semantic JSON passes](./concepts/semantic_json_passes.md),
  [lowering contract](./concepts/lowering_contract.md)
* [`references/readme.md`](./references/readme.md) — every layer's reference pages: frontend, semantics, BIR, lowering, LLVM, language integration
* [`references/architecture/language_generation_contract.md`](./references/architecture/language_generation_contract.md)

**bglab, the grammar lab**, is a product of its own with its own installer.
Every page is generated from a master under
[`bglab/authoring/`](./bglab/authoring/); edit the master and run
`python tests/docs/render_snippet_docs.py`.

* [`bglab/user/getting_started.md`](./bglab/user/getting_started.md)
* [`howto/learn_grammars_with_bglab.md`](./howto/learn_grammars_with_bglab.md)
* [`bglab/user/grammar_patterns.md`](./bglab/user/grammar_patterns.md)
* [`bglab/starters/01_arithmetic.md`](./bglab/starters/01_arithmetic.md), one page per starter
* [`bglab/reference/grammar_language.md`](./bglab/reference/grammar_language.md)
* [`bglab/reference/tree_instructions.md`](./bglab/reference/tree_instructions.md)
* [`bglab/user/when_bglab_refuses.md`](./bglab/user/when_bglab_refuses.md)
* [`bglab/technology/from_grammar_to_compiler.md`](./bglab/technology/from_grammar_to_compiler.md)

### Command line

* [`cli/readme.md`](./cli/readme.md) — every command, and the cut CLIs
* `bucle`: [`gen`](./cli/gen.md), [`submit`](./cli/submit.md),
  [`bootstrap`](./cli/bootstrap.md), [`lex`](./cli/lex.md),
  [`parse`](./cli/parse.md), [`compile`](./cli/compile.md),
  [`run`](./cli/run.md), [`fmt`](./cli/fmt.md),
  [`licence`](./cli/licence.md), [`version`](./cli/version.md)
* Cut CLIs: [`buchar`](./cli/buchar.md), [`pascalli`](./cli/pascalli.md),
  [`bubas`](./cli/bubas.md); and [`bglab`](./cli/bglab.md)

### Develop this repository

How the work is run, and the contracts a change is checked against.

* [`development_model.md`](./development_model.md) — who does what, how a change reaches `main`, and where each record is kept
* [`howto/build_buchar.md`](./howto/build_buchar.md) and, once per machine,
  [`howto/build_the_llvm_mingw_sdk.md`](./howto/build_the_llvm_mingw_sdk.md)
* [`references/development/readme.md`](./references/development/readme.md) — the development references and contracts
* [`references/development/work_tracking_contract.md`](./references/development/work_tracking_contract.md),
  [`decision_record_contract.md`](./references/development/decision_record_contract.md),
  [`feature_catalogue_contract.md`](./references/development/feature_catalogue_contract.md)
* [`references/architecture/parity_and_validation.md`](./references/architecture/parity_and_validation.md)
* For AI agents: [`AGENTS.md`](../AGENTS.md), then
  [`references/development/agent_session_bootstrap_router.md`](./references/development/agent_session_bootstrap_router.md)
  and [`references/development/live_repository_inventory.md`](./references/development/live_repository_inventory.md)
* [`editors/vscode.md`](./editors/vscode.md) — VS Code/VSCodium packaging details
* [`graphics.md`](./graphics.md) — the marks and what is derived from them

### Legal

* [`legal/compiler-output.md`](./legal/compiler-output.md) — what a compiled program contains, and the one obligation it carries
* [`legal/cla-individual.md`](./legal/cla-individual.md) — the individual contributor licence agreement (draft)
* [`legal/cla-corporate.md`](./legal/cla-corporate.md) — the corporate contributor licence agreement (draft), and why it is the one that matters
* [`legal/cla-privacy.md`](./legal/cla-privacy.md) — the contributor agreement privacy notice (draft)
* [`legal/cla-review-notes.md`](./legal/cla-review-notes.md) — review questions and administration notes for the version 0.3 drafts
* [`legal/cla-review-2026-11.md`](./legal/cla-review-2026-11.md) — comparative review of the draft agreements and proposed adjustments

## Where the project is

The public statement of where the project is and which milestone it is working
towards is [`ROADMAP.md`](../ROADMAP.md) at the repository root. In a clone of
the development repository, the open work queue is [`todo.md`](./todo.md).
