<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Language Overview

BUCHAR is a Python-inspired, explicitly typed compiled language for scientific
and numerical workloads. The design contract emphasizes static type checking,
explicit mutability, physical-dimension analysis, symbolic-expression syntax,
and native-code generation through BUCLE's AST, semantic, BIR, and LLVM pipeline.

## Implemented Core

The current language tree implements:

* `let` and `var` value declarations with explicit types and type inference;
* grouped typed declarations such as `var a, b: int = 1, 2;`;
* tuple literals, tuple types, tuple unpacking declarations, and tuple returns;
* `def` functions, formal parameters, return statements, calls, and builtins;
* `if`, `while`, `for`, `break`, `continue`, and `match`;
* module declarations, imports, initialization/finalization blocks, and module
  global state;
* `type` aliases, record declarations, record construction, field access, and
  record mutation rules;
* primitive numeric, boolean, ARC/fixed string, tuple, dynamic-array, list, set,
  quantity, expression, record, and static-array types;
* executable dynamic arrays, lists, and sets with the construction, mutation,
  copying, aggregate/ARC, diagnostic, and module paths covered by the harness;
* physical-dimension declarations, unit declarations, conversion rules,
  `using`, `rebase`, `show`, and quantity dot specifiers;
* language-specific lowering and runtime support for the compiled core.

## Parsed or Draft Surface

Static and dynamic arrays have tested construction, indexing, assignment, copy,
rank, resize, runtime-extent, aggregate, and module coverage. Lists and sets have
active runtime operations and supported composite element/key paths. Broader
slicing, non-owning views, untested collection APIs, and sets of sets remain
outside the implemented surface.
Symbolic operators run at compile time: they are eliminated before ordinary
semantic checking and rendered back to source-shaped code before lowering, so no
symbolic node reaches BIR. Active coverage determines the supported operator
surface.

## Source Boundaries

BUCHAR language policy belongs under `languages/buchar/`. Core BUCLE code may
provide generic generation, semantic, lowering, BIR, and LLVM infrastructure,
but BUCHAR-specific hooks, Tier C opcodes, runtime helpers, and provider wiring
remain in the BUCHAR language tree.

## Naming Conventions

The [BUCHAR Style Contract](../buchar_style_contract.md) is authoritative for
new and substantially changed source. BUCHAR follows lowercase `snake_case`
throughout, uses declaration keywords to signal binding categories, reserves a
leading underscore for module privacy, and requires `ref` at mutating call
boundaries. The summary below records the identifier spelling rules.

### Identifiers

| Kind | Style | Examples |
|---|---|---|
| Variables, parameters | `snake_case` | `mass_kg`, `step_count`, `rms_speed` |
| Functions, procedures | `snake_case` | `compute_force`, `read_data` |
| Type aliases (`type`) | `snake_case` | `particle_state`, `grid_point` |
| Prefix declarations | `snake_case` | `kilo`, `milli`, `micro` |
| Unit declarations | `snake_case` | `meter`, `kilogram`, `atomic_mass_unit`, `light_year` |
| Dim declarations | `snake_case` | `force`, `magnetic_flux_density`, `luminous_flux` |
| Dim-system names | short uppercase acronym | `SI`, `CGS`, `AbsFPS`, `GravFPS` |

Dim-system names (declared with `basedim`, referenced in `using`, `rebase`, `show`,
and `rules`) are proper physical-system names and conventionally written as
uppercase acronyms or short capitalized codes, not snake_case. All other
identifiers follow snake_case.

### Standard library file names

All standard library `.bu` files use `snake_case` with a `.bu` extension. The
`module` declaration inside the file matches the filename stem exactly.

| Kind | Pattern | Examples |
|---|---|---|
| Unit system file | `<system>_units.bu` | `si_units.bu`, `cgs_units.bu`, `abs_fps_units.bu` |
| Prefix file | `<system>_prefixes.bu` | `si_prefixes.bu` |
| Conversion bridge | `<src>_<dst>_conv.bu` | `cgs_si_conv.bu`, `abs_fps_si_conv.bu` |

The `import` statement uses the module path exactly as declared inside the file:

```buchar
import physics.units.si_units;
import physics.units.conv.cgs_si_conv;
```

### Rationale

Lowercase snake_case applies to all ordinary identifiers and file names. Dim-system
names are the single exception because they are physical abbreviations (`SI`,
`CGS`, `FPS`) whose uppercase form is the established international convention
and whose mixed-case variants (`AbsFPS`, `GravFPS`) reflect the abbreviated
qualifier. Using `si`, `cgs`, or `absfps` as system names would obscure their
meaning at call sites (`using si:`, `rebase cgs:`).
