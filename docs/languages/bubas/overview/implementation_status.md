# BUBAS Implementation Status

BUBAS is implemented through parser, AST, provider, semantic stub/minimal
contract, state-machine lowering, runtime helper usage, parse harness, and
compile parity harness. It is not complete; `docs/to-do.md` still tracks BIR-7
and BIR-8 work.

## Status Sources

* `docs/done.md`
* `docs/to-do.md`
* `languages/bubas/`
* `tests/bubas/`
* `tests/bubas/harness/run_parse.py`
* `tests/bubas/harness/run_compile.py`

## Completed Areas

| Area | Status | Evidence |
| --- | --- | --- |
| grammar and AST | implemented | BUBAS-1/2/3 in `docs/done.md`, `languages/bubas/grammar/`, `languages/bubas/ast/bubas_ast.json` |
| generated frontend and tool wiring | implemented | BUBAS-4 in `docs/done.md`, `languages/bubas/tools/bubas/` |
| parser harness | implemented | BUBAS-5 in `docs/done.md`, `tests/bubas/harness/run_parse.py` |
| dynamic lowering bootstrap | implemented | BUBAS-6 BIR-infra in `docs/done.md` |
| simple statements | implemented | BUBAS-6 BIR-1 in `docs/done.md` |
| `IF THEN` | implemented | BUBAS-6 BIR-2 in `docs/done.md` |
| state-machine `GOTO` / `GOSUB` / `RETURN` | implemented | BUBAS-6 BIR-3 in `docs/done.md`, `docs/languages/bubas/bubas_state_machine.md` |
| `FOR` / `NEXT` | implemented | BUBAS-6 BIR-4 in `docs/done.md` |
| numeric arrays | implemented | BUBAS BIR-5 in `docs/done.md` |
| ARC-managed string variables/functions | implemented for covered cases | BUBAS BIR-6 in `docs/done.md` |

## Current Test Coverage

`tests/bubas/programs/` contains `t01` through `t15`.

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

Known skipped or special cases:

* `t02_goto.compile_only` marks an infinite-loop compile-only case.
* `t13_string_array.skip`
* `t14_string_slice.skip`
* `t15_string_array_slice.skip`

## Remaining Work

| Topic | Status | Source |
| --- | --- | --- |
| `DEF FN` lowering | remaining BIR-7 | `docs/to-do.md` |
| `INPUT` runtime behavior | remaining BIR-8 | `docs/to-do.md`; BIR-5 notes say `INPUT` line is currently a no-op |
| math library runtime polish | remaining BIR-8 | `docs/to-do.md` |
| `RND` | remaining BIR-8 | `docs/to-do.md` |
| BASIC runtime errors | remaining BIR-8 | `docs/to-do.md` |
| string arrays and slices | skipped tests | `tests/bubas/programs/t13_*`, `t14_*`, `t15_*` |

## Validation Expectation

After BUBAS parser or lowering changes:

```text
python tests/bubas/harness/run_parse.py
python tests/bubas/harness/run_compile.py
```

The compile harness compares dynamic and hardcoded modes and checks stdout
against goldens when present.
