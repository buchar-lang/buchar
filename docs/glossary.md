<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Glossary

The words the rest of the documentation uses without stopping to explain them.
Each entry links to the page that owns the term.

## The compiler

**BUCLE** — *BUCLE's Unified Chassis for Language Engineering*: the shared
compiler infrastructure under `src/` and `include/` that every language here
stands on. See [`README.md`](../README.md).

**Language** — one of BUCHAR, PASCALLI or BUBAS, described under
`languages/<lang>/`. Its lowercase key (`buchar`, `pascalli`,
`bubas`) is what `--language` takes.

**`.bg` grammar** — a BUCLE grammar file: the syntax rules of a language, plus
the instructions that build its syntax tree as each rule matches. See
[Writing a language grammar](howto/write_a_language_grammar.md).

**AST Engine** — the subsystem that builds the syntax tree during parsing. Its
two parts are the **AST Assembler**, the instruction layer that grammar rules
attach tree-building programs to, and the **AST Computer**, the small virtual
machine those instructions run on. See [AST Engine](concepts/ast_engine.md).

**Symbolic VM** — BUCHAR's compile-time symbolic engine. It evaluates
operators such as `@d`, `@simplify` and `@integrate` while compiling and
replaces each with the ordinary expression it produced, so no symbolic
operation reaches the executable. See
[The semantic layer and BIR](technology/semantics_and_bir.md).

**Semantic context** (`sem::Context`) — what semantic analysis produces beside
the unchanged syntax tree: scopes, symbols, types, units, constants and value
categories, keyed by tree node.

**BIR** — *BUCLE's Internal Representation*: the execution-shaped IR every
language lowers into, and the only input of the LLVM back end. See
[BIR overview](references/bir/bir_overview.md).

**Lowering** — the translation from syntax tree and semantic context to BIR.
Its operations are classified in three tiers:

* **Tier A** — fully generic logic and runtime names, in core.
* **Tier B** — shared logic in core whose runtime names a language supplies in
  its lowering JSON.
* **Tier C** — logic only one language needs, in that language's tree.

See [Language Generation Contract](references/architecture/language_generation_contract.md).

**Runtime fragment** — a piece of runtime written in C, compiled to LLVM
bitcode when the compiler is built, and linked into a program only when the
program uses it. A language's fragments live in its own tree.

**Runtime module** — the one module per program that defines every runtime
symbol and all runtime state; the program and its units only declare what they
call. See P5 in [`AGENTS.md`](../AGENTS.md).

**Provider** — the compiled-in hardcoded frontend of one language, found by its
language key in the provider registry. See
[Provider Registry Reference](references/language-integration/provider_registry_reference.md).

**Manifest** — `languages/<lang>/manifest.json`: where a language's grammar,
JSON descriptions and generated products are. See
[Language Manifest Reference](references/language-integration/language_manifest_reference.md).

**Sysroot** — the startup objects, C runtime and import libraries a compiled
program is linked against. BUCHAR ships a private one, so a program links
without Visual Studio or a Windows SDK on the user's machine.

## Two modes, two trees

**Dynamic mode** — the compiler interprets a language's grammar and JSON
descriptions as it runs. A change takes effect on the next run, with no
rebuild. Only the fused `bucle` CLI offers it.

**Hardcoded mode** — the compiler runs C++ generated from those descriptions
and compiled in. It is what a released compiler runs.

**Parity** — the requirement that the two modes give the same result on every
test case; the harness refuses a case on which they differ. See
[Parity and Validation](references/architecture/parity_and_validation.md).

**Generate, submit** — `bucle gen` writes the generated C++ of a language to
`out/generated/`; `bucle submit` copies the indexed products into
`languages/<lang>/`, where they are reviewed and committed. See
[`gen`](cli/gen.md) and [`submit`](cli/submit.md).

**Dev and Stable** — the two release build trees. Dev builds from
`out/generated/`, the freshly generated products; Stable builds from the
products submitted into `languages/<lang>/`. Stable needs nothing generated, so
it is the first build on a new machine. See
[Building BUCHAR on Windows](howto/build_buchar.md).

**Fused CLI, cut CLI** — `bucle` is the fused CLI: every language, both modes.
`buchar`, `pascalli` and `bubas` are cut CLIs: one language each, hardcoded
mode only. See [CLI](cli/readme.md).

## Tests

**Harness** — `tests/harness/test.py`, which runs every test case of a language
in both modes and compares them with each other and with the case's goldens.

**Case** — one folder under `tests/<lang>/cases/`: a source program, the files
that state its expected outcome, and markers such as `expect_error`.

**Golden** — a file of expected output a case carries: diagnostics, standard
output, a runtime error. **Deep goldens** also pin the semantic dump, the BIR
and the LLVM IR, compared under `--deep`.

**Feature catalogue** — a language's list of features, each with a status and
the cases that prove it, from which its status page is generated. See
[Feature Catalogue Contract](references/development/feature_catalogue_contract.md).

## How the work is run

**Phase** — one unit of work, on its own branch, with a specification, a kind
(`feature-implementation`, `fix`, `refactor` or `other-maintenance`) and, once
done, a log.

**Phase code** — a phase's identity, `<PART>/<CODE>`, such as `BUCHAR/5-43`.
The same code names its branch, its commit subject and its log file.

**Phase log** — the dated record a completed phase leaves under
`docs/references/development/logs/`, never rewritten afterwards.

**Decision gate** — an architectural question stopped at before it is
implemented: the options, their trade-offs, a recommendation, and the
maintainer's choice. Its code is `DG-<phase code>-<letter>`.

**Home** — the one file a resolved gate is recorded in, computed from where
its answer lives. See [The decision record](decisions/readme.md).

**`out/`, `local/`** — the two untracked folders. `out/` holds what the build
and the repository's tools write; `local/` is the development scratch area.
Both are safe to delete. See
[Worktree Folders Contract](references/development/worktree_folders_contract.md).

**Worktree** — a separate Git working tree of this repository. Each agent works
in its own, on its own phase branch, and the maintainer integrates them. See
[How this project is developed](development_model.md).
