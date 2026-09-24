<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-1B - globals, array copy, array results

Specification for one closed phase. Record: `pascalli-sem-fix-1b.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

## Why this exists

`PASCALLI/TEST-3` translated BUCHAR harness coverage into PASCALLI and recorded
whatever the compiler produced. Where PASCALLI produced nothing, the recorded
golden pinned the resulting `undef`. Five compile cases carry `undef` in
`expected.ll`; in three of them it reaches `printf("%lld", …)` as a live
register and the suite asserts whatever the environment left there.

That number is a system-DLL address. Windows re-randomises module bases per
boot and only above 64 KB granularity, so the recorded `140715436537064`
(`0x7ffadd9bf4e8`) and the observed `140726642406632` (`0x7ffd7987f4e8`) are the
same offset at two load bases - their low sixteen bits are identical. Three
unrelated PASCALLI programs print the same value, which is what makes it
environmental rather than a property of any program.

The consequence for the record: these three cases fail on a boot that moves the
base, and they will keep doing so. They are not evidence about any merge.

## The three defects

**D1 - a program-level `var` is not a global.** `routine_mutates_global` lowers
`counter` to `%1 = alloca.ptr()` in `main` and, separately, `%3 = alloca.ptr()`
inside `bump`. Every routine that names a program-level variable gets its own
phantom local, so it can neither read nor write the program's. Unit-level vars
do not have this problem: unit lowering materialises them as BIR globals and
registers them in `C.symToGlobal`, which is what makes `ensure_slot` resolve to
the global's address. Program lowering never reaches that path.

The minimal reproduction prints `0` where Pascal requires `2`, with no
diagnostic:

```pascal
program P; var counter: integer;
procedure Bump; begin counter := counter + 1 end;
begin counter := 0; Bump; Bump; writeln(counter) end.
```

**D2 - whole static-array assignment copies one element.** `firstCopy := first`
lowers to `%41 = load.i64(%2)` followed by `store.i64(%6, %41)`: eight bytes,
whatever the array's extent. Record assignment already copies correctly, so an
aggregate path exists and arrays do not reach it. The existing
`record_copy_independence` case cannot see the array form, and would not have
seen a record form either - it reads only the first field.

**D3 - a static-array function result is dropped.** In `static_array_return_local`
the body of `Pick` emits the constants for `Pick[0] := 10` and then nothing: no
`gep`, no `store`. The function is typed `i64` rather than the aggregate.

## Blast radius

163 of 215 PASCALLI compile cases declare a program-level `var`, so D1 moves
their `expected.bir` and `expected.ll`. 36 of those also declare a routine and
are the upper bound on what PASCALLI can silently miscompile today.

## Goldens to re-record

Five cases assert `undef` today and must be re-recorded against defined
behaviour once the defects are closed. The last two pass at present only
because the optimiser folds their `undef` to a stable `1`, so their recorded
stdout is wrong rather than unstable:

| case | recorded | correct |
| --- | --- | --- |
| `grouped_static_array_copies` | `…99 / undef / 3 / undef / 1` | `…99 / 2 / 3 / 4 / 1` |
| `routine_mutates_global` | `1 / undef / 0` | `1 / 2 / 2` |
| `static_array_return_local` | `1 / undef / undef` | `10 / 20 / 30` |
| `value_parameter_array_independence` | `1 / 60` | `30 / 60` |
| `value_parameter_array_read` | `1 / 8` | `24 / 8` |

A re-record is only admissible after the defect behind it is closed. Recording
the currently observed value instead would restore the same failure at the next
boot, which is the state this phase exists to end.
