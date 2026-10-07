<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-2 - a top-level `let` of a literal is a constant global

**Commit:** `34838d62` (2026-10-07)

`let BASE: int = 1000000000;` lowered to `global i64 0` stored by `main`, so
`t % BASE` and `t // BASE` in a `def` loaded the global and stayed hardware
`idivq`. It is now `constant i64 1000000000`, `main` stores nothing, and at
`-O 2` the divisor is an immediate the backend turns into a multiply. Pi to
100 000 digits went from 3.13 s to 1.69 s.

## The mechanism

A program's top-level value is promoted to a BIR global by
`GlobalValueLowerer::lower_value`, and its declaration is then lowered in place
by `impl_buchar_lower_value_decl`, which stores into the global as it would into
an alloca. Promotion deliberately never folded a program initializer, because
the in-place store would then have written into a constant.

A module did fold - in intent. `fold_const_init` compared the global's storage
type against `C.B.typeI64()`, `typeF64()` and `typeI1()` by pointer, and BIR does
not intern types: every one of those calls appends a fresh `Type`. No
comparison could hold, so no global, module or program, had ever been folded,
and the module design note (Decision 2 = A) described code that never ran.

## The fix

Two changes in `languages/buchar/lowering/src/lower_ops.cpp`:

- `fold_const_init` tests the storage type by kind and width. A narrow integer
  still declines: its storage is narrower than the I64 initializer kind.
- `lower_value` folds for a program too when the symbol is immutable, and the
  new `folded_constant_global` makes both declaration paths - single and
  grouped - return before lowering the initializer or storing.

A program `var` keeps its store. A `let` whose initializer sem did not fold
keeps it as well: a call, a unary minus (`-42` carries no `constValue`), an
enumerator, an int literal into `float`, a narrow integer, and `complex` all
lower exactly as before.

The type comparison fix revives the module fold as designed: a module's literal
`let` is now a `constant` global and a module `var` with a literal initializer
starts with its value in the data section instead of being stored by
`<module>_init`. Both are the behaviour that note specified.

## Files changed

- `languages/buchar/lowering/src/lower_ops.cpp` - `fold_const_init`,
  `lower_value`, `folded_constant_global`, and the two early returns.
- `tests/buchar/cases/compile/t1177_program_let_literal_constant/` - new, deep:
  `main.bu`, `expected.stdout.txt`, `expected.sem.txt`, `expected.bir`,
  `expected.ll`. Literal `let`s of `int`, `float`, `bool` and a grouped pair are
  `constant` and unstored; a `var` and a call-initialized `let` keep their
  stores; `split` divides by the immediate.
- `docs/todo.md` - the `6-2` entry removed; class L, the defect plan's wave 2
  and the BUCHAR-6 profile paragraph updated; `1-50` added.
- `docs/references/development/logs/buchar-6-2.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build, as
the policy requires; the change is handwritten Tier-C lowering, so no generated
product differs because of it. `out/docs/phase_index.md`.

## Validated

- The reproduction - literal `let`s of each foldable kind, a grouped pair, a
  `var`, read from `def`s - at `-O 0` and `-O 2`: `constant` globals, no store
  in `main`, `sdiv` by the immediate, output unchanged.
- Shapes that must decline - enumerator, `int8`, int literal into `float`,
  `complex`, quantity, call initializer, `-42`, unit-scaled `in kilometer` -
  keep their stores and print exactly what the unfixed Stable tree prints.
- A module's literal `let` is `constant`; a program importing it prints the
  right answer.
- `benchmarks/cross_language/chudnovsky/run.py --digits 100000 --trials 3`:
  BUCHAR 3.126 s on the unfixed Stable tree, 1.689 s on Dev; C++ 0.43-0.45 s;
  digits checked by the driver in both runs.
- `test.py update buchar compile --case t1177_program_let_literal_constant
  --write-missing --deep --build dev`: goldens written through the parity gate.
- `test.py run buchar compile --strategy parity --jobs auto --build dev`:
  1253 passed, 0 failed.
- Stable rebuilt; under parity on `--build stable`, `t1177` 1 passed, every
  `module` case 62 passed, every `global` case 25 passed, 0 failed.
- Dev and Stable rebuilt with no warning; `validate_agent_docs.py` and
  `git diff --check` clean.

No PASCALLI or BUBAS run is owed: the change is in BUCHAR's Tier-C lowering,
which no other language's lowering reaches.

## Remaining risk

- Only what sem folds is folded. `let NEG: int = -42;` and a `let` of an
  enumerator stay writable globals stored by `main`; widening that is sem's
  constant folding, not this lowering.
- An importer still declares a module's constant global as a plain external
  `global`, so `t % BASE` in an importing program loads it and stays a divide;
  only the defining module sees the constant. Checked with a program importing
  a module `BASE`: right answer, `srem` by the loaded value.
- Found while probing, recorded as `1-50`: a dimensioned top-level `let` cannot
  be read from a `def` at all, with a diagnostic blaming a `view`/`ref`
  descriptor. It predates this phase and is unaffected by it.
