# BUBAS Known Limitations

## Sources of Truth

* `docs/to-do.md`
* `docs/done.md`
* `tests/bubas/compile/*/harness.skip`
* `tests/bubas/compile/*/compile_only`

## Open Feature Phases

`docs/to-do.md` lists these remaining BUBAS implementation phases:

* BIR-7 `DEF FN` user-defined functions;
* BIR-8 `INPUT` and runtime polish;
* math functions backed by libm;
* `RND`;
* BASIC runtime error handling for cases such as `NEXT` without `FOR` or
  `RETURN` without `GOSUB`.

## Skipped Compile Programs

Current skipped compile tests:

* `tests/bubas/compile/t13_string_array/`
* `tests/bubas/compile/t14_string_slice/`
* `tests/bubas/compile/t15_string_array_slice/`
* `tests/bubas/compile/t08_def_fn/`

These have parse goldens but are not part of compile validation yet.

## Compile-Only Program

`tests/bubas/compile/t02_goto/` contains `compile_only` because it represents an
infinite loop. The compile harness treats successful compilation in both modes as
the relevant parity check.

## Runtime Approximation

The C runtime and LLVM-materialized runtime differ in the detail of BUBAS comma
tab handling: the C helper tracks 14-column tab zones, while the LLVM helper uses
a tab-character approximation. Treat this as a runtime polish area if exact ZX
Spectrum output layout becomes a requirement.
