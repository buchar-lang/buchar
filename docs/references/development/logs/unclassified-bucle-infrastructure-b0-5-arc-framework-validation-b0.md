<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE infrastructure — B0-5: ARC framework validation — B0 complete

Three checks executed:

**Build** — clean across all five sub-phases; no warnings on new code.

**BIR printer round-trip** — `local/playground/arc_bir_check.cpp`: constructs a BIR
function containing `Op::ArcRetain` and `Op::ArcRelease` via the Builder API, calls
`bucle::bir::print`, and asserts both `"arc.retain"` and `"arc.release"` appear in the
output. Program exits with `OK`. Compiled against `bucle_bir.lib` (release, `/MD`).

**BIR verifier** — `bucle::bir::verify` called on the same module; returns `{true, {}}`.
Verifier is currently a stub that always passes; confirmed callable and API-compatible
with the new ops.

**End-to-end** (deferred) — no Pascalli program emits ARC BIR ops yet; full validation
(retain/release materializer correctness, destructor dispatch, header layout at `hdr-16`)
is deferred to L1b when strings are switched to ARC.

B0 is complete. L1b may now proceed.

---
