<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/LOWER-4 - a function assigned to a parameter, and a loop temporary's stack

**Commit:** `e7caff46` (2026-11-06)

Two queue entries closed under one phase at the maintainer's request:
`PASCALLI/CODE-UNASSIGNED-A` and `BUCLE/CODE-UNASSIGNED-B`, both found by
`PASCALLI/SEM-FIX-2`. Both are core lowering defects, so the phase owed the
full suite of all three languages once.

## A function assigned to a parameter

With `procedure Swap(var f: TStrFn)`, `f := Other` called `Other` and stored
its string result where the function's address belongs, and the caller's next
call through its variable crashed (exit 139) at `-O 0` and `-O 2`. A value
parameter of a function type crashed the same way on its own next call. The
function-value arm of `impl_lower_assign` admitted a `Variable` on the left but
not a `Parameter`. It now admits both: a `var` parameter's slot is the caller's
variable, so the address lands there, and a value parameter's slot is its own
copy.

## A temporary in a loop - DG-LOWER-4-A

The entry named the hidden result destination of a call, but probing the same
construct across the lowerers found it to be every temporary an expression
allocates where it stands: about 27 sites in core lowering and in all three
language lowerers, and the backend emitted each BIR `alloca` in place. Three
million iterations crashed the JIT (exit 127):

| Loop body | `-O 0` | `-O 2` |
|---|---|---|
| PASCALLI `p := Pair`, a hidden result destination | crash | crash |
| PASCALLI `if (i > 2) and (i < 9)`, a short-circuit slot | crash | passed |
| BUCHAR `t += pair()[1]` | crash | passed |
| BUCHAR `u += mk().y`, a record result | crash | passed |
| BUCHAR `z = z * w`, complex | crash | passed |
| BUCHAR `var x` declared in the body; BUBAS `LET X = (I < 5)` | passed | passed |

The gate chose the backend: `bir_to_llvm` creates every constant-size `alloca`
of a later block in the function's entry block, after those it already moved
and in BIR order, as clang places every local. One site serves every language,
every generated lowerer and both compilation modes; BIR does not change. An
`alloca` counted by a run-time value stays in place. The resolution and the
rejected options are in `docs/visions.md`; the standing rule, that a BIR
`alloca` is a frame slot every iteration reuses, is in
`engineering_constraints.md`.

Reuse was checked where it could matter: an ARC-owning result in a loop.
PASCALLI `w := Words` and `Words[1]`, a string array, 1000 times, balanced at
24002 allocations. The BUCHAR counterpart leaked, but identically on the
unchanged Stable compiler, and the leak is a separate defect: returning an
array literal of strings leaks 4 blocks per call, loop or not. It is recorded
as `BUCHAR/1-91`.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp`: `impl_lower_assign` admits a
  `Parameter` on the left of the function-value arm.
- `src/compiler/lowering/bir_to_llvm.cpp`: a constant-size `alloca` outside the
  entry block is created in it.
- New PASCALLI compile cases `func_value_param_assign_balanced` and
  `loop_temporary_stack_balanced`; new BUCHAR compile case
  `t1386_loop_temporary_stack`.
- `expected.ll` of six PASCALLI and six BUCHAR compile cases: see *Validated*.
- `docs/visions.md`, `docs/references/development/engineering_constraints.md`,
  `docs/todo.md`.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build. Nothing
  canonical changed, so nothing was submitted.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Each defect reproduced on the unchanged compiler first: both function
  parameter forms (exit 139), and the loop probes above (exit 127). The three
  new cases fail on the unchanged Stable compiler and pass on Dev.
- Dev and Stable builds: passed, warning-free.
- The probes after the change, under the JIT with `--heaptrc` at `-O 0` and
  `-O 2`: every one prints its answer, balanced. Two of them as `--emit exe` at
  both levels: passed.
- Complete `--strategy parity --deep --build dev` before any golden was
  written: PASCALLI frontend 85, BUBAS compile 150, BUBAS frontend 32 and
  BUCHAR frontend 203 passed; PASCALLI compile and BUCHAR compile failed 6 each,
  every one on `expected.ll` alone. The LLVM goldens are optimized output, so
  the moved set is predicted from BIR, not from them: a case whose BIR emits a
  constant-size `alloca` outside the entry block. That predicts the 12 exactly,
  plus `t1382` and `t929`, whose such slots are straight-line stores and loads
  the optimizer removes wherever they stand. A first prediction from the LLVM
  goldens' text was wrong in both directions and was discarded.
- Each moved golden was backed up and audited per function after it was
  written. In eight cases every function keeps its instruction counts, the
  slots having moved to the entry block; in four the optimizer now promotes a
  slot it could not before: `main` of `t931` and `t933` loses `phi`s, `main` of
  `t951` loses an `alloca`, a `memcpy`, a `memset`, loads, stores and GEPs, and
  `main` of `array_index_checked_targets_balanced` loses an `alloca` and a
  `memcpy`. No semantic, BIR or stdout golden moved.
- After the update, `--strategy parity --deep --build dev`: PASCALLI compile
  323 and BUCHAR compile 1815 passed. `--strategy parity --build stable`:
  PASCALLI compile 323, BUBAS compile 150 and BUCHAR compile 1815 passed.
- `test.py idempotence --build dev` for PASCALLI, BUCHAR and BUBAS: OK.
  `test.py diagnose --build dev`: OK. `check_runtime_fragments.py`: OK.
- `check_program_target.py` failed on the same 25 instructions outside its
  pinned vocabulary as before this phase, FMA, LZCNT/TZCNT and AVX forms within
  `x86-64-v3`, with counts moved by the new cases and the changed codegen. Its
  baseline predates the vendored libm; it was not re-recorded.

## Remaining risk

- **A slot is reused, not fresh.** A lowering that kept a temporary's address
  past the next iteration's write would now see that write. Nothing in the
  three suites does; the rule is recorded so that no new site starts to.
- **An `alloca` counted by a run-time value still grows the stack in a loop.**
  Its size is unknown at the function's entry; no probe reached one in a loop.
- **The program-target baseline is stale**, as above.
