<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-97 - a float literal past the normal range is a "syntax error"

**Commit:** `ce0cac7a` (2026-11-15)

**Kind:** fix

**Features:** none

`print(1.e-310);` and `print(1.e400);` were refused with `Syntax error
(unexpected '1.e-310' while matching not_expr)` on Dev and Stable, reproduced at
`9198610ae`. The cause was in core, not in BUCHAR: the AST generator's template
for a `double` field converted the lexeme with `std::stod`, which throws
`out_of_range` for a subnormal result as well as for an overflow, and
`CodeParser` reports any exception during the parse as a syntax error at the
deepest token. All three languages carry such a field, so PASCALLI's
`1.0e-310` and BUBAS's `1.0E-310` failed the same way. The maintainer asked for
BUBAS's refusal to be fixed here rather than queued.

## What changed

- **The conversion.** `field_descriptor_double.tpl` converts with
  `std::strtod`, which never throws: a subnormal literal is its value
  (`1.e-310`, `4.9406564584124654e-324`), one below the smallest subnormal is
  its correctly rounded value, zero (`1e-400`), and one past the largest double
  reads as infinity. The same setter is what `cloneSubtree` round-trips a
  literal through, so cloning a subnormal no longer throws either.
- **The refusal.** Core's `infer_number_type_and_const` refuses an infinite
  real literal at the literal, under the neutral key
  `sem.real-literal-out-of-range`: "floating-point literal 1.e400 is out of
  range (the largest is 1.7976931348623157e308)". PASCALLI reaches it as is.
- **A whole number past the largest float (DG-5-38-C).** `1e400` denotes an
  integer past int64, and DG-5-38-C already says a real-spelled whole number
  fills a `bigint` slot as `1.5e3` fills an `int`. So where the language
  declares an arbitrary-precision integer, core types such a literal as one
  and records it in `unresolvedIntegerLiterals`, exactly as it does an integer
  literal past int64: BUCHAR claims it in a `bigint` slot or beside a `bigint`
  operand, and its root check refuses the rest. `buchar_refuse_wide_literal`
  gives a real-spelled one core's floating-point message instead of the
  integer one. A literal whose exponent saturates the lexeme reader
  (`1e100000`) keeps no digits and is refused by core directly.
- **Reported once.** An unclaimed wide literal beside an operand that is not a
  `bigint` had the operator's mismatch reported on top of its own refusal:
  `x * 99999999999999999999` with `x: float` added *no operator '*' between
  'float' and 'bigint'*, and `let k: int = 2 * 99999999999999999999` added
  *cannot initialize 'int' from 'bigint'* - on Stable before this phase. A
  real-spelled literal reaches the same path more naturally (`x * 1e400`), so
  `buchar_claim_wide_literal_operands` now types the operand and the operation
  `error`, as a slot already types the value, and the literal is reported once.
- **The code.** BUCHAR maps the key to the new code `B0110`, with its error
  page.
- **BUBAS.** BUBAS has no number-typing step - `NumberASTNode` reaches
  lowering through `bubas_semantic_filter` alone - so with the conversion fixed
  `10 PRINT 1.0E400` printed `inf`. The filter now refuses an infinite literal
  with the same message, and the operation over it reports nothing more.

## Coverage

- `t1446_float_literal_subnormal_and_wide`: subnormal literals and arithmetic
  on one, the smallest subnormal, an underflow to zero, the largest double,
  and `1e400`, `wide * 1.5e400` and `-2.5e400` as `bigint` values.
- `t1447_float_literal_out_of_range`: the refusal in `print`, `float` and
  `int` slots, beside a `float` and an `int` operand, the saturated exponent,
  and the integer literal beside a `float` and an `int` operand - one
  diagnostic each.
- `err_b0110_bad`, `err_b0110_good`: the error page's pair.
- PASCALLI `real_literal_subnormal` and `real_literal_out_of_range_error`:
  core's direct path, in a language with no arbitrary-precision integer.
- BUBAS `t129_number_literal_subnormal` and
  `t130_number_literal_out_of_range_error`: the filter's refusal.

## Files changed

- **Core:** `src/gen/templates/ast/field_descriptor_double.tpl`;
  `src/compiler/sem/ops/sem_ops.cpp`.
- **Language:** `languages/buchar/sem/src/json_hooks.cpp`;
  `languages/buchar/diagnostics/buchar_diagnostics.json`;
  `languages/bubas/sem/src/semantic_filter_pass.cpp`; submitted
  `languages/buchar/ast/src/buchar_literals.cpp`,
  `languages/pascalli/ast/src/pascalli_values.cpp` and
  `languages/bubas/ast/src/bubas_values.cpp`.
- **Tests:** the eight new cases above; `tests/docs/shipped_docs.py` and
  `tests/packaging/image_baseline_buchar.txt` list the new page.
- **Documentation:** `docs/languages/buchar/authoring/errors/B0110_master.md`
  and its rendered `docs/languages/buchar/errors/B0110.md`; the error index in
  `docs/languages/buchar/user/diagnostics_and_pitfalls.md`; `docs/todo.md`
  loses this phase.

## Generated files regenerated

Dev was regenerated for all three languages and rebuilt before the first Dev
build of the phase. After the template change Dev was rebuilt, regenerated and
rebuilt again; `bucle submit --what all` moved exactly the `std::stod` line of
the three submitted AST files and nothing else. `render_snippet_docs.py` wrote
the B0110 page and the error index row.

## Validated

- Dev and Stable builds: no warnings.
- `test.py diagnose --build dev` and `--build stable`, every suite under
  `parity`, before the BUBAS change: PASCALLI frontend 93 and compile 378,
  BUBAS frontend 33 and compile 150, BUCHAR frontend 209 and compile 1885
  passed, and regeneration idempotence passed. No existing golden moved.
- After the BUBAS change, both BUBAS suites under `parity` on Dev and Stable:
  frontend 33 and compile 152 passed; regeneration idempotence for all three
  languages.
- The symbolic cases that fold to a non-finite value (`t540`, `t637`) pass:
  the symbolic VM refuses such a result as `B0107` before any literal is
  rendered, so no infinite literal reaches number typing.
- `check_diagnostic_codes.py` (110 codes), `render_snippet_docs.py --check`,
  `validate_agent_docs.py`, `check_doc_closure.py`,
  `check_license_headers.py`, `git diff --check`.

## Remaining risk

- `B0110` was taken as the registry's next code in sequence; a code issued in
  another worktree meanwhile would collide at merge.
- The two `B0110` lines of `tests/packaging/image_baseline_buchar.txt` were
  written by hand beside `B0109`; no install image was built, so
  `check_install_image.py` did not run.
- A literal below the smallest subnormal rounds to zero without a word, as the
  correctly rounded value; no language warns about it.
- The once-only rule widened the phase: an integer literal past int64 beside a
  non-`bigint` operand no longer reports the operator's or the slot's
  mismatch. No existing golden carried that second error.
- A BUBAS line number past the largest double now reads as infinity rather
  than throwing, and `line_value` casts it to an integer, which is undefined;
  a finite one past int64 already was.
