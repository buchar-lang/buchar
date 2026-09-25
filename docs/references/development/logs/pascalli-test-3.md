<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/TEST-3 - translate applicable BUCHAR harness coverage

**Commit:** `e15a9c5e` (2026-09-23)

Every active BUCHAR frontend and compile case was audited against PASCALLI's
canonical lexer specification and grammar. Faithful overlap became 40 new
frontend cases and 97 new compile cases, named and structured according to the
existing PASCALLI harness. The additions cover scalar and fixed-string
expressions, arrays, records, enumerations, sets, pointers, routine and routine
value behavior, parameter modes, control flow, input/output, units, and
source-located errors.

Translation followed a semantic-equivalence rule rather than a spelling rule:
each case expresses the BUCHAR behavior through syntax PASCALLI actually owns.
For example, character cases use `Chr` because PASCALLI character values do not
share BUCHAR's literal spelling. Cases whose subject is a BUCHAR-only facility
- including dimensions, symbolic values, tuples and lists, dynamic arrays and
views, ownership syntax, sparse and linear algebra, complex numbers, providers,
and persistence - were not copied. Existing PASCALLI cases were retained when
they already covered the same contract.

Candidates that exposed a current hardcoded/dynamic difference were also left
out rather than accepted with a skip. Those observations include direct calls
through a named function parameter, fixed-string function-result conversion,
some semantic-error diagnostics, local heap-string initialization, and
cross-unit aggregate returns. They remain compiler findings, not valid parity
goldens for this test-translation phase.

## Files changed

- `tests/pascalli/cases/frontend/` - added 39 positive syntax cases and one
  source-located syntax-error case, with token, AST, and diagnostic goldens.
- `tests/pascalli/cases/compile/` - added 97 behavior, compile-error, and
  runtime-error cases, with semantic, BIR, LLVM, and outcome goldens.
- `docs/todo.md` and this log - closed phase tracking.

## Generated files regenerated

- Regenerated BUCHAR, PASCALLI, and BUBAS Dev products before the first Dev
  build, using the Stable generator as required for a stale generated tree.
- `out/docs/phase_index.md` was regenerated.

No generated compiler or language product is submitted by this phase.

## Validated

- `cmake --build --preset build-llvm-mingw-release-stable` passed.
- Stable `bucle gen --language` passed for `buchar`, `pascalli`, and `bubas`.
- `cmake --build --preset build-llvm-mingw-release-dev` passed.
- `python tests/harness/test.py run pascalli frontend --strategy parity --jobs
  auto --build dev --show-progress` passed: 76 cases, zero failures.
- `python tests/harness/test.py run pascalli compile --strategy parity --jobs
  auto --deep --build dev --show-progress` passed: 206 cases, zero failures.
  The reported artifact skips belong to older fixed-string cases with
  incomplete deep goldens; every case added here ran in both modes without a
  skip.
- `python tests/harness/test.py idempotence --language pascalli --build dev`
  passed both generation cycles and Dev/Stable equivalence.
- `python tests/docs/validate_agent_docs.py` passed; the phase index was
  regenerated; `git diff --check` passed.

During case development, unsupported or non-parity candidates failed focused
updates and were removed rather than weakened. One direct diagnostic run of a
local heap-string candidate did not terminate and was stopped; that candidate
is not part of the submitted suite. Corrected candidates and both complete
parity suites subsequently passed. An additional source-header audit initially
failed because its ad-hoc check expected brace comments instead of PASCALLI's
standard `//` banner; the corrected audit passed all 146 added Pascal files.

## Remaining risk

The translation intentionally does not claim coverage for BUCHAR-only concepts
or for overlapping concepts that PASCALLI cannot yet express with parity. The
excluded parity findings may merit separate compiler phases, but resolving them
would change language implementation and lies outside this test-only phase.
