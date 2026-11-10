<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-38 - a builtin arbitrary-precision integer, `bigint`

Specification of a closed phase; its record is `buchar-5-38.md` beside it.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed.** Scheduled by the maintainer on 2026-10-07 as a dedicated
BUCHAR-5 phase, deferred until the first BUCHAR compiler release, and unlocked
on 2026-11-10 while the release waits on the `OTHER/SIGN-2` certificate. Every
gate below was resolved on 2026-11-10 to its first option: A1, B1, C1, D1, E1.

## Origin and the choice already made

`BUCHAR/BENCHMARK-1` needed pi to 100 000 digits and BUCHAR had no integer
wider than 64 bits, so the benchmark carries a hand-written base-10^9 bignum in
`benchmarks/cross_language/chudnovsky/pi.bu`. Asked whether that code should
become a standard-library module, the maintainer chose a builtin type instead,
over three alternatives:

- **keep it in the benchmark only** - which happens anyway: the benchmark is the
  same program in three languages and must not import a library the other
  lanes lack;
- **`math/bigint.bu` written in BUCHAR** - rejected. The library rule is that
  representation is builtin and algorithms are BUCHAR
  (`docs/languages/buchar/stdlib_module_tree.md`), and without operator
  overloading every use would read `bigint_add(bigint_mul(a, b), c)`; the API
  would be retired the day a type arrived;
- **a copy under `examples/`** - not chosen.

DG-3-15 declined a bignum for the Symbolic VM's coefficients, which almost never
pass 2^63. This phase does not reopen that: it is a run-time type, and the VM
keeps its bounded rationals.

## Surface to deliver

- the type `bigint`, a value type with the same copy semantics as `string`;
- integer literals that do not fit `int64`, wherever a `bigint` is expected;
- `+ - * // % ^`, unary `-`, and the six comparisons, with `bigint` and with
  every integer width;
- `print`, `str`, and `bigint(s)` from a decimal string;
- conversions: from every integer type implicitly (widening), to an integer
  type checked as `int8(x)` is today, and to `float` correctly rounded;
- `bigint` as an element of every collection that takes `string`.

Out of scope until a phase asks: `savebin`/`loadbin` (class I), quantities with
a `bigint` magnitude, and number-theory builtins beyond what the operators need.

## Gates

All five were resolved on 2026-11-10 to their first option, as listed in the
status above; the decisions and their reasons are recorded in
`docs/languages/buchar/design_visions_and_plans.md`. The analysis below is the
one the maintainer decided on.

- **DG-5-38-A - where the arithmetic comes from.** An in-house C fragment
  (schoolbook and Karatsuba multiplication, Knuth's algorithm D for division) or
  a vendored library. The runtime is embedded in every compiled program, and
  `NOTICE-COMPILED-PROGRAM.txt` promises its author no obligation from this
  project. A vendored library must keep that true: LGPL (GMP, mini-gmp) cannot,
  an attribution licence (MIT) would add an obligation, and a public-domain
  dedication (libtommath) would not. Vendoring also reaches class Q.
- **DG-5-38-B - representation.** Always an ARC heap object, or an inline
  `int64` with a heap form only past it. The second makes small values free and
  every operation branch.
- **DG-5-38-C - literals.** Whether an over-wide unsuffixed literal is a
  `bigint` by context, which the "a literal must fit the type it is declared
  with" rule allows, or needs a spelling of its own.

  Since `BUCHAR/1-51` (DG-1-51-B), an integer literal past `int64` is refused
  everywhere, and this phase is the one that lifts the refusal. The refusal
  lives in one place, and three places depend on it:

  - **The refusal.** `impl_sem_infer_number_type_and_const` in
    `src/compiler/sem/ops/sem_ops.cpp` reports `integer literal N is out of
    range` when `sem::helpers::readNumberLexeme` (`src/compiler/sem/helpers.cpp`)
    answers `NumberLexeme::Status::OutOfRange`, and types the literal `error`.
    This op types the literal before any expected type is known, and it is
    shared with PASCALLI. So "by context" means this arm must defer rather than
    refuse - for example by recording the lexeme as unresolved - and BUCHAR's
    expected-type hook decides it.
  - **The expected-type hook.** `buchar_check_real_literal_in_int_slot` and
    `buchar_check_narrow_int_literal` in `languages/buchar/sem/src/json_hooks.cpp`
    are the function every expected-type position consults (declaration,
    assignment, argument through `hook_buchar_real_literal_call_arguments`,
    return, field default, collection element). A `bigint` slot is accepted
    there, and every other slot keeps the error, so the message does not regress.
    A real-spelled over-wide literal, such as `1e20` against `bigint`, arrives
    there already, typed `float`, and reaches the hook's `OutOfRange` arm.
  - **The value.** `readNumberLexeme` stops at `int64`. A `bigint` constant
    needs the digits, which the literal's `text` keeps exactly; lowering's
    `impl_emit_number_const` (`src/compiler/lowering/ops/lower_ops.cpp`) reads
    only an `int64`, so a `bigint` literal needs its own constant emission.
  - **The cases that flip.** `t1220_integer_literal_out_of_range`,
    `t1221_real_literal_integer_slot_errors` (`1e20` against `int` stays an
    error), and the guide snippet `ai276_numeric_literals` region `rejected_2`,
    whose sentence in `buchar_ai_guide_master.md` ("an error wherever it is
    written") changes with it.
- **DG-5-38-D - division.** `//` and `%` must agree with the integer types' rule
  for negative operands, whatever that rule is, and say so in the guide.
- **DG-5-38-E - core or language.** Whether the type is a neutral core
  `TypeKind` with BUCHAR's surface over it, or BUCHAR's alone. An
  arbitrary-precision integer is language-independent, which argues for core
  under LA1; the runtime names stay in the language tree either way (LA4).

## Classes

G (the type name and literal), H (typing and conversions), L (lowering and ARC),
K (a language-visible type reaches a `BuiltinKind`, `isArcOwning` and the core
assignment arm), B (a new fragment's build wiring), and Q if a library is
vendored. It is the widest phase in the BUCHAR queue and runs alone.

## Validation

Dynamic/hardcoded parity for every new case, the full BUCHAR suite, the
PASCALLI and BUBAS suites if DG-5-38-E puts the type in core, guide snippets per
LA7, and a fourth row in the Chudnovsky benchmark: `bigint` beside Python's
`int` as a reference row, never as a lane.
