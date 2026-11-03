<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Includes and Modules

Pascalli has two distinct module concepts:

* grammar modules included by the root `.bg` file
* Pascalli language units parsed and compiled through the `uses` mechanism

## Grammar Includes

Source file:

* `languages/pascalli/grammar/pascalli.bg`

The root grammar includes:

```text
modules/pascalli_arithmetics.bg
modules/pascalli_conditionals.bg
modules/pascalli_constants.bg
modules/pascalli_declarations.bg
modules/pascalli_labels.bg
modules/pascalli_loops.bg
modules/pascalli_parameters.bg
modules/pascalli_procedures.bg
modules/pascalli_statements.bg
modules/pascalli_types.bg
modules/pascalli_values.bg
modules/pascalli_variables.bg
```

The include path is declared in `languages/pascalli/manifest.json`:

```text
languages/pascalli/grammar/modules
```

## Program and Unit Start Forms

The root start rule accepts either:

```text
program ... .
unit ... .
```

Program AST root:

* `ProgramDeclarationASTNode`

Unit AST root:

* `UnitDeclarationASTNode`

## Language Units

Language unit behavior is implemented outside the grammar by semantic and
compile orchestration code.

Canonical sources:

* `languages/pascalli/sem/src/module_resolution_pass.cpp`
* `languages/pascalli/interface/src/pascalli_control_panel.cpp`
* `src/cli/cmd/compile_engine.cpp`
* `docs/references/llvm/unit_module_linkage.md`

`ModuleResolutionPass` resolves `uses` clauses, discovers sibling unit files,
detects cycles, parses units through the Pascalli provider, and injects
interface declarations into `sem::Context`.

## Dynamic and Hardcoded Note

Current Pascalli unit parity depends on a dynamic bridge pass plus hardcoded
unit compilation for unit files. Unit files require C++ file-I/O behavior and
are compiled through the hardcoded provider path even when the outer program is
compiled in dynamic mode.
