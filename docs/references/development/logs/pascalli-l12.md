<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/L12 - add fixed strings on the shared BUCHAR substrate

**Commit:** `dd80e5b0` (2026-08-11)

PASCALLI now accepts capacity-bounded `string[N]` values without changing bare
ARC-managed `string`. Fixed strings work through aliases, locals, aggregates,
units, routine parameters and results, conversions, comparisons, builtins, and
text I/O, with semantic diagnostics for invalid capacities and known overflow
and destination-preserving runtime traps for dynamic overflow.

The implementation extracts BUCHAR's fixed-string algorithms into a
language-neutral, name-parameterized BUCLE runtime substrate. Shared semantic
constant evaluation, Tier-A/B lowering, address-oriented aggregate ABI, and
view operations serve both languages; runtime registration, symbol names, and
ARC adapters remain language-owned. BUCHAR now consumes the same substrate.

**Files changed:** Added the shared semantic and fixed-string runtime helpers;
extended generic lowering, dynamic interpretation, generation, and build
wiring; added PASCALLI grammar/AST/semantic/lowering/runtime and unit support;
refactored BUCHAR semantic/runtime hooks; documented the language and design
boundary; and added focused frontend and compile cases.

**Generated files regenerated:** Regenerated and submitted indexed PASCALLI
AST, parser, semantic, lowering, and related language products. Regenerated
BUCHAR and verified both languages' Dev/Stable generation equivalence; generated
BUBAS Dev products locally to enable its shared-infrastructure parity gate.

**Validated:** Dev and Stable release presets configured and built. PASCALLI
frontend parity passed 36/36 and deep compile parity passed 99/99; BUCHAR
compile parity passed 586/586; BUBAS compile parity passed 15/15. PASCALLI and
BUCHAR generation were idempotent. During validation, five legacy PASCALLI
string golden mismatches, a generated-call argument shift, one AST source-token
mismatch, BUCHAR's missing ARC-constructor materialization, and an initially
absent BUBAS Dev provider were exposed and resolved before the final gates.
The aggregate harness timing diagnostic also passed every language gate and
all-language regeneration idempotence.

**Remaining risk:** Error cases assert failure and hardcoded/dynamic parity but,
consistent with the existing PASCALLI harness suite, do not pin compiler
diagnostic text. No phase-spec deviation remains.
