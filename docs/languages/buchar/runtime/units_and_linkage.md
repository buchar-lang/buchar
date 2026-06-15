# BUCHAR Units and Linkage

BUCHAR source-level imports use `import module_name;`. The parser builds
`UsesDeclarationASTNode`; semantic and compile integration decide how imported
unit files are resolved and compiled.

## Current Standard Library

`languages/buchar/stdlib/` contains the current BUCHAR standard-library modules
for physical dimensions and unit conversion:

* `si_prefixes.bu`
* `si_units.bu`
* `cgs_units.bu`
* `gaussian_cgs_units.bu`
* `abs_fps_units.bu`
* `grav_fps_units.bu`
* direct conversion bridge files such as `cgs_si_conv.bu`

## Linkage Contract

BUCHAR follows the shared BUCLE rule that unit/module compilation must preserve
dynamic and hardcoded parity. Runtime helpers materialized into modules must not
cause duplicate external definitions when linked with a program object.

## Development Rule

Do not implement BUCHAR module behavior by special-casing generated parser or
lowering output. Use the provider, semantic, lowering, and runtime extension
points already present in the language tree and shared compiler pipeline.
