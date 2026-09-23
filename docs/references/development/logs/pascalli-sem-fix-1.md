<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-1 - close semantic guards and default-string safety

**Commit:** `fe94b835` (2026-09-23)

PASCALLI now rejects call arity, assignment, function-result, and unsupported
operator mismatches in a post-resolution semantic validation pass, before BIR
or LLVM emission. The shared call validator exposes arity diagnosis as an
explicit language policy switch, preserving BUCHAR's established diagnostic.
PASCALLI's assignment hook owns its scalar, string, set, structural aggregate,
routine-value, and implicit no-argument function compatibility rules.

The heap-string runtime now treats null as the canonical empty string across
observation, copying, comparison, concatenation, mutation, and output. Mutation
materializes writable storage through `pascal_string_ensure`; string-producing
lowering records ownership; inline aggregates containing strings are
zero-initialized and their Pascal array leaves participate in ARC traversal.
Value-string parameter cleanup is tied to ownership explicitly acquired by the
generic prologue, preserving BUCHAR's borrowed parameter convention.

## Files changed

- PASCALLI semantic JSON, hooks, control-panel pass plan, generated semantic
  package, and semantic documentation.
- Shared semantic call validation and its interpreter/generator plumbing.
- PASCALLI lowering JSON, runtime ABI/materializer/string fragment, generated
  lowering package, and runtime documentation.
- Shared lowering ownership bookkeeping and recursive array ARC helpers.
- Seven new or populated PASCALLI compile cases for arity, unary operators,
  record assignment, and default heap strings; affected semantic, BIR, LLVM,
  diagnostic, and heap-balance goldens were refreshed.
- PASCALLI design rationale, implementation status, runtime ABI baseline, and
  this phase record.

## Generated files regenerated

- Regenerated and submitted the indexed BUCHAR, PASCALLI, and BUBAS products
  after the semantic-op generator signature changed. The substantive generated
  products are PASCALLI semantic/lowering packages and BUCHAR's explicit
  default arity-policy argument.
- Regenerated `tests/runtime/runtime_abi_baseline.json` for
  `pascal_string_ensure`, deliberately retaining the known missing `read_sparse`
  entry as unrelated open work.
- Regenerated `out/docs/phase_index.md` after phase closure.

## Validated

- Dev and Stable configure/build passed with the release presets; Stable used
  the configured SuperLU 7.0.1 and oneMKL 2026.1 provider roots.
- Focused deep parity passed all 12 repaired PASCALLI cases; complete PASCALLI
  compile deep parity passed 213 cases in both Dev and Stable.
- Stable repository diagnostics passed: PASCALLI frontend/compile, BUBAS
  frontend/compile, BUCHAR frontend/compile, and regeneration idempotence.
- PASCALLI regeneration idempotence passed with all 76 indexed files matching
  Stable. No PASCALLI error golden contains `BIR verification failed` or
  `IR verification failed`.
- Runtime fragment, ownership, vocabulary, and ABI checks passed. The ABI check
  reports 502 described functions against the 500-symbol baseline.
- All 52 examples compiled and ran in both Dev and Stable.
- Agent-document validation and `git diff --check` passed.

Intermediate validation exposed failures that were corrected rather than
accepted. The first complete PASCALLI update found 61 stale deep goldens after
the ownership correction, and 13 cases initially exposed missing assignment
compatibility or value-string lifetime handling; refreshed parity goldens and
the semantic/ownership fixes brought the suite to 213/213. The first Dev
repository diagnostic then found eight BUCHAR regressions: one duplicate arity
diagnostic and seven borrowed-parameter over-releases. Explicit arity policy
and acquired-ownership tracking restored all eight, after which the complete
Stable diagnostic passed. Two runtime-check invocations initially failed only
because both build trees existed and no build was selected; rerunning them with
`BUCLE_BUILD=stable` passed.

`harvest_runtime_abi.py --check-baseline` continues to report the pre-existing
unrelated `+ bucle: read_sparse void(ptr)` delta recorded in `docs/todo.md`.
The phase does not absorb that symbol into its baseline change.

## Remaining risk

The known `read_sparse` runtime-ABI harvest mismatch remains open outside this
phase. Older fixed-string cases still advertise their pre-existing missing deep
goldens as harness skips; every case added or changed here has parity coverage.
