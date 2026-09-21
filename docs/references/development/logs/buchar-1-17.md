<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-17 - typed associative container `assoc[K, T]`

**Commit:** `c3193249` (2026-08-31)

Implemented the approved neutral `TypeKind::HashMap` contract and BUCHAR
`assoc[K, T]` surface with structure-of-arrays runtime storage. Associative
containers support typed and inferred construction, lookup, existing-key
subscript assignment, strict `.insert`, insert-or-replace `.put`, `.remove`,
`.contains`, `.clear`, `.length`, cloning, nesting, and `for value at key`
iteration. Keys reuse the `set[K]` hash/equality policy; values may be arbitrary
supported non-reference values, including managed aggregates and variants.

The runtime owns keys and values through one ARC object descriptor, preserves
the stored key while replacing a value, stages aliased arguments safely, and
rehashes without exposing bucket order. Semantic checks reject invalid key
types, duplicate literal keys, references, malformed pairs, mutation during
iteration, and invalid iteration bindings. Missing lookup/assignment and
duplicate strict insertion fail at runtime; missing removal is a no-op; `.put`
returns `true` only for a newly inserted pair. Dynamic and hardcoded lowering
implement the same Tier-C contract.

**Files changed** — neutral semantic type/helper/printer and lowering support;
canonical BUCHAR grammar, AST, semantic, formatter, and lowering definitions;
generated lexer/parser/AST/semantic/lowering products; BUCHAR runtime fragment
and ABI description; design and offline language documentation; runtime ABI
baseline; ten associative-container compile cases and seven parser diagnostic
goldens shifted by the new keyword; work tracking.

**Generated files regenerated** — regenerated all three languages before the
first Dev build, regenerated and promoted all 66 indexed BUCHAR products,
regenerated Dev and Stable runtime ABI headers, deep semantic/BIR/LLVM goldens
for the contract case, runtime ABI baseline, and phase index. Scoped BUCHAR
generation was idempotent across two cycles and every indexed Dev/Stable file
matched.

**Validated** — final Dev and Stable release builds passed; full BUCHAR Dev
frontend parity passed 2/2 and compile parity passed 945/945; all ten new cases
passed focused Stable parity, including heap checks for managed and aggregate
values; runtime ABI harvesting scanned 775 compilable modules and the checker
accepted 437 described symbols; the runtime-fragment check passed 47/47 and the
runtime-ownership invariant passed; JSON, phase documentation, and diff hygiene
checks passed.

**Remaining risk** — iteration order is intentionally unspecified and
reference iteration remains unsupported. The inherited 64-slot ARC registry
ceiling remains. During an early aggregate-value fixture, a bracket list literal
inside a record constructor lowered to a null value and the resulting native
program segfaulted; the supported explicit `list[T](...)` spelling passes, but
the bracket-literal lowering defect is pre-existing, outside this phase, and
unresolved. The complete Stable suite was not rerun; Stable received a clean
full build and focused parity for every new case, while the complete 945-case
parity gate ran on Dev.
