<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-1 - close semantic guards and default-string safety

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

## Objective

Every source-level type, operator, and call-contract error covered here must be
reported by PASCALLI semantics with a source location. No such case may reach
BIR or LLVM verification. Default-initialized heap strings must behave as empty
strings in scalars and aggregate leaves without requiring eager allocation.

## Semantic scope

1. Make the shared call-argument validator compare actual and formal counts
   before per-argument mode and type checks. Cover too few, too many, and an
   argument passed to a zero-parameter routine.
2. Add PASCALLI-owned assignment compatibility covering scalar, string,
   structural aggregate, field, and function-result assignments without moving
   Pascal policy into core.
3. Validate `FunctionName := expression` after routine signatures exist. The
   validation pass reads the declared result type directly and reports a
   source-located mismatch before lowering.
4. Make failed unary and binary operator-table lookup emit one source-located
   PASCALLI diagnostic, suppressing cascades when an operand is already
   error-typed.
5. Replace backend-verifier goldens in all affected cases with semantic
   diagnostics and populate `record_field_type_mismatch_error`.

## Runtime scope

PASCALLI's zero-initialized heap-string pointer is the canonical empty value.
Audit every string runtime entry point and make observation, copying,
comparison, concatenation, mutation, and output consistently null-safe. Retain
ARC ownership rules: null is never allocated merely to represent empty text,
and releasing or copying it must remain harmless.

Cover default strings as locals, unit globals, record fields, and array
elements; populate `record_heap_string_field` and retain
`uses_uninitialized_string_global` as a regression case. Add heap-balance or
allocation-failure markers only to cases that actually exercise allocation.

## Architecture and parity constraints

- Pascal's function-name result assignment and conversion policy remain in the
  PASCALLI language layer (LA1 and SG1).
- Shared semantic helpers may expose language-neutral structural comparison,
  but they do not choose PASCALLI conversions.
- Dynamic and generated hardcoded semantics must run the same new validation
  and produce identical diagnostics and artifacts (P1, P2, and P6).
- Runtime changes remain in PASCALLI's C fragments (LA4).
- Canonical semantic JSON and handwritten hooks are edited first; generated
  products are regenerated and never treated as authority.

## Validation

Run focused parity for each repaired case, regenerate PASCALLI, rebuild the Dev
preset, then run complete PASCALLI frontend and compile parity with deep
artifacts. Audit semantic-error goldens for `BIR verification failed` and
`IR verification failed`, run scoped regeneration idempotence, rebuild Stable,
and finish with the repository diagnostic and example checks.
