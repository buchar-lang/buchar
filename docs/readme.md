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

The current intended conceptual pipeline is:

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

### CLI

* [`cli/readme.md`](./cli/readme.md)
* [`cli/lex.md`](./cli/lex.md)
* [`cli/parse.md`](./cli/parse.md)
* [`cli/compile.md`](./cli/compile.md)
* [`cli/gen.md`](./cli/gen.md)
* [`cli/submit.md`](./cli/submit.md)
* [`cli/licence.md`](./cli/licence.md)

### bglab, the grammar lab

The documentation of `bglab`, a product of its own with its own installer.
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
* [`cli/bglab.md`](./cli/bglab.md)
* [`bglab/technology/from_grammar_to_compiler.md`](./bglab/technology/from_grammar_to_compiler.md)

### Concepts

* [`concepts/ast_engine.md`](./concepts/ast_engine.md)
* [`concepts/ast_computer.md`](./concepts/ast_computer.md)
* [`concepts/ast_assembler.md`](./concepts/ast_assembler.md)
* [`concepts/ast_node_definitions.md`](./concepts/ast_node_definitions.md)
* [`concepts/ast_node_generation.md`](./concepts/ast_node_generation.md)
* [`concepts/lowering_contract.md`](./concepts/lowering_contract.md)
* [`concepts/semantic_json_passes.md`](./concepts/semantic_json_passes.md)
* [`references/architecture/language_generation_contract.md`](./references/architecture/language_generation_contract.md)

### Technology

How the compiler is built, for a reader outside the repository. These pages
ship with a release.

* [`technology/front_end.md`](./technology/front_end.md)
* [`technology/semantics_and_bir.md`](./technology/semantics_and_bir.md)
* [`technology/llvm_back_end.md`](./technology/llvm_back_end.md)
* [`technology/jit.md`](./technology/jit.md)

### References

* [`references/readme.md`](./references/readme.md)
* [`references/development/agent_session_bootstrap_router.md`](./references/development/agent_session_bootstrap_router.md)
* [`references/development/live_repository_inventory.md`](./references/development/live_repository_inventory.md)
* [`references/architecture/compiler_pipeline_overview.md`](./references/architecture/compiler_pipeline_overview.md)
* [`references/frontend/ast_engine_overview.md`](./references/frontend/ast_engine_overview.md)
* [`references/frontend/ast_generation_contract.md`](./references/frontend/ast_generation_contract.md)
* [`references/frontend/ast_computer_api.md`](./references/frontend/ast_computer_api.md)
* [`references/frontend/ast_assembler_instruction_set.md`](./references/frontend/ast_assembler_instruction_set.md)
* [`references/frontend/bucle_grammar.md`](./references/frontend/bucle_grammar.md)
* [`references/semantics/semantic_instruction_vocabulary.md`](./references/semantics/semantic_instruction_vocabulary.md)
* [`references/bir/bir_overview.md`](./references/bir/bir_overview.md)
* [`references/lowering/lowering_instruction_vocabulary.md`](./references/lowering/lowering_instruction_vocabulary.md)

### Editors

* [`editors/buchar.md`](./editors/buchar.md) — BUCHAR support for eight open-source editors
* [`editors/vscode.md`](./editors/vscode.md) — VS Code/VSCodium packaging details

### Legal

* [`legal/compiler-output.md`](./legal/compiler-output.md) — what a compiled program contains, and the one obligation it carries
* [`legal/cla-individual.md`](./legal/cla-individual.md) — the individual contributor licence agreement (draft)
* [`legal/cla-corporate.md`](./legal/cla-corporate.md) — the corporate contributor licence agreement (draft), and why it is the one that matters

### Graphics

* [`graphics.md`](./graphics.md)

### How-to guides

* [`howto/build_buchar.md`](./howto/build_buchar.md)
* [`howto/enable_external_direct_solvers.md`](./howto/enable_external_direct_solvers.md)
* [`howto/write_a_language_grammar.md`](./howto/write_a_language_grammar.md)
* [`howto/use_ast_assembler_in_syntax_description_files.md`](./howto/use_ast_assembler_in_syntax_description_files.md)

## Tracking active work

For current planned, ongoing, and completed work, see:

* [`todo.md`](./todo.md)

`todo.md` is the working queue and is not part of a published release. The
public statement of where the project is and which milestone it is working
towards is [`ROADMAP.md`](../ROADMAP.md) at the repository root.
