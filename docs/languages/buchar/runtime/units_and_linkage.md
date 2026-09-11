# BUCHAR Units and Linkage

BUCHAR source-level imports use `import module_name;`. The parser builds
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

A module's name is still its bare filename, so the tree does not change how a
module is imported: `import si_units;` and `import sparse;` are unchanged.
Resolution searches the importing file's own directory first, then every
subdirectory of the library root; two files sharing one basename are refused
rather than resolved by directory order.

## Linkage Contract

BUCHAR follows the shared BUCLE rule that unit/module compilation must preserve
dynamic and hardcoded parity. Runtime helpers materialized into modules must not
cause duplicate external definitions when linked with a program object.

## Development Rule

Do not implement BUCHAR module behavior by special-casing generated parser or
lowering output. Use the provider, semantic, lowering, and runtime extension
points already present in the language tree and shared compiler pipeline.
