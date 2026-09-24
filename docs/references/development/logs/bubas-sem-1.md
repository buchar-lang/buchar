<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/SEM-1 - semantic safety filter

**Commit:** `2b1cf500` (2026-09-24)

BUBAS now runs one language-owned semantic pass named
`bubas_semantic_filter`. Its collection stage records program lines, `DIM`
array contracts, and `DEF FN` signatures; its postorder stage infers the small
`number`/`string`/`void`/`error` domain and validates bindings, arity, operands,
array rank and indices, assignments, jumps, builtins, and statement contracts.
The same factory is the hardcoded default plan and the dynamic pre-package
bridge, with `types` and `resolvedType` preserved across package interpretation.

The parser now commits after a grouped-expression `(`, after `fn`, and after
the `CHR`/`STR`/`COMMAND` keyword. Malformed input therefore stops at the
construct that claimed it instead of backtracking into a different AST.
Every TEST-3 leak is now an ordinary source-located expected-error case; no
accepted diagnostic contains BIR, LLVM-verifier, linker, or access-violation
text.

## Files changed

- `languages/bubas/grammar/modules/` - added the three narrow parser
  commitments and regenerated their submitted parser rules.
- `languages/bubas/sem/` - enabled the generated package, added the bridge and
  BUBAS type policy, registered the package name policy, and added the
  handwritten two-stage filter.
- `languages/bubas/interface/src/bubas_control_panel.cpp` and
  `languages/bubas/manifest.json` - registered the factory/default plan and
  separated handwritten filter sources from generated semantic products.
- `tests/bubas/cases/compile/` - accepted all 14 TEST-3 probes, refreshed six
  parser diagnostics after commitment, and recorded resolved types in the 30
  existing deep semantic goldens.
- `docs/languages/bubas/` - documented the implemented semantic layer and the
  approved single-filter rationale.
- `docs/references/development/logs/bubas-sem-1.spec.md`, `docs/todo.md`, and
  this log - archived the specification and closed phase tracking.

## Generated files regenerated

- Regenerated BUCHAR, PASCALLI, and BUBAS before the phase's first Dev build.
- Regenerated BUBAS again after the final semantic package correction and
  submitted all 51 indexed products with `bucle submit --language bubas
  --what all`.
- Updated compile goldens only through parity-gated harness commands.
- Regenerated `out/docs/phase_index.md` after closing the phase.

## Validated

- `cmake --preset llvm-mingw-release-dev` passed.
- `cmake --build --preset build-llvm-mingw-release-dev` passed after
  regeneration; the final incremental rebuild also passed.
- The first focused leak run passed nine cases and failed five because their
  provisional TEST-3 directories lacked `expect_error`; adding those required
  markers made the focused run pass 14/14.
- The first complete deep parity run passed 65 cases and failed 53. The
  failures were the six deliberately changed parser goldens, 30 stale semantic
  goldens, and hardcoded/dynamic semantic-table mismatches caused by generic
  package preparation treating BUBAS's `number` spelling as an error-kind
  builtin. Keeping `number` owned by the language filter removed the mismatch.
- `python tests/harness/test.py run bubas compile --strategy parity --filter
  _leak --jobs auto --build dev` passed 14/14.
- `python tests/harness/test.py run bubas compile --strategy parity --jobs auto
  --deep --build dev` passed 118/118.
- `python tests/harness/test.py run bubas frontend --strategy parity --jobs
  auto --build dev` passed 27/27.
- `python tests/harness/test.py idempotence --language bubas --build dev`
  passed both cycles and confirmed all 51 indexed Dev products match Stable.
- `python tests/docs/validate_agent_docs.py` and `git diff --check` passed at
  phase closure. `python tests/docs/check_license_headers.py` reported the two
  pre-existing missing tags in `pascalli-test-3.md` and also enumerated the
  tracked old phase-spec path that is deleted but not yet staged; every present
  file added by this phase passed the audit.

## Remaining risk

The semantic context is intentionally sparse: it exports types and resolved
types, but not scopes, symbols, calls, value categories, or constants. That is
the approved fit for BASIC's implicit scalar variables, not an accidental
omission. A later tooling requirement may justify splitting or enriching the
filter, but would need a new design decision and the same two-mode parity gate.

No acceptance criterion remains open and there is no deviation from the phase
specification.
