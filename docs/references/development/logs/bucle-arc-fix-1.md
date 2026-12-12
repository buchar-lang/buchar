<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/ARC-FIX-1 - a parameterless call releases its ARC result

**Commit:** `00772142` (2026-11-04)

A PASCALLI function of no parameters returning `string`, read as `t := S`,
`writeln(S)` or `Length(S)`, leaked its result on every call: two blocks, in
Dev and Stable, at `-O 0` and `-O 2`. `S(1)` with a parameter was balanced.
The two calls are emitted by different ops. `impl_emit_call` registers an
unbound ARC-owning result as a statement temporary under the Tier-B flag
`arcOwnedResults`; `impl_load_symbol_value`, which emits the zero-argument
call a function name or a function variable makes in value position, did not.
It now does, under the same flag, which PASCALLI's `load_symbol_value` passes.
The function-variable call (`t := g`, `writeln(g)`) leaked the same way and is
fixed by the same change.

## The lowering

The two registrations `impl_emit_resolved_call` held as lambdas - a pointer
result through `noteArcTemp`, a hidden-destination aggregate through
`noteArcAggregateTemp` - are now file-static helpers,
`note_owned_call_result` and `note_owned_sret_result`, and all four call arms
of the two ops use them. The rule had two homes before only because one op
had it and the other did not; one home keeps them from diverging again.

The flag is a trailing parameter defaulting to `false`, so BUCHAR, which calls
`impl_load_symbol_value` from its own identifier loader without it, and BUBAS,
which does not use the op, lower byte-identically. The generator emits the
argument only when the JSON names it, as it does for `emit_call`.

## Files changed

- `include/bucle/compiler/lowering/ops/lower_ops.hpp`: `impl_load_symbol_value`
  takes `arcOwnedResults`.
- `src/compiler/lowering/ops/lower_ops.cpp`: the two registration helpers,
  called from the zero-argument function call and the function-variable call
  in `impl_load_symbol_value`, and from `impl_emit_resolved_call` in place of
  its lambdas.
- `src/compiler/dyn-lower/interpreter.cpp`, `src/gen/emit_lower_package.cpp`:
  read and emit `arcOwnedResults` for `load_symbol_value` (P3).
- `languages/pascalli/lowering/pascalli_lower.json`: `IdentifierASTNode`
  passes `"arcOwnedResults": true`.
- `languages/pascalli/lowering/src/lowering_engine.cpp`, `package.cpp`: the
  submitted Stable products.
- `tests/pascalli/cases/compile/func_noarg_string_result_balanced/`: new,
  `expect_heap_balance`. A function name and a function variable, each bound,
  passed and nested, called from inside a routine and from a function's
  result, three times in a loop: 216 allocations and 216 frees. The compiler
  before the change leaves 66 blocks live, two for each of its 33 calls.
- `tests/pascalli/cases/compile/{func_noarg_chained,func_noarg_returns_string,function_return_scalar_values}/expected.{bir,ll}`:
  each gains one `arc.release` per parameterless string call and nothing
  else; stdout and sem are unchanged. These are every case with such a call
  and a BIR golden; the fifth that declares one is an expected-error case.
- `docs/todo.md`: this phase removed; `BUCLE/ARC-FIX-2`,
  `PASCALLI/SEM-FIX-2` and `BUCHAR/1-89` added for the three defects below.
- `docs/references/development/logs/bucle-arc-fix-1.md`: this record.

## Generated files regenerated

- `bucle gen` for PASCALLI, BUCHAR and BUBAS with the Dev generator; PASCALLI
  submitted with `bucle submit --language pascalli --what all`, which changed
  only the two lowering products above.
- `out/docs/phase_index.md`, with `python tests/docs/generate_phase_index.py`.

## Validated

- Both builds were older than the `BUCLE/PARSER-2` and `BUCLE/STR-APPEND-1`
  merges, so Stable was built, all three languages generated with it, and Dev
  built before anything was diagnosed. Baseline PASCALLI compile parity on
  that Dev: 273 passed.
- Dev and Stable builds after the change: passed, warning-free.
- `test.py idempotence --build dev` for PASCALLI, BUCHAR and BUBAS: OK.
- Complete `--strategy parity --build dev`: PASCALLI compile (`--deep`) 274
  passed; PASCALLI frontend 82; BUBAS frontend 32; BUBAS compile 147; BUCHAR
  frontend 203; BUCHAR compile 1812. No failure.
- PASCALLI compile `--strategy parity --build stable`: 274 passed.
- Each shape alone - bind, pass, nest, a function returning a parameterless
  call, a routine body, a function variable bound and passed - under
  `bucle run --heaptrc` at `-O 0` and `-O 2`: balanced, exit 0 from the shell.
- `validate_agent_docs.py` and `git diff --check`: passed.

## Remaining risk

- **The hidden-destination arm is unexercised.** A parameterless function
  returning an array of strings now registers its result, as the call with
  arguments does, but no program reaches it: returning an `array of string`
  over-releases at any arity, and that defect predates this phase. It is
  `BUCLE/ARC-FIX-2`, whose case is to cover the parameterless call too.
- **`Concat(g, '?')` with a function variable `g` is refused by semantics**,
  so the new case nests only the function name. That is `PASCALLI/SEM-FIX-2`.
- **BUCHAR reaches the function-variable arm, wrongly.** BUCHAR delegates to
  `impl_load_symbol_value` without the flag, and takes a function name's
  address before it gets there, but not a function variable's: a bare
  parameterless function variable is called. `var h: SFn = g` then stores the
  result and `h()` segfaults; `h = g` makes a spurious call whose string
  leaks. Passing the flag would hide the leak and not the call, so BUCHAR is
  left without it. That is `BUCHAR/1-89`.
