<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-10 - a type spelled by name keeps a loop's hoisting

Specification of a closed phase. Log: `buchar-6-10.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

The text below is the specification as it stood when the phase was scheduled.
Found and measured by `BUCHAR/BENCHMARK-5`, whose `interpreter` lane carries
the defect. Gate: none -
the fix adds node kinds to 6-3's own allowlist, by 6-3's own rule (DG-6-3).

## The defect

`BUCHAR/6-3` hoists a loop's `dynarray` headers when nothing in the loop can
change one, decided by `LoopHeaderScan` in
`languages/buchar/lowering/src/lower_ops.cpp` from the loop's syntax: every node
must be of a kind it lists as inert, a `*TypeASTNode` is skipped whole as a type
spelling, and anything else makes the loop unstable. `BUCHAR/6-6` carries a
known extent forward past a statement only when the same scan calls it stable
(`lower_list_stmt`).

The grammar parses a type written by name - an enum, a record, an alias, a
dimension - as the identifier-led bare `<dim_expr>` of `<type_expr>`, so its
spelling is a `DimNameASTNode`, and `meter / second` a `DimBinaryOpASTNode`.
Neither is listed nor ends in `TypeASTNode`. So:

- **Inside a loop**, `let op: opcode = code[pc];` - or `var`, or with any
  initialiser, `let op: opcode = op_push;` included - makes the loop unstable.
  Every `dynarray` it subscripts loses its hoisted header, 6-6's in-range
  accesses, and with them vectorization. Each access goes through
  `buchar_dynarray_addr1`: a stride read from the header, a two-sided bounds
  check, and after a store the header read again.
- **Between an array's declaration and its loop**, the same declaration drops
  6-6's extent fact, so the loop is still hoisted but checks against an extent
  read at run time instead of a constant.

`let op := code[pc];`, a `float`, `int` or other keyword-spelled type, `ord`,
`==` and `match` on the element are not affected.

## Measured

Dev at `edc920ed`, `-O 2`, the reference machine (i5-8350U); probes under
`local/playground/buchar/bench6_10/` and `local/playground/buchar/benchmark5/`.

**A loop-local declaration.** `for i in range(n): let x: T = a[i];
b[i] = x * 2. + a[i];`, smallest of 20 000 calls, two rounds, identical to
three digits:

| `T` | hoisted accesses | vector ops | n = 16 384 (L2) | n = 10^6 (memory) |
| --- | ---: | ---: | ---: | ---: |
| `float` | 8 | 20 | 3.3 us | 1.28-1.42 ms |
| inferred, `let x := a[i]` | 8 | 20 | 3.1 us | 1.16-1.28 ms |
| alias `real = float` | 0 | 0 | 16.3 us (4.9x) | 1.51-1.55 ms |
| enum, `let k: tag = t_b` | 0 | 0 | 16.3 us (4.9x) | 1.50-1.54 ms |
| record, `let p: pair = q` | 0 | 0 | 17.4 us (5.3x) | 1.51-1.52 ms |
| quantity, `let x: length = a[i]` | 0 | 0 | 23.0 us (7.0x) | 1.73-1.74 ms |

The quantity kernel's IR is instruction for instruction the alias kernel's; its
extra time is code placement, not a second defect.

**The `interpreter` benchmark**, `n = 10^6`, smallest of three, two rounds:
4.45-4.55 s as written against 3.03-3.15 s with `let op := code[pc];` - the
defect is about 45% of the lane's time, and the rest of its gap to C++ is
bounds checking. With the inferred form in the loop and
`let first: opcode = code[0];` before it, the extent fact for the 16-slot stack
is dropped: 14 comparisons against the constant 16 become comparisons against
a loaded extent, 3.47 s against 3.26 s.

**Reach in tracked code.** A scan finds 51 loops in 28 files that declare a
named type and subscript something; most are refused by 6-3 for another reason
first. Compiling each file as written and with those declarations rewritten to
the inferred form, and counting hoisted accesses in the IR:

- the standard library (`math/sparse.bu`, `pde/fdm.bu`, `io/plot/`): no
  change - each loop also calls a user function or a method;
- `examples/buchar/physics/04_projectile` (0 to 7 hoisted accesses) and
  `06_rc_circuit` (67 to 68): affected, in short reporting loops;
- `05_orbital_period`, `07_blackbody`, `09_mars_climate_orbiter`: not testable
  this way, since inference changes their declarations' meaning;
- `benchmarks/cross_language/interpreter`: affected, as above.

The cost falls on performance-sensitive user code written as recommended: the
style contract annotates declarations, and quantity code must often name its
type.

## The fix

Treat a dimension expression as a type spelling in `LoopHeaderScan::pre`:
`DimNameASTNode`, `DimBinaryOpASTNode`, `DimUnaryOpASTNode`, `DimPowerASTNode`
and `DimNumberASTNode` return `SkipChildren`, beside the `*TypeASTNode` rule and
for its reason - a dimension expression is resolved by semantics and lowers to
no code, so it can reach no header. Both 6-3's hoisting and 6-6's fact carrying
read the scan, so one change repairs both manifestations.

Rejected: skipping a declaration's `TYPE` field structurally, which needs field
context the visitor does not have and leaves a dimension expression in any
other position refused.

**Probe first.** That no `Dim*ASTNode` lowers to code: list the positions the
grammar admits one (a type, a unit conversion, a quantity type's argument) and
read their lowering. If one does evaluate something, the rule covers type
positions only and says why.

## Parity

The scan runs in the Tier-C lowering that both modes call -
`impl_buchar_lower_while` and `impl_buchar_lower_for_in` from the generated
engine and from `dynamic_lowerer.cpp` - so the change reaches both by
construction. The parity gate proves it.

## Tests

New BUCHAR compile cases, numbers assigned when the phase is scheduled, each
with `--deep` goldens whose LLVM IR shows the hoisted path:

- a `for` loop over a `dynarray` declaring an enum, a record, an alias and a
  quantity type, each `at`-addressed and vectorized as the `float` form is;
- a `while` loop in the shape of the interpreter, `let op: opcode = code[pc];`
  addressed through `at` with constant-extent checks;
- a named-type declaration between an array's declaration and its loop, the
  constant extent kept.

Existing goldens whose IR contains such a loop change where the loop gains its
hoisting, and nowhere else; each changed `expected.ll` is reviewed as that,
never accepted wholesale (`t1185_dynarray_loop_hoist_bir` and
`t1208_dynarray_loop_extent_facts_bir` are the 6-3 and 6-6 baselines and must
not change).

## Afterwards

- `benchmarks/cross_language/interpreter`: re-record, and rewrite the README's
  and the page master's *A known defect costs the rest* to say the defect is
  fixed; the remaining gap is bounds checking.
- `docs/references/phases/buchar-benchmark.md`: drop the constraint that names
  this defect.

## Validation

Rebuild the Dev preset and run `python tests/harness/test.py run buchar compile
--strategy parity --jobs auto --build dev`; it touches shared lowering, so the
complete parity suite, not a filter. Re-run the measurements above: every named
row should match the `float` row.
