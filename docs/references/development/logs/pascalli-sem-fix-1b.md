<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-1B - globals, array copy, array results

**Commit:** `0d2c7a99` (2026-09-24)

Three PASCALLI compile cases failed after an unrelated merge. They did not
regress: their goldens pinned `printf("%lld", undef)`, and the number a program
prints for an undefined 64-bit register is a system-DLL address that Windows
re-randomises per boot. The recorded `140715436537064` (`0x7ffadd9bf4e8`) and
the observed `140726642406632` (`0x7ffd7987f4e8`) are one offset at two load
bases - identical in their low sixteen bits, which is all ASLR leaves alone -
and three unrelated PASCALLI programs print the same value, which is what makes
it environmental. `OTHER/LICENCE-7` touched no PASCALLI semantic or lowering
file; every file `PASCALLI/SEM-FIX-1` changed is byte-identical at both commits.

Underneath the undefined values were four real defects, three of them the ones
`PASCALLI/TEST-3` recorded rather than reported.

**Program-level `var` was not program-wide storage.** It was lowered as a fresh
`alloca` in main and another in every routine that named it, so a routine could
neither read nor write the program's variable and nothing said so - a procedure
incrementing a global twice left it at zero. Unit-level vars were already
materialized as BIR globals; the program path never reached that code. It is now
one shared `materialize_level_var_globals`, run before the routine bodies and
before main, so whoever reaches `ensure_slot` first cannot decide the question
differently. Main's scope release skips a `symToGlobal`-backed symbol by design,
so the program releases its own ARC globals where a unit releases them in
`<unit>_final`.

**Whole static-array assignment copied eight bytes.** `TypeKind::Array` was
missing from the inline-aggregate arm of `impl_lower_assign`, which listed
BUCHAR's `StaticArray` alone, so `b := a` fell through to the scalar store and
moved the first element; the rest of the destination kept whatever it held.
Record assignment was unaffected and the existing `record_copy_independence`
case could not have seen the record form either - it reads only the first field.

**A static-array function result was dropped.** The callee ABI listed only
`FixedString` as returning through a hidden destination, so a function with an
array result was declared returning `i64`, its result slot held one element, and
every `F[i] := v` inside it emitted the constant and no store - semantics leaves
the function name at `error` in the subscript base position, so the subscript op
rejected the base and said nothing. `returns_through_hidden_dest` now names the
set, and subscripting the result variable resolves through the frame.

**An inline array parameter was passed as one i64.** `param_passed_by_address`
now names that set too, the value-mode copy being made in the callee prologue as
`FixedString`'s is, so writing through a value parameter stays invisible to the
caller.

Two further cases, `value_parameter_array_independence` and
`value_parameter_array_read`, carried the same undefined result folded to a
stable `1`; they passed while asserting `1` where Pascal requires `30` and `24`.

A fourth defect surfaced when the change moved the module data layout.
`inputln` was mapped straight to the core `read_line`, which returns a borrowed
pointer into a private static buffer. Published into a `string`-typed expression
it was retained and released as an ARC object, reading and writing the sixteen
bytes before that buffer and eventually calling `free` on it. The read
*statement* path had always converted (`strlen` plus the RUNTIME-4 ARC adapter);
the builtin-expression path did not. It printed `(null)` and corrupted the heap,
and only the second half was invisible - the crash it became is the honest
report of what it had been doing since it was written. No case exercised
`inputln`, which is why nothing caught it; `input_line_expression` now does.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp` - all four fixes;
  `global_storage_type` renamed `inline_storage_type`, which had already
  outgrown its name and is now asked the same question at three non-global
  sites.
- `docs/todo.md`, `docs/references/phases/pascalli-sem-fix-1b.md` (queue entry
  and specification, removed and moved on completion).
- `tests/pascalli/cases/compile/input_line_expression/` - new case.
- 299 PASCALLI compile goldens re-recorded under parity.

## Generated files regenerated

All three language trees regenerated; no generated product changed, because no
canonical input, emitter or template was touched. Regeneration idempotence
passes for all three.

## Validated

- PASCALLI compile, deep parity: 214/214 Dev, 214/214 Stable.
- PASCALLI frontend parity 76/76; BUCHAR frontend 191/191 and compile 1183/1183;
  BUBAS frontend 16/16 and compile 19/19.
- 53/53 examples, including `pascalli/02_how_do_you_do`, which now prints the
  name it read instead of `(null)` and reports `allocs=6 frees=6 live=0` under
  `--heaptrc`.
- `check_runtime_fragments`, `check_runtime_ownership`,
  `check_vocabulary_agreement`, `check_runtime_abi`, `check_license_notices`: OK.
- Regeneration idempotence for all three languages: OK.
- `git diff --check` clean; `validate_agent_docs.py` OK.

**Failure carried forward.** `check_program_target.py` reports the same seven
mnemonics (`fldl`, `fstp`, `fstpl`, `fxch`, `movbeq`, `shrxl`, `vpcmpeqb`) that
`BUCLE/NETWORKING` recorded as a pre-existing, unrelated baseline drift from
work between `BUCLE/RUNTIME-14`'s recording and now. Every one is inside
`x86-64-v3`. It is not this phase's to re-record either.

## Remaining risk

The `Array`/`StaticArray` split is now named in three predicates rather than
unified. Unifying the two kinds is a larger question than this phase, and every
new site that asks "is this an inline aggregate" must still remember to name
both - the failure mode being silence, as it was here three times over.

Semantics still leaves a function name at `error` in the subscript base
position; lowering answers from the frame instead, which is where the same rule
already lived for `F := v`. A semantic pass that typed it would make the sem
goldens say what the code means, and is worth doing when the function-result
variable is next revisited.

Unit-level ARC globals gained the aggregate release the direct-pointer case
already had, so a unit `record` with a string field no longer leaks its leaves
at `<unit>_final`. No existing case covered that shape, so the fix is reasoned
rather than pinned.
