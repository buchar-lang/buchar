<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-5 - interpreter

Specification of a closed phase. Log: `buchar-benchmark-5.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

The entry below is the campaign specification's, as it stood when the phase
was scheduled; the campaign's shared rules and the benchmarks still to come
remain in `docs/references/phases/buchar-benchmark.md`. Its reference row
predates `DG-BENCHMARK-3-A`; the maintainer resolved the conflict for the C++
oracle instead, as `DG-BENCHMARK-5-A` in
`docs/languages/buchar/design_visions_and_plans.md`.

## `interpreter` - `match` over an enumeration

**Measures** branchy code: a `match` over an `enum` of opcodes, executed tens of
millions of times. Whether BUCHAR lowers it to a jump table as clang lowers a
`switch`.

**Program.** A stack machine of about a dozen opcodes - push, add, subtract,
multiply, less-than, jump, jump-if-zero, load and store a local, halt - and one
bytecode program, held in a `dynarray[int, 1]`, that computes something with a
known answer: the sum of the primes below `n` by trial division is a good
choice, since it loops, branches and divides.

**Lanes.** `interpreter.bu` (`enum` and `match`), `interpreter.cpp` (`enum
class` and `switch`), `interpreter.py` (`match` statement, Python 3.10+).
**Reference:** the same sum computed directly in Python, timed and labelled -
it is not a library but it is the oracle, and the row shows what interpreting
costs over executing.

**Check.** The sum, exactly.

**Sizes.** `n` of 10 000, 100 000 and 1 000 000; the pure-Python lane stops at
100 000.

**Probe first.** That a `match` over every enumerator, with no `else`, is
accepted and lowers to a `switch` in the optimised IR, and how an opcode
stored as an `int` becomes an enumerator - by a conversion, or by matching on
the `int` directly. If only the `int` form is natural, the benchmark matches on
`int` and says so.
