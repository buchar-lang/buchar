<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2Z - complete `@dimcheck` operator coverage

**Commit:** `94695b22` (2026-08-16)

Completed the formal-dimension abstract interpreter for every current symbolic
operator and listing shape. Dimension-preserving transforms, replacement
compatibility, calculus, selection, exact table ranges, scalar sums/products,
and compile-time listing selection now have sound recursive rules. Listing
forms that the Symbolic VM does not define are rejected explicitly rather than
silently treated as scalars.

The three approved permanent boundaries are enforced and documented:
`@numerator` and `@denominator` cannot recover the exact simplified quotient
partition from a combined dimension vector, and `@load` cannot prove dimensions
from a `.buex` artifact that carries no dimension contract. Definition-time
unknown table/product ranges are likewise refused rather than assigned an
invented cardinality. The rejected alternatives and rationale live in the
BUCHAR design record; the normative operator table lives in the language
contract.

**Files changed** — `languages/buchar/sem/src/symbolic_pass.cpp`; BUCHAR
language contract and design rationale; focused compile cases t681 through
t700 with parity-approved output/error goldens; open-work tracking. The closed
`docs/references/phases/buchar-3-2.md` specification was removed.

**Generated files regenerated** — BUCHAR Dev products under `out/generated/`
were refreshed from canonical inputs to remove stale local parser output before
the complete campaign. No generated product is a tracked phase deliverable.
`docs/references/development/phase_index.md` was regenerated after this entry.

**Validated** — BUCHAR/dev release configure and build passed. The focused
`dimcheck_` parity campaign passed all 27 cases. Its first parallel run had one
dynamic-only t682 failure that did not reproduce in isolation or on the full
focused rerun. The first complete parity campaign passed 630 cases and failed
51 because the local Dev hardcoded parser was stale (including old token IDs
and rejected current `matrix[...]` syntax); after `bucle gen --language buchar`
and rebuild, the complete BUCHAR compile parity campaign passed all 681 cases.
BUCHAR generation idempotence passed across two cycles, with all 66 indexed
Dev/Stable files equivalent. Agent-document validation, done-metadata checking,
and `git diff --check` also passed.

**Remaining risk** — the permanent refusals and definition-time-known range
requirement are intentional language boundaries, not missing implementation.
No phase-specification deviation or unverified executable path remains.
