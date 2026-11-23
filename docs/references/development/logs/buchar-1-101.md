<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-101 - a module-level value read after a loop that branches reads garbage

**Commit:** `95bee223` (2026-11-23)

**Kind:** fix

**Features:** none

A `def` whose first read of a top-level `let` or `var` sat in a branch inside a
loop, and which read it again after the loop, compiled to a read of nothing.
For an `int` the compile printed `BIR->LLVM: missing SSA value`, exited 0, and
the program printed an address-sized integer; for a `bool` or a `string`, IR
verification failed, exit 4. Reproduced at `356bab900` on Dev and Stable, at
`-O 0` and `-O 2`. The pump-probe report
`2026-11-20-pump-probe-module-let-in-short-circuit-loop-ssa` (`and`/`or`) is
the same defect.

## What changed

- **The cause.** Core caches a global's address in `C.slots` once per frame,
  in `impl_materialize_global_slot`, and every later use in that frame reuses
  it. The address was emitted at the insertion point, so a first read in an
  `if` arm, or in the right operand of `and`/`or` (its own block since
  `BUCHAR/1-96`), left the read after the merge naming a value its block never
  saw. The address now always goes into the frame's entry block at
  `C.allocaInsertIdx`, the path BUCHAR's top-level priming already took. The
  `hoistToEntry` parameter only decides what happens with no frame.
- **A latent defect that the fix exposed.** Core's frames,
  `lower_subroutine_body`, the unit section function and a freshly created
  `main`, saved and reset `C.slots`, loops and labels but not
  `C.allocaInsertIdx`; BUCHAR's own frames did. Nothing had hoisted inside a
  PASCALLI routine until now. The first global read in one, `function Bound`
  reading `k`, inserted at `main`'s index into the routine's short entry block
  and the compiler segfaulted (12 PASCALLI cases). All three sites now save it,
  set it to 0 and restore it.
- **The silent compile is refused** (widened into this phase at the
  maintainer's direction). The BIR verifier rejects an operand that is not
  defined earlier in block order, which is the order LLVM emission maps values
  in: `BIR verification failed: function '...', block '...', instruction N:
  operand %K is not defined before this use`. With `--verify-bir=false`,
  `lowerBIRtoLLVM` now counts every operand `valueOrNull` cannot resolve and
  returns null (`Lowering to LLVM failed.`) instead of shipping the `undef` its
  27 call sites substituted. Both were probed by restoring the old placement in
  a scratch build: each refused the repro with a nonzero exit and wrote nothing.
- **Constraint.** *A value cached for the whole frame is defined in the entry
  block* in `engineering_constraints.md` (*Core types and lowering*), which
  covers the hoist index and both guards.

## Coverage

`t1481_module_value_read_after_branch_in_loop` (with `expect_heap_balance`):
first reads in an `if` arm, in `and`, and in `or`; a `var` written in a branch;
a `string` read in a `while`; and an imported unit's own `let`, which takes
the per-frame path rather than the program's primed one. Each is read again
after its loop. The pre-fix compiler refused it with five `missing SSA value`
lines; Dev passes it under deep parity.

## Golden refresh

214 `expected.bir` goldens (2 BUCHAR, 212 PASCALLI) were re-recorded with
`update --deep --force`. None of them changed in `expected.ll`, stdout, sem or
heap balance. A script audited every diff before the write: the line multiset
is identical, and once `op.ptr()` lines are set aside, every other line keeps
its order. The exceptions are constant `alloca`s and the
`pascal_strings_init` call trading places inside `main`'s entry block (5 cases),
since hoisted addresses and allocas now share the hoist region ahead of the
call. Every moved `op.ptr()` lands in an entry block. Rewritten goldens whose
content had not changed were restored byte for byte; `update --force` had
written them CRLF.

## Files changed

- **Core:** `src/compiler/lowering/ops/lower_ops.cpp`,
  `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `src/compiler/bir/verifier.cpp`, `src/compiler/lowering/bir_to_llvm.cpp`,
  `include/bucle/compiler/lowering/bir_to_llvm.hpp`.
- **Tests:** the new case above; the 214 `expected.bir` goldens.
- **Documentation:** `engineering_constraints.md`; `docs/todo.md` loses this
  phase.

## Generated files regenerated

`bucle gen` ran for BUCHAR, PASCALLI and BUBAS with a freshly built Stable
`bucle` before the first Dev build, because both binaries predated the
`356bab900` merge. No grammar or canonical JSON changed, so nothing was
submitted. `out/docs/phase_index.md` was regenerated.

## Validated

- Dev and Stable builds: no warnings.
- Complete compile suites under `parity --deep` on the final tree. Dev: BUCHAR
  1917 passed and 1 failed, PASCALLI 379 passed, BUBAS 152 passed. Stable:
  BUCHAR 1918 passed, PASCALLI 379 passed, BUBAS 152 passed. The one Dev
  failure, `t1429_fs_rename_listdir`, gave no diagnostic. Run alone it failed
  2 of 3 times under `parity --deep` and passed 4 of 4 under `hardcoded`. It
  passed in both earlier complete runs of this phase and on Stable, and it is
  the heap-balance flake `OTHER/HARN-14` and `DOCS/UPDATE-45` record.
- Before the golden refresh, the same complete runs showed only the 214 BIR
  diffs audited above, plus the 12 PASCALLI segfaults, which the hoist-index
  reset cleared.
- `t1481` written by `update --write-missing`, which is parity-gated. It fails
  on the pre-fix Stable binary.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: passed.
- `validate_agent_docs.py`, `generate_phase_index.py` and `git diff --check`:
  clean. `check_license_headers.py` raises one finding, which predates this
  phase: the empty `run_serial` marker of `t1429`, which `OTHER/HARN-14`
  added and the checker does not exempt; it is queued as `OTHER/HARN-15`.
  This phase's files pass.

## Remaining risk

- **The verifier checks definition order, not dominance.** It catches exactly
  what emission cannot map. A definition that comes earlier in block order but
  does not dominate its use still reaches LLVM's verifier, which refuses it
  with a nonzero exit, though not at the BIR level.
- **Core's synthetic witnesses never switch `C.currentFn`.** They lower no user
  code and read no slot today. One that did would hoist into its caller's
  entry block and read `C.slots` from the caller's frame.
- **Not run:** the frontend suites, the JIT lane and the examples. The phase
  changed no grammar, parser or AST.
