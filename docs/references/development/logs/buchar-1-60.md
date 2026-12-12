<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-60 - `xor`, `nand`, `shl`/`<<` and `shr`/`>>`

**Commit:** `c805341f` (2026-10-11)

BUCHAR had no bitwise operator and no shift: `and`, `or` and `not` took `bool`
only, and programs built bits from `% 2` and `// 2`. The phase adds `xor`,
`nand`, `shl` (also `<<`) and `shr` (also `>>`), widens `and`, `or` and `not` to
integers, and moves the comparisons above the logical words. Core's shifts,
which PASCALLI already used, were LLVM poison for a count outside 0..63; the
count now has one meaning in every language. Specification:
`buchar-1-60.spec.md`, beside this log.

## Decisions

All six gates were resolved by the maintainer. A to E are recorded in
`docs/languages/buchar/design_visions_and_plans.md`, *Bitwise words and
shifts*; F in `docs/visions.md`, beside DG-1-52-B.

- **DG-1-60-A:** `and`, `or`, `xor`, `nand`, `not` are logical on `bool` and
  bitwise on integers; an integer and a `bool` never combine.
- **DG-1-60-B:** loosest to tightest `or`, `xor`, `and`/`nand`, prefix `not`,
  comparisons, `is`, shifts, `+ -`, `* / // % ><`, `^`, unary `-`.
- **DG-1-60-C:** Go's rule. A count of 64 or more saturates; a negative count
  is a compile error where the source states it and a runtime error otherwise.
  `shr` is arithmetic on a signed value and logical on an unsigned one.
- **DG-1-60-D:** the narrow join, and a result narrower than 64 bits reduced to
  its width, so `not b` for a `uint8` 200 is 55.
- **DG-1-60-E:** both spellings, four new keywords and two terminals, no `<<=`.
- **DG-1-60-F**, added at the gate: core owns the count rule in every
  language; `logicalShiftRight` in a lowering contract keeps PASCALLI's `shr`
  logical, at the maintainer's direction.

When the gates were presented, the analysis said `nand` "short-circuits like
`and`". It does not: BUCHAR evaluates both operands of `and` and `or`, on Stable
before this phase too, and the branch core emits only selects the result. `nand`
is evaluated exactly as `and` is, the guide says both operands are always
evaluated, and the behaviour of `and`/`or` is unchanged.

The spec's benchmark follow-up named `nbody`, which has no integer division. At
the maintainer's direction the phase revised `spectralnorm`, where the `// 2`
cost was measured, and left `mandelbrot` scheduled as `BENCHMARK-4`.

## The implementation

**Grammar.** `buchar_expressions.bgsyn` gains `<shift_expr>`, `<cmp_expr>`,
`<not_expr>`, `<xor_expr>` and the `nand` arm of `<and_op>`; `not` leaves
`<unary_expr>`. The AST is unchanged: `op` is a free string, and a shift keeps
the spelling the program wrote.

**Semantics.** `buchar_sem.json` gains the `bool` rows for `xor`/`nand`, the
integer rows for the four words (`join`) and the shifts (`lhs`), and integer
`not`. `hook_buchar_integer_binary_op` gives the words the narrow join and the
unsigned kinds their rows, and a shift its left operand's type; the new
`hook_buchar_integer_unary_op` types `not` on any integer as its operand.
`hook_buchar_quantity_binary_op` refused nothing it did not recognise and typed
it `bool`, so `d and d` on a quantity reached LLVM as an `icmp` on a `double` -
before this phase too; the words and shifts on a quantity now have a
source-located diagnostic, and `not` on one falls to the ordinary refusal. The
promotion warning skips shifts. Core's `impl_sem_apply_binary_operator_typing`
refuses a negative constant count beside the zero divisor, seeing through a
sign and reading PASCALLI's `oper` field as well as `op`;
`evaluateIntegerConstant` folds the words and the shifts, reduced to the node's
width, and leaves a negative count and `shr` of a negative value unfolded.

**Lowering.** Core's `impl_emit_binary_op` carries every arm. A shift goes
through `impl_emit_shift`: a constant count in range is the bare instruction
(`x shr 1` is one `ashr`), a constant past 63 is its saturated value, and a
variable count is masked to 0..63 and the result masked by whether it was in
range, branch-free - a non-entry `alloca` is never hoisted, and BIR's `Select`
has no builder or emitter arm. A count of a signed type is guarded and traps
through `bucle_arith_negative_shift`. `nand` reuses the `and` arm and negates.
`reduce_to_type_width` truncates and re-extends a result narrower than 64 bits.
No lowering op was added, so P3 has no new site.

**Contract flag.** `logicalShiftRight` follows `unsignedIntegers`' path: the
`LoweringContext` field, `LoweringPackage`, the dynamic package reader and
interpreter, and the generator's package and engine emitters, which render it
only when set. PASCALLI sets it.

**Formatter.** `nodePrecedenceOverrides` accepts `Node:op`, tested before the
plain key, so `UnaryOpASTNode:not` ranks below the comparisons while unary `-`
stays tight. Only BUCHAR has overrides, so the other formatters are
byte-identical.

## Files changed

- `languages/buchar/grammar/modules/buchar_expressions.bgsyn` - the ladder.
- `languages/buchar/sem/buchar_sem.json`, `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` - rows
  and hooks above.
- `languages/buchar/fmt/buchar_fmt.json` - the precedence table.
- `languages/pascalli/lowering/pascalli_lower.json` - `logicalShiftRight`.
- `src/compiler/sem/ops/sem_ops.cpp`, `src/compiler/sem/helpers.cpp` - the
  constant count check and the folding.
- `src/compiler/lowering/ops/lower_ops.cpp` - `reduce_to_type_width`,
  `impl_shift_count_constant`, `impl_emit_shift`, the `not`, `and`/`nand`,
  `or`, `xor` and shift arms.
- `include/bucle/compiler/lowering/context.hpp`,
  `include/bucle/compiler/dyn-lower/package.hpp`,
  `src/compiler/dyn-lower/package.cpp`, `src/compiler/dyn-lower/interpreter.cpp`,
  `src/gen/emit_lower_package.cpp` - the flag.
- `src/gen/emit_fmt_package.cpp` - `Node:op` overrides.
- `src/compiler/backend/runtime/fragments/bucle_arith_rt.c`,
  `src/compiler/backend/runtime/bucle_abi.json`,
  `src/compiler/backend/runtime/runtime_fragment.cpp`,
  `tests/runtime/runtime_abi_baseline.json` - `bucle_arith_negative_shift`.
- `editors/vscode/buchar-language-bu/extension/syntaxes/buchar.tmLanguage.json`
  - the new words and `<<`/`>>`.
- Submitted products under `languages/buchar/` (lexer, parser, sem package,
  formatter) and `languages/pascalli/lowering/src/` (package, engine).
- New BUCHAR cases: `t1226_bitwise_words_on_integers`, `t1227_shift_semantics`,
  `t1228_logical_precedence`, `t1229_bitwise_operand_errors`,
  `t1230_shift_negative_count_runtime`, `t1231_symbolic_refuses_shift`, and the
  guide cases `ai279` to `ai281_bitwise_and_shift_operators`.
- New PASCALLI cases: `shift_count_semantics`, `shift_negative_count_runtime`,
  `shift_negative_count_constant`, and the guide cases
  `ai051_shift_count_and_sign`, `ai052_shift_negative_count`,
  `ai053_shift_runtime_negative_count`.
- `guide_diag_precedence_bad` and `_good` rewritten: the old "bad" program,
  `1 < 2 or 3 < 4`, is valid now, and the pitfall is `x == 1 or 2`.
- Twelve error goldens re-recorded for the token renumbering, a pure `id=`
  change each, checked line by line: `ai147`, `ai148`, `ai149`, `ai152`,
  `ai172`, `t195`, `t196`, `t214`, `t219`, `t220`, `t221`, `t592`.
- Guides: `buchar_ai_guide_master.md` (*Bitwise words and shifts*, keywords),
  `diagnostics_and_pitfalls_master.md`, `pascalli_ai_guide_master.md` (logical
  `shr`, the count rule), and the rendered guides. PASCALLI's rendered guide is
  renamed `pascalli_ai_guide.md`, at the maintainer's direction, with every
  inbound reference: `AGENTS.md`, `CLAUDE.md`, the bootstrap router, the
  quickstart, PASCALLI's readme, the authoring contract,
  `validate_agent_docs.py`, and a line under DG-UPDATE-25-A in `docs/visions.md`.
- Design records: `docs/languages/buchar/design_visions_and_plans.md`
  (DG-1-60-A to E, and the PNG rejection's note), `docs/visions.md`
  (DG-1-60-F), `docs/languages/pascalli/design_visions_and_plans.md`,
  `docs/languages/buchar/language_contract.md`,
  `docs/references/lowering/lowering_package_reference.md`,
  `docs/references/architecture/fmt_system_reference.md`.
- Benchmarks: the three `spectralnorm` lanes halve with a shift; its README and
  the campaign specification's constraints are revised, and `mandelbrot` is
  scheduled as `BENCHMARK-4` there and in `docs/todo.md`.
- `docs/todo.md` - the `1-60` entry, its gates row and its class-G membership
  removed. The specification moved to `buchar-1-60.spec.md`.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS with the Dev binary built from this
phase's generator, then Dev rebuilt; `bucle submit --what all` for the three,
then Stable rebuilt. BUBAS's products are byte-identical. `bucle_rt_abi.h` is
regenerated by the build. `render_snippet_docs.py` re-rendered every guide.

## Validated

- Dev and Stable built clean, with no warning in either log.
- Reproductions under `local/playground/buchar/1-60/` and
  `local/playground/pascalli/1-60/`, at `-O 0` and `-O 2`: every word and shift
  on `int`, the narrow kinds and `uint64` past 2^63, saturation by a variable
  and a constant count, the negative-count trap and refusal, every refused
  operand type, and the ladder. PASCALLI keeps `-8 shr 1 =
  9223372036854775804` and now prints 0 for `1 shl 64`; a `const` negative
  count is refused.
- New goldens written by `test.py update --write-missing`, parity-gated
  (BUCHAR 9, PASCALLI 6); the twelve renumbered goldens and the rewritten
  pitfall by `--force`, parity-gated, line endings restored to `eol=lf`.
- `bucle fmt` round trip of `t1226` to `t1228`: the formatted programs print
  what the originals print.
- Dev, `--strategy parity`: BUCHAR frontend 201/201, BUCHAR compile 1321/1321
  (1324 directories, three `harness.skip`), PASCALLI frontend 79/79, PASCALLI
  compile 271/271, BUBAS frontend 30/30, BUBAS compile 145/145.
- Stable, `--strategy parity`: BUCHAR compile 1321/1321, PASCALLI compile
  271/271, BUBAS compile 145/145.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: OK.
- `harvest_runtime_abi.py --write-baseline`: 544 symbols, the one added row
  `bucle_arith_negative_shift`, `void(ptr)`; `--check-baseline` matches.
  `check_runtime_abi.py`: 548 described symbols agree. `check_runtime_fragments`,
  `check_runtime_ownership`, `check_vocabulary_agreement`: clean.
  `bucle run --check-runtime-fragments`: 85/85. No `.buex` in the root.
- `spectralnorm` on both trees, every lane agreeing with the reference. Dev at
  n = 5500: BUCHAR 2.04 s, 1.37x C++ (1.44x before); Stable 2.18 s, 1.39x. The
  optimised IR has `ashr i64 %x, 1` at all three inlined `eval_a` sites where it
  had `sdiv i64 %x, 2`.
- `validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- **`spectralnorm`'s gain is a few percent, not the 15% the README's `-fwrapv`
  rows suggested.** The shift is in the IR; the rest of the gap is elsewhere,
  most likely the loop that BUCLE does not unroll. The README now says so.
- **`and` and `or` evaluate both operands.** That is unchanged and now stated in
  the guide, but a program guarding an index - `(i < n) and (xs[i] > 0)` -
  still reads `xs[i]`. Short-circuit evaluation would be a language decision
  of its own.
- **A negative count is provable only from a literal, a sign over one, or an
  immutable binding whose initializer is a literal.** `let m := -2;` folds no
  value, so `x shr m` traps at run time instead of being refused, exactly as
  the zero-divisor check reaches.
- **Two defects outside the phase, found on the way and queued:** `1-67`,
  integer `^` computed in `double` - inexact past 2^53 and poison past 2^63
  (`var t: uint64 = 2^63`, which `1-66`'s entry spells); and `1-68`, a narrow
  `+`/`*` result keeping its type but not its width (`print(b * 2)` for a
  `uint8` 200 prints 400).
- **An all-`bool` `a and b == c` changed meaning** under DG-1-60-B. No program
  in the tree had one; a program outside it may.
- **PASCALLI's shifts changed meaning at the edges** under DG-1-60-F: a count of
  64 or more is 0 where x86 left the count masked, and a negative count stops
  the program. No golden asserted the old behaviour.
