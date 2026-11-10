<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Design Principles

What BUCLE and its languages hold to, independent of any one decision. This
page states principles, not status. How the compiler works today is in
[`technology/`](technology/front_end.md) and
[`references/architecture/`](references/architecture/compiler_pipeline_overview.md).
Why one particular thing was decided the way it was is in the
[decision record](decisions/readme.md).

## Infrastructure for languages, not a language

BUCLE exists to make compiler construction principled, inspectable and
reusable across languages. Every language on it shares one substrate: parsing,
semantic analysis, lowering and code generation. The cost of adding a language
should therefore be proportional to what is *new* about that language, not to
the cost of a compiler.

**Every layer must be small enough to understand in isolation.** A system made
of compact machines with clean contracts between them is easier to debug, to
teach and to extend correctly than a monolith. When something breaks, the
question "which machine is responsible?" must have a short answer.

## Machines with readable contracts

The pipeline is a sequence of machines. Each has one job, a defined input and a
defined output, and the output is an artefact that can be printed, diffed and
tested on its own.

| Machine | Input | Output | Owns | Must not know about |
| --- | --- | --- | --- | --- |
| Front end | source text | syntax tree | grammar-driven tokenising, parsing and tree assembly | meaning, BIR |
| Symbolic VM | syntax tree | syntax tree | mathematical rewriting at compile time | BIR, the runtime |
| Semantic layer | syntax tree | checked context | names, scopes, types, units, constants | LLVM |
| Lowering | syntax tree and checked context | BIR | the execution shape of the program | source spelling, LLVM |
| Back end | BIR | object, executable or JIT code | LLVM code generation and the runtime | source-level concepts |

Coupling that crosses a machine boundary without going through its contract is
a design defect, whatever it saves.

**The syntax tree stays the shape of the source.** The semantic layer records
what it learns beside the tree, in a checked context, and does not rewrite it,
so a diagnostic always points at what the programmer wrote. The one sanctioned
rewrite is the Symbolic VM's. It replaces each symbolic operator with the
ordinary expression the operator produced, once, before names and types are
resolved, so that no later pass applies its work twice. An operator whose
result needs a resolved type is left as a marked placeholder and rendered by
the last semantic pass. No symbolic node reaches BIR.

**BIR is the shared execution representation.** It carries no language policy,
and LLVM is a realisation of BIR, not a place where language rules are
decided. A language that needs a semantic check gives it a source location
before LLVM sees the program. LLVM verification is never a diagnostic.

## A language is described, and its C++ is generated

A language implemented in C++ must be maintained in C++. A language described
in a grammar and JSON is maintained at the level of its description, and the
C++ is generated from it whenever the description changes. BUCLE itself is
written in C++. The principle is narrower: **no concept that defines a language
may exist only in a C++ function body.** Grammar belongs in the grammar, rules
belong in the rule descriptions, and lowering belongs in the lowering
description.

C++ remains where a description cannot reach. Such C++ is owned by the
language that needs it, never by the core, and is classified before it is
written. Shared logic with shared names belongs in core. Shared logic whose
runtime names differ by language belongs in core, with the names supplied by
the language's description. Logic only one language needs belongs in that
language's tree. Language-specific state lives in a language-owned context,
never in the shared one.

## Two modes, one meaning

Every description runs in two forms: interpreted, so a change takes effect on
the next run without a rebuild, and generated, compiled into the shipped
compiler. The two must give the same meaning and the same derived artefacts.
A feature is accepted only when both agree on every case that exercises it, and
a correctly implemented operation never earns a permanent exception from that
comparison.

## More than one language keeps the chassis honest

Infrastructure that has served one shape of language is not yet
infrastructure. BUCHAR is the destination: scientific computation, with
physical dimensions in the type system and symbolic mathematics at compile
time. PASCALLI is the proving ground, a procedural language whose
implementation prepares reusable machinery for BUCHAR. BUBAS has line numbers
and `GOTO`, which do not fit structured control flow, and is lowered as a state
machine. A facility that works for one of them and not the others is suspect
until it is shown to be language policy.

Work done for one language is promoted into BUCLE when it is genuinely shared,
and the language's own policy stays in its tree.

## Evidence before abstraction

A facility is designed for pain that has been observed, not pain that has been
anticipated. A rule is stated after a measurement has shown it is needed, and
the measurement is kept with it in the decision record.

## Open directions

These are the directions the principles point to that no decision has
settled yet. Each will be decided by evidence, through the decision-gate
protocol.

* **A purpose-built description language.** The semantic and lowering
  descriptions are JSON. As they grow, the places where JSON stops being legible
  will become clear, and a language with structural traversal, typed local
  bindings and separate effect channels for semantic facts and BIR emission may
  replace it. It will be designed from those observed edges, not before them.
* **A pre-semantic symbolic stage for other languages.** BUCHAR's Symbolic VM
  needs the program's structure and imports before it runs. A language that
  manipulates unannotated mathematical structure might need a stage that runs
  earlier still. No language on BUCLE needs it today.
