# BUBAS Dynamic vs Hardcoded Lowering

## Sources of Truth

* `languages/bubas/lowering/bubas_lower.json` — canonical contract; single source for both pipelines
* `languages/bubas/lowering/src/package.cpp` — generated; dynamic pipeline registry
* `languages/bubas/lowering/src/lowering_engine.cpp` — generated; hardcoded `GeneratedLowerer` dispatch
* `languages/bubas/lowering/src/dynamic_lowerer.cpp` — registers the dynamic lowerer
* `src/compiler/lowering/ops/lower_ops.cpp` — shared `impl_*` op implementations
* `tests/bubas/harness/run_compile.py`
* `docs/languages/bubas/bubas_state_machine.md`

## Current Parity Model

Both pipelines are driven from the same `bubas_lower.json` source of truth:

* **hardcoded mode** — `generated_lower_entry()` in `lowering_engine.cpp` drives
  a `GeneratedLowerer` dispatch class that calls `impl_*` ops from `lower_ops.hpp`;
* **dynamic mode** — `LoweringInterpreter` interprets the prebuilt package from
  `package.cpp` and calls the same shared `impl_*` ops.

`BirLowererVisitor` in `bir_lowerer.cpp` is a retained reference implementation
but is no longer called by either pipeline path.

Both paths must produce identical BIR and downstream artifacts. This is especially
important for state-machine fields such as `pcSlot`, `gosubStk`, `gosubSp`,
`smDispatch`, `smNextLine`, `allocaBlock`, and `forLoops` — all owned by
`bubas::lowering::Context` (SEP-3c).

## Required Update Points

For every new BUBAS lowering feature:

1. add the nodeHook to `languages/bubas/lowering/bubas_lower.json`;
2. run `bucle gen --language bubas --lower on` and `bucle submit --language bubas --what lowering`;
3. add or update shared `impl_*` op code in `lower_ops.hpp/.cpp`;
4. update `validator.cpp`, `interpreter.cpp`, and `emit_lower_package.cpp` (P3 rule);
5. add or update compile parity tests.

## Validation Standard

Use `python tests/bubas/harness/run_compile.py`. It is the relevant gate because BUBAS
semantic output is intentionally sparse and the important equivalence is at BIR,
LLVM IR, object/executable, and stdout levels.

Known future feature phases from `docs/to-do.md` are `INPUT`, math functions,
`RND`, and runtime error handling. Each must preserve dynamic and hardcoded
equivalence from the first implementation step.
