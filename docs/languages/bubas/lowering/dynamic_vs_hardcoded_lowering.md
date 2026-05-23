# BUBAS Dynamic vs Hardcoded Lowering

## Sources of Truth

* `languages/bubas/lowering/src/package.cpp`
* `languages/bubas/lowering/src/bir_lowerer.cpp`
* `languages/bubas/lowering/src/dynamic_lowerer.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`
* `tests/harness/python/test.py`
* `tests/harness/python/bubas_compile.py`
* `docs/languages/bubas/bubas_state_machine.md`

## Current Parity Model

BUBAS currently has two operational lowering implementations:

* hardcoded mode uses `BirLowererVisitor`;
* dynamic mode interprets the prebuilt package and calls shared lowering ops.

Both paths must produce identical BIR and downstream artifacts. This is especially
important for state-machine fields such as `pcSlot`, `gosubStk`, `gosubSp`,
`smDispatch`, `smNextLine`, `allocaBlock`, and `forLoops`.

## Required Update Points

For every new BUBAS lowering feature:

1. update `languages/bubas/lowering/src/package.cpp`;
2. update hardcoded visitor behavior in `bir_lowerer.cpp` if the visitor remains
   the hardcoded execution path;
3. update or add shared `impl_*` op code in `lower_ops.hpp/.cpp`;
4. update `validator.cpp`, `interpreter.cpp`, and `emit_lower_package.cpp`;
5. add or update compile parity tests.

## Validation Standard

Use `python tests/harness/python/test.py bubas compile`. It is the relevant gate because BUBAS
semantic output is intentionally sparse and the important equivalence is at BIR,
LLVM IR, object/executable, and stdout levels.

Known future feature phases from `docs/to-do.md` are `DEF FN`, `INPUT`, math
functions, `RND`, and runtime error handling. Each must preserve dynamic and
hardcoded equivalence from the first implementation step.
