# BUBAS Lowering Overview

BUBAS lowering turns a line-numbered BASIC-style AST into BIR. The central design
is a state-machine dispatch loop: each source line becomes a block, and control
flow statements update a program counter before branching back to dispatch.

## Sources of Truth

* `languages/bubas/lowering/src/package.cpp`
* `languages/bubas/lowering/src/bir_lowerer.cpp`
* `languages/bubas/lowering/src/lowering_engine.cpp`
* `languages/bubas/lowering/src/dynamic_lowerer.cpp`
* `languages/bubas/lowering/src/context.cpp`
* `include/bucle/compiler/lowering/context.hpp`
* `docs/languages/bubas/bubas_state_machine.md`
* `docs/done.md`
* `docs/to-do.md`

## Important Source Boundary

There is no stable `languages/bubas/lowering/bubas_lower.json` file. The stable
lowering package is currently hand-materialized in `src/package.cpp`.

Agents should not waste time searching for a BUBAS lowering JSON authority in the
stable tree. Use `package.cpp`, `bir_lowerer.cpp`, shared lowering ops, and tests.

## Current Coverage

BUBAS lowering currently covers:

* numeric and string literals;
* numeric and string variables;
* numeric arithmetic, comparisons, boolean-style `and`/`or`/`not`;
* string concatenation and string comparison;
* `LET`, `PRINT`, `STOP`;
* `IF ... THEN`;
* `GOTO`, `GOSUB`, `RETURN`;
* `FOR` / `NEXT`;
* `DIM` and numeric array access;
* `CHR$`, `STR$`, `CODE`, and `VAL`.

Open items from `docs/to-do.md` include `DEF FN`, `INPUT`, math functions, `RND`,
runtime error handling, and remaining runtime polish.

## Data Model

BUBAS does not currently depend on a rich semantic context. Its lowering uses
shared `LoweringContext` fields for named numeric slots, string slots, arrays,
string flags, state-machine program counter, GOSUB stack, FOR loop records, and
the entry-block alloca insertion point.
