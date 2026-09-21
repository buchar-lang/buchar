<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Units and Linkage

BUCHAR source-level imports use `import a.b.name;`. The parser builds
`UsesDeclarationASTNode`; semantic and compile integration decide how imported
unit files are resolved and compiled.

## Current Standard Library

`languages/buchar/stdlib/` is a subject tree (BUCHAR/7-4). Unit systems and
their conversion bridges live under `physics/units/`:

* `physics/units/si_prefixes.bu`
* `physics/units/si_units.bu`
* `physics/units/cgs_units.bu`
* `physics/units/gaussian_cgs_units.bu`
* `physics/units/abs_fps_units.bu`
* `physics/units/grav_fps_units.bu`
* `physics/units/conv/` - the direct conversion bridges, such as
  `cgs_si_conv.bu`

Numerical modules live under `math/`: `linalg.bu` and `sparse.bu`.

A module's name is its path in that tree (BUCHAR/3-12):
`import physics.units.si_units;` and `import math.sparse;`. Resolution joins
the path under the importing file's own directory first, then under the library
root. The modules of one program must have distinct file names, because each
unit is compiled to an object named by its file name alone.

## Linkage Contract

BUCHAR follows the shared BUCLE rule that unit/module compilation must preserve
dynamic and hardcoded parity. Runtime helpers materialized into modules must not
cause duplicate external definitions when linked with a program object.

## Development Rule

Do not implement BUCHAR module behavior by special-casing generated parser or
lowering output. Use the provider, semantic, lowering, and runtime extension
points already present in the language tree and shared compiler pipeline.
