# BUBAS Implementation Status

BUBAS is implemented through parser, AST, provider, semantic stub/minimal
contract, state-machine lowering with all core statement types, runtime helper
usage, source formatting, parse harness, and compile parity harness. The
remaining open items are string slice and string array operations (`t13`–`t15`).

## Status Sources

* `docs/done.md`
* `docs/todo.md`
* `languages/bubas/`
* `tests/bubas/`
* `tests/harness/python/test.py`
* `tests/bubas/harness/run_parse.py`
* `tests/bubas/harness/run_compile.py`
* `tests/bubas/fmt/run_fmt.py`

## Completed Areas

| Area | Status | Evidence |
| --- | --- | --- |
| grammar and AST | implemented | BUBAS-1/2/3 in `docs/done.md`, `languages/bubas/grammar/`, `languages/bubas/ast/bubas_ast.json` |
| generated frontend and tool wiring | implemented | BUBAS-4 in `docs/done.md`, `languages/bubas/tools/bubas/` |
| parser harness | implemented | BUBAS-5 in `docs/done.md`, `tests/harness/python/test.py bubas frontend` |
| dynamic lowering bootstrap | implemented | BUBAS-6 BIR-infra in `docs/done.md` |
| simple statements | implemented | BUBAS-6 BIR-1 in `docs/done.md` |
| `IF THEN` | implemented | BUBAS-6 BIR-2 in `docs/done.md` |
| state-machine `GOTO` / `GOSUB` / `RETURN` | implemented | BUBAS-6 BIR-3 in `docs/done.md`, `docs/languages/bubas/bubas_state_machine.md` |
| `FOR` / `NEXT` | implemented | BUBAS-6 BIR-4 in `docs/done.md` |
| numeric arrays | implemented | BUBAS BIR-5 in `docs/done.md` |
| ARC-managed string variables/functions | implemented for covered cases | BUBAS BIR-6 in `docs/done.md` |
| `DEF FN` / user-defined functions | implemented | BUBAS BIR-7 in `docs/done.md` |
| `INPUT`, math library, `RND`, error guards | implemented | BUBAS BIR-8 in `docs/done.md` |
| source formatter | implemented | FMT-1/FMT-3/FMT-4 in `docs/done.md`, `languages/bubas/fmt/`, `tests/bubas/fmt/` |

## Current Test Coverage

`tests/bubas/cases/smoke/` contains 15 frontend snapshots (`t01` through
`t15`). `tests/bubas/compile/` contains 18 compile case directories: 15 are
active and 3 contain `harness.skip`.

Compile goldens currently exist for:

* `t01_let_print`, `t03_gosub_return`, `t04_for_next`, `t05_for_step`
* `t06_if_then`, `t07_input_dim`, `t08_def_fn`, `t09_string_ops`
* `t10_expressions`, `t11_numeric_array_2d`, `t12_string_var`
* `t16_input`, `t17_math_funcs`, `t18_rnd`

Known skipped or special cases:

* `tests/bubas/compile/t02_goto/compile_only` — infinite-loop compile-only case.
* `tests/bubas/compile/t13_string_array/harness.skip`
* `tests/bubas/compile/t14_string_slice/harness.skip`
* `tests/bubas/compile/t15_string_array_slice/harness.skip`

The 15 active cases consist of 14 executable stdout-golden cases and the
compile-only `t02_goto` case. `t08_def_fn`, `t16_input`, `t17_math_funcs`, and
`t18_rnd` are active compile/runtime cases.

Formatter test cases: `tests/bubas/fmt/` — 4 golden pairs (hello, for_next, functions, print_sep).

## Remaining Work

| Topic | Status | Source |
| --- | --- | --- |
| string arrays and slices | skipped tests | `tests/bubas/compile/t13_*`, `t14_*`, `t15_*` |

## Validation Expectation

After BUBAS parser changes:

```text
python tests/harness/python/test.py bubas frontend
```

After BUBAS lowering or runtime changes:

```text
python tests/harness/python/test.py bubas compile
```

After BUBAS formatter changes:

```text
python tests/bubas/fmt/run_fmt.py
```

The compile harness compares dynamic and hardcoded modes and checks stdout
against per-case goldens. The scripts under `tests/bubas/harness/` remain
compatibility wrappers around the unified harness.
