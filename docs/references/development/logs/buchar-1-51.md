<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-51 - an integer literal is read from its digits, not through a `double`

**Commit:** `d67364fd` (2026-10-10)

`let a: int = 9007199254740993;` printed `9007199254740992`, and
`9223372036854775807` printed `-9223372036854775808`: every integer literal's
value was read from `NumberLiteralASTNode::value`, a `double` filled by
`std::stod`, so it rounded past 2^53 and, at 2^63, left the range a conversion
back to `int64` is defined on. Silent, on Dev and Stable, at every level. Found
by `BUCHAR/1-49`.

## Decision

The gate was recorded as an AST contract question. The maintainer resolved
three gates, now in `docs/languages/buchar/design_visions_and_plans.md`,
*Numeric literals*:

- **DG-1-51-A (A).** No AST change. The exact integer is read from the
  literal's `text`, which the node already carried, through one core reader.
- **DG-1-51-B.** An integer literal past `int64` is refused at the literal, in
  every context, until `BUCHAR/5-36` lifts it for `bigint`. The paths that
  phase must change are recorded under DG-5-36-C in its specification.
- **DG-1-51-C.** Where nothing else decides, the spelling decides: a decimal
  point or an exponent makes a `float`, digits alone an `int`. A declared type
  decides instead, and a real-spelled literal whose value is a whole number in
  the slot's range is a value of the slot's integer type: `let n: int = 1.5e3;`
  is 1500, and `let x := 1e3;` is now a `float`.

The maintainer accepted the class-K overlap with `1-57` in wave 3 and resolves
it at integration.

## Where the precision was lost

Not in the AST, which kept the exact spelling in `text`, but in three shared
core functions that read `value`: `impl_sem_infer_number_type_and_const` and
`impl_sem_set_const_literal` in `src/compiler/sem/ops/sem_ops.cpp`, and
`impl_emit_number_const` in `src/compiler/lowering/ops/lower_ops.cpp`. PASCALLI
uses the first and third, so it carried the same defect. The `Int` arm of
`impl_sem_set_const_literal` is reached by no language and was left alone.
BUBAS types its literals in its own pass.

## The repair

- **The reader.** `sem::helpers::readNumberLexeme` reads a decimal lexeme
  (`digits [. digits] [e [+|-] digits]`) by string arithmetic and answers
  `Exact` with the `int64`, `NotIntegral`, `OutOfRange`, or `Malformed`. It also
  reports whether the spelling is a real one. `evaluateIntegerConstant` uses it
  in place of `from_chars` followed by the `double`.
- **Typing (core).** The literal-typing op types by spelling, with the exponent
  now counting as a real spelling beside the point. It takes an integer's value
  from the lexeme, and reports `integer literal N is out of range (the largest
  is 9223372036854775807)` and types the literal `error` for an integer spelling
  past `INT64_MAX`. An unrecognised lexeme keeps the old `double` reading.
- **Lowering (core).** An integer-typed literal is emitted from the lexeme;
  only a `float` uses `value`.
- **The declared type (BUCHAR).** `buchar_check_real_literal_in_int_slot`, in
  `json_hooks.cpp`, is consulted first by `buchar_check_narrow_int_literal`,
  which every expected-type position already calls. It retypes a real-spelled
  literal, and a unary `+`/`-` over one, to the slot's integer type when the
  value fits, or reports `value 1.5e3 is out of range for 'int8' (-128 to 127)`.
  A fractional value falls through to the ordinary mismatch. Two positions
  never reached that function and now call the new one directly: a list or set
  element (bracket literal and `list[T](...)` / `set[T](...)`), and a call
  argument. The core `validate_call_arguments` refuses a `float` argument by
  kind before BUCHAR's own argument pass runs, so the new
  `hook_buchar_real_literal_call_arguments` runs immediately before it in the
  `call_type` rule of `buchar_sem.json`. By-reference parameters are skipped.

Both pipelines call the same core ops and the same hooks, and the new JSON step
is emitted into the generated hardcoded pass, so dynamic and hardcoded agree by
construction. BUCHAR's `lower_ops.cpp` (class L) was not touched: the generic
unary op picks integer subtraction from the retyped unary node.

## Files changed

- `include/bucle/compiler/sem/helpers.hpp`, `src/compiler/sem/helpers.cpp` -
  `NumberLexeme`, `readNumberLexeme`; `evaluateIntegerConstant` reads through it.
- `src/compiler/sem/ops/sem_ops.cpp` - literal typing by spelling, exact value,
  out-of-range diagnostic.
- `src/compiler/lowering/ops/lower_ops.cpp` - `impl_emit_number_const` emits an
  integer from the lexeme.
- `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` - the
  real-literal arm, its list/set element calls, the call-argument hook and its
  registration.
- `languages/buchar/sem/buchar_sem.json` - the hook step before
  `validate_call_arguments`.
- `languages/buchar/sem/src/passes.cpp`, `languages/buchar/sem/src/package.cpp`
  - submitted products of that JSON.
- `tests/buchar/cases/compile/t1219_integer_literal_exact/` - new, stdout,
  heap-balanced: exact literals above 2^53 and at `INT64_MAX`, inference by
  spelling, and a real-spelled literal in a declaration, assignment, return,
  argument, field default, record constructor, `array`, `dynarray`, `list`,
  `set`, `assoc` and tuple.
- `tests/buchar/cases/compile/t1220_integer_literal_out_of_range/` - new,
  expected error: an over-wide integer literal in `int`, inferred, `float` and
  negated positions.
- `tests/buchar/cases/compile/t1221_real_literal_integer_slot_errors/` - new,
  expected error: fractional values, out-of-range whole values (signed,
  unsigned, narrow, argument), and `1e3 + 1`.
- `tests/buchar/cases/compile/ai275_numeric_literals/`,
  `tests/buchar/cases/compile/ai276_numeric_literals/` - guide snippets.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md`,
  `docs/languages/buchar/overview/buchar_ai_guide.md` (rendered) - the
  literal-typing rule under *Scalar values and inference*.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-51-A to -C.
- `docs/references/phases/buchar-5-36.md` - DG-5-36-C: where the refusal lives
  and what lifting it touches.
- `docs/todo.md` - `1-51` removed from the queue, classes H and L, and the wave
  table. `1-52` constrained (a `uint64` literal at or above 2^63 is now refused
  rather than wrapped), `5-36` pointed at its record, and `1-64` added.
- `docs/references/development/logs/buchar-1-51.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build;
`bucle gen --language buchar` after the JSON change, then
`bucle submit --language buchar --what all`: of the 66 promoted files only
`passes.cpp` and `package.cpp` changed. Guide rendered with
`render_snippet_docs.py`. `out/docs/phase_index.md`.

## Validated

- Before the change, on Stable: the reproduction prints `...992` and
  `-9223372036854775808`; `let x: int = 1e20;` printed `-9223372036854775808`;
  `let x := 1e3;` was an `int`; `let x: int = 1.5e3;` was refused.
- After it, Dev: the reproduction prints `9007199254740993`,
  `9223372036854775807` and `9007199254740993`. The IR for `t1219` carries
  `i64 9007199254740993` and `i64 9223372036854775807`.
- New cases: golden updates passed their parity gate; dynamic and hardcoded on
  Dev and Stable, 5 passed.
- `test.py run buchar compile --strategy hardcoded --build dev` before the new
  cases: 1295 passed, 0 failed.
- `--strategy parity --build dev`: BUCHAR compile 1300, BUCHAR frontend 201,
  PASCALLI compile 264, PASCALLI frontend 79, BUBAS compile 145, BUBAS frontend
  30 - all passed, 0 failed.
- Stable rebuilt from the submitted tree: BUCHAR compile parity 1300, BUCHAR
  frontend hardcoded 201, PASCALLI compile hardcoded 264, BUBAS compile
  hardcoded 145 - all passed, 0 failed.
- `t1219` and `t1221` were extended afterwards with the record, array,
  `dynarray`, `assoc`, tuple and `1e3 + 1` positions, and re-passed parity on
  Dev and Stable.
- Dev and Stable builds without warnings;
  `test.py idempotence --language buchar --build dev`: OK, 66 indexed files
  match the stable tree. `validate_agent_docs.py` and `git diff --check`:
  clean.

## Remaining risk

- **Language change.** `1e3` without a point was an `int` and is now a `float`.
  No case, example or library file used one in an integer position - the
  occurrences are `prefix`/`unit` scales, comments and strings - but user code
  that did is now refused, with the ordinary mismatch.
- **`int64`'s minimum** cannot be written as one literal:
  `-9223372036854775808` is refused (DG-1-51-B); `-9223372036854775807 - 1`
  works. The same refusal means a `uint64` value at or above 2^63 has no literal
  until `1-52` decides.
- **Core change, all three languages.** A PASCALLI or BUBAS integer literal
  past `INT64_MAX` is now a diagnostic where it wrapped, and an exponent-spelled
  PASCALLI literal is now `real`. Neither corpus contains one.
- **Only a literal adapts.** `let n: int = 1e3 + 1;` is refused; that is
  DG-1-51-C, and it is pinned by `t1221`.
- **Unchanged readers of `value`.** The symbolic VM still builds terms from the
  `double`, so `@simplify(9007199254740993 + 0)` prints `...992` - recorded as
  `1-64`. PASCALLI's array and subrange bounds, BUCHAR module resolution's
  imported literal dimensions, and the `for` step's sign still read `value`;
  each is a small dimension or a sign.
- **Class overlap.** This phase entered class K (core `lower_ops.cpp` and sem
  ops), beside `1-57` in worktree B; the maintainer accepted the overlap.
- Case numbers `t1219`-`t1221` and `ai275`-`ai276` are free in both worktrees
  at the time of writing.
- Reproductions: `local/playground/buchar/1-51/` (untracked).
