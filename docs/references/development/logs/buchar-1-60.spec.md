<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-60 - `xor`, `nand`, `shl`/`<<` and `shr`/`>>`

Specification for one phase, now closed; its record is `buchar-1-60.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed (2026-10-11).** The maintainer resolved DG-1-60-A as A1, B as
B2, C as Go's rule (saturate at 64 or more, refuse a negative count), D as D2
and E as specified, and added DG-1-60-F: core owns the count rule in every
language, and PASCALLI keeps a logical `shr`. The records are in
`docs/languages/buchar/design_visions_and_plans.md` and `docs/visions.md`. The
benchmark follow-up below names `nbody`; at the maintainer's direction the phase
revised `spectralnorm` instead, whose `// 2` was the measured cost, and left
`mandelbrot` scheduled as `BENCHMARK-4`.

## Objective

Add four binary operators to BUCHAR:

- `xor` and `nand` - logical on `bool`, bitwise on integers;
- `shl`, also spelled `<<`, and `shr`, also spelled `>>` - shifts on integers.
  Each pair is one operator with two spellings.

BUCHAR has no bitwise operator and no bit builtin today. `and` and `or` are
typed `bool` x `bool` -> `bool` in `languages/buchar/sem/buchar_sem.json`, and
`not` is a unary `bool` operator. Programs work around the absence with `% 2`
and `// 2`, and three documents record its cost:

- `docs/references/phases/buchar-benchmark.md` - the campaign constraint that a
  benchmark whose published form packs bits reports another checksum, which
  `mandelbrot`'s entry follows.
- `docs/languages/buchar/design_visions_and_plans.md`, the PNG rejection - a
  CRC-32 synthesised from `% 2` and `// 2`.
- `benchmarks/cross_language/nbody/` - to be revised by this phase, at the
  maintainer's request.

## What already exists

- **BIR has every operation needed.** `Op::And`, `Or`, `Xor`, `Shl`, `LShr` and
  `AShr` (`include/bucle/compiler/bir/instruction.hpp`), with builder helpers
  and printer cases. No BIR change is expected.
- **The precedence ladder** is in
  `languages/buchar/grammar/modules/buchar_expressions.bgsyn`. From low to high:
  comparison, `or`, `and`, additive, multiplicative, `^`, unary. Comparison
  binding more loosely than `and` is an existing quirk, which the new levels
  must not make worse.

## Gates

Each gate needs its options and a recommendation presented when the phase
opens.

- **DG-1-60-A - which types each operator takes.** `xor` and `nand` on `bool`
  and on integers under one spelling, as requested. The open question is
  whether `and`, `or` and `not` widen to integers in the same phase. Without
  them, integer `xor` has no mask (`x and 255`) and no complement, and `nand`
  alone is complete but not something anyone writes. The other options are
  separate bitwise words, or a follow-up phase.
- **DG-1-60-B - precedence and associativity.** Where `xor`, `nand` and the
  shifts sit in the ladder, and whether `<<` and `>>` share a level with `shl`
  and `shr`. They must, since each pair is one operator.
- **DG-1-60-C - what a shift means at the edges.**
  - Whether `shr` on a signed integer is arithmetic or logical; on an unsigned
    one it is logical.
  - What a count that is negative, or at least the operand's width, does. The
    language has no undefined behaviour, and LLVM makes such a shift poison, so
    the answer must be decided before lowering: a masked count, a saturated
    result, or a runtime error.
  - Whether a constant count out of range is a compile error, as a literal zero
    divisor is.
- **DG-1-60-D - widths.** The result type of each operator on `int8` to
  `uint64` and on mixed widths, following the arithmetic join rules. Since
  `1-52`, core reads an operation as unsigned when either integer operand is a
  `uint64` (`impl_is_unsigned_wide`, DG-1-52-B in `docs/visions.md`), and
  divides, orders and prints it so; `shr` on such an operand must agree, which
  is where an arithmetic shift would show.
- **DG-1-60-E - the lexer.**
  - `<<` and `>>` are new terminals, and `xor`, `nand`, `shl` and `shr` new
    keywords. Every new terminal renumbers the token table and moves every
    `id=NNNN` in the error goldens.
  - A new keyword breaks any existing identifier with that name: audit the
    cases, the standard library and the examples first.

## The vertical contract

Grammar, AST, semantics, lowering, runtime behaviour, diagnostics and tests
are one feature (AGENTS.md, 13-17):

- **Grammar**: the new levels and terminals in `buchar_expressions.bgsyn`.
- **AST**: canonical JSON, if the binary node's operator set is enumerated
  there.
- **Semantics**: operator rows in `buchar_sem.json`. Every refused operand
  type has a source-located diagnostic before LLVM emission (SG1): `float`,
  `complex`, quantities with a dimension, `string`, and `bool` for the shifts.
  A `let` of constants folds. The phase decides whether symbolic `expr` and
  `@` operators accept the new operators or refuse them.
- **Lowering**: classify each op by LA2 first. A new Tier-A op updates all
  three P3 sites - `src/compiler/dyn-lower/validator.cpp`,
  `src/compiler/dyn-lower/interpreter.cpp` and
  `src/gen/emit_lower_package.cpp` - plus `buchar_lower.json`. Then regenerate
  and submit.
- **Parity**: every new case passes dynamic and hardcoded comparison before its
  golden is accepted (P6).
- **Guide**: `authoring/buchar_ai_guide_master.md` gains the operators, with
  positive, compile-error and runtime-error snippets in separate cases, and the
  guide's keyword list grows. Regenerate with
  `python tests/docs/render_snippet_docs.py`.
- **Tests**: case numbers are assigned by the maintainer, not taken as the
  highest plus one.

## Follow-ups owned by this phase

- **Revise the `nbody` benchmark** (`benchmarks/cross_language/nbody/`), at the
  maintainer's request. Its programs use no bitwise operation today, so what
  the revision changes is settled when the phase opens. It is re-run on both
  trees afterwards, with every lane agreeing with the C++ oracle.
- **Update the campaign specification**: the constraint that BUCHAR has no
  bitwise operator, no shift and no 128-bit product loses its first two
  clauses, and `mandelbrot`'s entry may then check the published bit-packed
  output.
- **The PNG rejection** is rationale and stays as written. The phase adds a
  sentence saying its first measurement no longer holds.

## Validation

```powershell
python tests/harness/test.py run buchar frontend --strategy parity --build dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
python tests/harness/test.py idempotence --language buchar --build dev
python tests/docs/validate_agent_docs.py
```

The complete BUCHAR frontend and compile suites, because a new terminal moves
every error golden's token ids, plus the PASCALLI and BUBAS suites if the lexer
or any shared core site changes.
