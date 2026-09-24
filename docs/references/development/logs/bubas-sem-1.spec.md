<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/SEM-1 - semantic safety filter specification

## Objective

No BUBAS source error may first appear as malformed BIR, invalid LLVM IR, a
linker error, an access violation, or silently changed meaning. Repair the
three parser commitment leaks, enable the BUBAS semantic pipeline, and convert
every intentional red probe introduced by `BUBAS/TEST-3` into a source-located
compile error before lowering. Preserve all valid-program behavior and
hardcoded/dynamic parity.

## Current evidence

BUBAS currently has `sem.enabled` set to `false`, an empty `passes` array, and
no registered semantic pass factory. The grammar deliberately admits unified
numeric and string expressions, while lowering currently supplies the practical
type and binding policy.

The TEST-3 probes demonstrate three failure classes:

- malformed syntax silently recovered into an incorrect AST;
- type and arity errors reaching BIR or LLVM verification;
- missing bindings reaching the linker or compiling without a diagnostic.

The red probes are provisional by design. SEM-1 owns converting each into a
normal `expect_error` case with a source-located diagnostic golden. Verifier and
linker text must disappear rather than become accepted output.

## Syntax-boundary prerequisite

A semantic pass cannot diagnose syntax the parser has discarded. In particular,
the nameless `fn` probe is recovered into the same value shape as a legitimate
numeric assignment. Before enabling the filter, add narrow grammar commitments
for the three demonstrated recovery leaks:

- commit to the grouped-expression branch after `(` so a missing `)` cannot
  corrupt the `ProgramLineASTNode` stack shape;
- commit to the function-call branch after `fn` so a missing function name is
  diagnosed instead of backtracking to an unrelated expression;
- commit to the string-builtin branch after `CHR`/`STR`/`COMMAND` so a missing
  `$` cannot be discarded.

These are localized repairs to existing syntax, not a typed-grammar strategy.
Both generated parser modes must produce the same positioned diagnostics.

## Decision gate DG-SEM-1-A - semantic architecture

### Option A: one two-stage BUBAS semantic filter — recommended

Implement one handwritten `BubasSemanticFilterAST` pass under
`languages/bubas/sem/`. Its `run` method performs two explicit stages:

1. collect program line labels, `DIM` array contracts, and `DEF FN` signatures;
2. walk expressions and statements postorder, infer a deliberately small type
   domain, and validate every use against the collected contracts.

Register the factory for the hardcoded plan and list the same pass as a dynamic
pre-package bridge. This keeps one implementation of BUBAS policy, satisfies
P1/P6 parity, and avoids pretending that the existing generic declaration
pipeline already models BASIC's implicit scalar variables.

Trade-off: semantic tables remain intentionally sparse, and a later phase may
split the filter if tooling needs reusable symbol/type facts.

### Option B: declarative multi-pass semantic package

Build scopes, declaration collection, name resolution, builtin resolution,
type resolution, and contract validation in `bubas_sem.json`, mirroring
PASCALLI. This offers richer semantic tables and generator-native structure,
but it is substantially larger and forces BASIC's implicit variables into a
declaration model designed for richer languages.

### Option C: typed grammar partitions

Split numeric and string expression productions and reject mismatches while
building the AST. This is attractive for local operator errors but does not
solve forward `DEF FN` binding, arity, array rank, duplicate lines, or missing
jump targets. It also duplicates expression grammar and is not recommended.

Explicit maintainer approval of A, B, or C is required before implementation.

## Recommended filter contract

After the syntax prerequisite, the initial semantic type domain is only
`number`, `string`, `void`, and `error`.
Boolean results remain numeric because that is BUBAS's executable behavior.
The filter should validate:

- duplicate program lines and missing `GOTO`/`GOSUB` targets;
- duplicate arrays/functions/parameters and conflicting contracts;
- declared array existence, rank, numeric indices, and assignment element type;
- `DEF FN` existence, exact arity, argument types, and suffix-derived return
  type;
- suffix-derived scalar and parameter types (`$` means string, otherwise
  number), without requiring scalar declarations;
- builtin signatures and result types;
- unary, binary, comparison, and boolean operator operand contracts;
- assignment, `IF`, `FOR`, `NEXT`, `INPUT`, `PRINT`, and string-slice operand
  contracts.

Every failed check emits one source-located diagnostic, marks the involved node
as `error` to suppress cascades, and lets semantic execution finish collecting
independent errors. Lowering must not run when the semantic context contains an
error.

## Pipeline and parity requirements

- Set the BUBAS manifest semantic generator switch to enabled.
- Add the filter bridge and minimal builtin/type vocabulary to
  `bubas_sem.json`, regenerate, and submit indexed BUBAS semantic products.
- Register the hardcoded factory and default pass plan in the BUBAS control
  panel.
- In the dynamic pipeline, register the pass by name before semantic package
  interpretation, as required by P1. Add P2 preservation only if the filter
  deliberately exports context fields across the interpreter reset.
- Keep every implementation and diagnostic policy inside `languages/bubas/`.

## Acceptance criteria

- Every TEST-3 red probe becomes a green expected-error parity case with no
  BIR/LLVM/linker diagnostic in its golden. The three malformed-token probes
  stop in parsing; every structurally valid type or binding error stops in
  semantics.
- Every existing positive and runtime BUBAS case remains green in full parity
  with deep comparison.
- Dynamic and hardcoded semantic output and diagnostics are identical.
- BUBAS generation is idempotent and the Dev build succeeds after regeneration.
