# BUBAS Golden Harness Reference

## Sources of Truth

* `tests/bubas/programs/`
* `tests/bubas/golden/`
* `tests/bubas/compile_golden/`
* `tests/bubas/harness/run_parse.py`
* `tests/bubas/harness/run_compile.py`
* `tests/bubas/harness/update_golden.py`

## Program Set

The BUBAS test programs are `tests/bubas/programs/t01_*.bas` through
`t15_*.bas`. Parse goldens exist under `tests/bubas/golden`.

Compile goldens currently exist for:

* `t01_let_print`
* `t03_gosub_return`
* `t04_for_next`
* `t05_for_step`
* `t06_if_then`
* `t07_input_dim`
* `t09_string_ops`
* `t10_expressions`
* `t11_numeric_array_2d`
* `t12_string_var`

## Markers

Marker files live beside `.bas` files:

* `<name>.skip` excludes a program from the compile harness.
* `<name>.compile_only` compiles in both modes but does not require execution to
  terminate.

Current markers:

* `t02_goto.compile_only` - infinite loop case.
* `t13_string_array.skip`
* `t14_string_slice.skip`
* `t15_string_array_slice.skip`

## Updating Goldens

Parse goldens:

```powershell
python tests/bubas/harness/update_golden.py --write-missing
```

Compile goldens:

```powershell
python tests/bubas/harness/run_compile.py --write-golden
```

Only update goldens after confirming the behavior change is intentional and both
dynamic and hardcoded compile outputs agree.
