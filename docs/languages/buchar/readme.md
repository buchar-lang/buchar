<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../../../graphics/web/buchar_mark_on_dark_400.png">
  <img src="../../../graphics/web/buchar_mark_on_light_400.png" alt="The BUCHAR mark: a bold B with a claw hammer inlaid" width="84">
</picture>

# BUCHAR documentation

**BUCHAR** - *BUCHAR's Universal Computational Hammer for Analysis and
Research* - is BUCLE's statically typed scientific-computing language. It
compiles to native executables through LLVM.

**What it is for.** Modelling, simulation, numerical work, and the mathematics
you would otherwise do by hand before you started typing.

**Why it helps.** Physical dimensions are part of the type system, and the
dimension of an expression is inferred rather than declared - so a formula is
written once, is correct for every unit it is handed, and a joule where a watt
belongs is a compile error with a source location. A symbolic engine runs while
the compiler runs: it differentiates, simplifies, solves and integrates, and
folds the answer into the binary as an ordinary value, so none of it costs the
finished program anything. Dense and sparse linear algebra, iterative and direct
solvers, and reference-counted collections come with the language.

Start with the user pages; the design and compiler sections are for
contributors.

## Use the language

- [Getting started](user/getting_started.md)
- [Language guide](overview/buchar_ai_guide.md)
- [Diagnostics and error codes](user/diagnostics_and_pitfalls.md)
- [Current limits](user/current_limits.md)
- [Examples](../../../examples/buchar/README.md)
- [BUCHAR command line](../../cli/buchar.md)
- [Units and dimensions](reference/units_and_dimensions.md)
- [Builtin lookup](reference/builtins.md)
- [Linear algebra](reference/linear_algebra.md)
- [Finite differences](reference/finite_differences.md)
- [Finite volume elements](reference/finite_volume_elements.md)
- [Plotting](reference/plotting.md)
- [Text formatting](reference/text_formatting.md)
- [Symbolic workflows](user/symbolic_workflows.md)
- [Performance](user/performance.md)
- [Cross-language benchmarks](benchmarks/cross_language/method.md)
- [BUCHAR against itself: solver benchmarks](benchmarks/buchar/method.md)
- [Coming from Python, MATLAB, or Fortran](user/coming_from_python_matlab_fortran.md)
- [BUCHAR style](buchar_style_contract.md)

## Understand the design

- [Language contract](language_contract.md)
- [Decisions](decisions.md)
- [Language overview](overview/language_overview.md)
- [Implementation status](overview/implementation_status.md)
- [Standard-library module tree](stdlib_module_tree.md)
- [Known limitations for compiler development](tests/known_limitations.md)
- [Implementation constraints](implementation_constraints.md) - standing rules
  for changing BUCHAR's semantics, lowering and runtime

## Work on the compiler

- Frontend: [pipeline overview](overview/pipeline_overview.md),
  [source map](overview/source_map.md), and
  [generated and handmade files](overview/generated_and_handmade_files.md)
- Grammar: [overview](grammar/grammar_overview.md),
  [reference](grammar/grammar_reference.md),
  [rule reference](grammar/grammar_rules_reference.md),
  [includes and modules](grammar/includes_and_modules.md),
  [lexical conventions](grammar/lexical_conventions.md), and
  [syntax-to-AST mapping](grammar/syntax_to_ast_mapping.md)
- AST: [overview](ast/ast_overview.md), [node reference](ast/ast_node_reference.md),
  and [construction patterns](ast/ast_construction_patterns.md)
- Semantics: [overview](semantics/semantic_overview.md),
  [passes](semantics/semantic_passes_reference.md),
  [context](semantics/semantic_context_usage.md),
  [rules](semantics/semantic_rules_reference.md),
  [hooks](semantics/semantic_hooks_reference.md), and
  [dynamic/hardcoded parity](semantics/dynamic_vs_hardcoded_semantics.md)
- Lowering: [overview](lowering/lowering_overview.md),
  [AST-to-BIR rules](lowering/ast_to_bir_rules_reference.md),
  [opcodes](lowering/lowering_opcode_reference.md),
  [hooks](lowering/lowering_hooks_reference.md),
  [hardcoded lowering](lowering/hardcoded_lowering_reference.md),
  [dynamic lowering](lowering/dynamic_lowering_reference.md), and
  [parity](lowering/dynamic_vs_hardcoded_lowering.md)
- Runtime: [helpers](runtime/runtime_helpers.md),
  [builtins](runtime/builtin_procedures_and_functions.md),
  [units and linkage](runtime/units_and_linkage.md),
  [SuperLU packaging](runtime/superlu_provider_packaging.md), and
  [oneMKL PARDISO packaging](runtime/onemkl_provider_pack.md)
- Testing: [validation reference](tests/validation_reference.md) and
  [golden harness](tests/golden_harness_reference.md)
