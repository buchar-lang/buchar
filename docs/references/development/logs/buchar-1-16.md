<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-16 - closed heterogeneous `variant` scalar

**Commit:** `7d66645c` (2026-08-31)

Implemented the approved A1/B6/C1/E2 contract as one closed inline tagged union
over `int`, `float`, `complex`, and `string`. The source surface is `x is T`,
checked non-consuming `x as T`, `.typename`, and `case type T name:` with exact
type aliases, exhaustive-or-`else` matching, arm-local native bindings, and no
flow narrowing or dynamic operator forwarding.

The neutral semantic substrate now represents a managed `TaggedUnion`; BUCHAR
alone fixes its four alternatives and `{i64, [2 x i64]}` ABI. Target-directed
boxing covers defaults, assignments, globals, calls/results, record/tuple
fields, fixed arrays, dynamic arrays, and lists. The tag-aware C runtime owns
copy-in, retain/drop, strict equality, type names, printing, and deterministic
projection errors. String alternatives retain/COW correctly, owned temporaries
move once, overwrite drops the old active value, and self-assignment is safe.

Strict equality compares tags before active payloads and performs no numeric
coercion. List removal uses that same predicate instead of byte-comparing string
handles. `set[variant]`, vector/matrix placement, sparse placement, invalid
payloads, implicit projection, unsupported inspection targets/operators, and
invalid match shapes are source-located semantic errors. A parser prefix was
left-factored so mixed type/value cases reach the intended semantic diagnostic.

**Files changed** — neutral semantic/BIR/lowering type support; BUCHAR canonical
grammar, AST/semantic/lowering JSON and hooks; BUCHAR lowering, runtime fragment,
runtime ABI registration, and CMake wiring; variant concept and offline language
guide; three compile cases plus the seven parser goldens whose token IDs/type
expectation lists necessarily changed; runtime ABI baseline; work tracking.

**Generated files regenerated** — all three Dev language products were
regenerated before the first build; all 66 indexed BUCHAR products were
promoted to the Stable language tree; the new cases generated stdout,
semantic-table, BIR, LLVM, runtime-error, and semantic-error goldens as
applicable; the runtime ABI baseline and phase index were regenerated.

**Validated** — Dev and Stable LLVM-MinGW release builds passed. The three new
cases passed deep hardcoded/dynamic golden generation; the success case passed
heap balance while exercising all twelve directed alternative replacements,
copy/pass/return, aggregates, arrays, lists, strict equality, inspection, and
both exhaustive and `else` matches. Stable hardcoded execution passed all three
new cases. Complete Dev BUCHAR compile parity passed 931/931. BUCHAR generation
idempotence and Dev/Stable equivalence passed for all 66 indexed files. Runtime
ABI harvesting scanned 767 emitted modules and recorded exactly eight new
symbols; the final ABI baseline check, documentation validator, and diff checks
passed.

**Remaining risk** — no known deviation from the closed four-alternative phase
contract. General reflection, dynamic arithmetic, variant hashing/set keys, and
user-defined alternatives remain deliberately outside it. The complete Stable
suite was not rerun; Stable was covered by a full build and the three focused
phase cases, while the complete 931-case parity gate ran against Dev.
