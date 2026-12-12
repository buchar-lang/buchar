<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/TEST-3 - translate and harden harness coverage

**Commit:** `c2cb8cf6` (2026-09-24)

Every active PASCALLI frontend and compile case was audited against BUBAS's
canonical lexer specification and grammar. Faithful uncovered overlap became
11 frontend cases and 26 positive compile cases. The frontend additions contain
seven positive syntax cases and four source-located syntax-error cases. The
compile additions cover arithmetic and boolean expressions, comparison values,
arrays, numeric and string functions, control flow, input/output, shared
subroutine state, string operations, and function argument/value behavior.

The negative campaign added 57 expected compile-error cases spanning program
lines, statement separation, every BUBAS statement family, expressions,
operators, calls, array subscripts, string slices, delimiters, lexical errors,
and empty input. These cases exercise the complete compiler rather than only the
frontend harness. Every one terminates at parsing with a source-located
diagnostic in both modes; no accepted error golden contains a BIR, lowering, or
LLVM verifier failure. Two executable cases cover every intentional BUBAS
runtime error currently emitted: `NEXT` without a matching `FOR` reports
`? Error 1`, and `RETURN` without `GOSUB` reports `? Error 7`.

Fourteen additional compile cases deliberately remain red. They are executable
debt for the validation defects found by the campaign: nine currently compile
when they must be rejected, three reach LLVM verification, one reaches BIR
verification, and one reaches the linker. They carry no accepted diagnostic
goldens. `BUBAS/SEM-1` owns turning them into ordinary source-located
expected-error cases; until then the full BUBAS compile suite is intentionally
red by explicit maintainer direction.

Translation followed semantic equivalence rather than spelling. Existing
BUBAS cases were retained when they already covered the PASCALLI contract.
PASCALLI-only declarations, scalar widths, fixed strings, records, enumerations,
sets, pointers, block routines, parameter modes, units, and unsupported control
forms were not copied. No compiler implementation changed.

## Files changed

- `tests/bubas/cases/frontend/` - added seven positive cases and four expected
  syntax-error cases with token/AST or diagnostic/location goldens.
- `tests/bubas/cases/compile/` - added 26 positive executable cases, 57 green
  parser-negative cases, two green expected runtime-error cases, and 14
  intentional red semantic-safety probes.
- `docs/references/phases/bubas-sem-1.md` and `docs/todo.md` - registered the
  successor semantic phase and its unresolved architecture gate.
- This log - closed TEST-3 phase tracking.

## Generated files regenerated

- Regenerated BUCHAR, PASCALLI, and BUBAS Dev products before the first Dev
  build as required for a fresh phase.
- Recorded all accepted harness goldens through parity-gated harness updates.
- Regenerated `out/docs/phase_index.md` after closing the phase.

No generated compiler or language product is submitted by this phase.

## Validated

- `cmake --build --preset build-llvm-mingw-release-dev` passed after
  regeneration.
- `python tests/harness/test.py run bubas frontend --strategy parity --jobs
  auto --build dev` passed: 27 cases, zero failures.
- Before the intentional red probes were added, `python tests/harness/test.py
  run bubas compile --strategy parity --jobs auto --deep --build dev` passed:
  104 cases, zero failures.
- `python tests/harness/test.py run bubas compile --strategy parity --filter
  _leak --jobs auto --build dev` produced the required red baseline: 14 cases,
  14 failures. Nine were unexpectedly compiled, three ended in
  `IR verification failed`, one in `BIR verification failed`, and one in an
  undefined-symbol linker error.
- The complete non-deep compile parity run produced the intentional campaign
  baseline: 104 passed and the same 14 probes failed.
- `python tests/harness/test.py idempotence --language bubas --build dev`
  passed both generation cycles and Dev/Stable equivalence before the test-only
  red probes were added.
- `python tests/docs/validate_agent_docs.py` passed; tracked
  `git diff --check` and the trailing-whitespace scan over the BUBAS harness
  passed.

`python tests/docs/check_license_headers.py` reported only two pre-existing
problems in committed `docs/references/development/logs/pascalli-test-3.md`: its
missing copyright and license tags. None of the new BUBAS files was reported;
the unrelated historical log was not changed.

## Remaining risk

The red probes demonstrate that malformed grouped `PRINT`, a nameless `fn`
call, and `CHR` without `$` can be silently recovered into incorrect ASTs.
Numeric/string assignment mismatches, string subtraction, undefined arrays,
wrong array rank, and string assignment into a numeric array compile without a
diagnostic. Wrong function arity reaches BIR verification; unary string
arithmetic and builtin argument mismatches reach LLVM verification; an undefined
function reaches the linker.

`BUBAS/SEM-1` now owns these failures. Its specification recommends one
BUBAS-owned semantic filter with contract collection followed by postorder type
and use validation, bridged identically into hardcoded and dynamic modes. The
architecture remains behind `DG-SEM-1-A` and requires explicit maintainer
approval before implementation.

Candidate development for the positive translation also exposed pre-existing
gaps in case-insensitive function symbols, loop-indexed array assignment parity,
direct printing of string-returning functions, and `DEF FN` reads of program
variables. Those compiler changes remain outside TEST-3.
