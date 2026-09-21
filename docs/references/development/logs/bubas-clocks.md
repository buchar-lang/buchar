<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/CLOCKS - the BASIC surface for the BUCLE clocks

**Commit:** `5dd3bb88` (2026-09-05)

BUBAS now exposes the three shared clocks from `BUCLE/RUNTIME-10` as bare
numeric keywords: `TIMER` reads monotonic seconds, `TICKS` reads the processor
cycle counter, and `MSEC` reads Unix milliseconds. The runtime fragment was
already language-independent and reachable; this phase adds only BUBAS's
surface and lowering.

Each keyword follows the established `RND` vertical pattern: a grammar atom
constructs its own fieldless, source-shaped AST node; the formatter prints the
keyword; and a distinct Tier-C lowering opcode is declared in
`bubas_lower.json`, registered in generated wiring, dispatched dynamically,
and emitted into the generated hardcoded engine. Both modes call the same
handwritten lowering function. The lowering uses `ensure_fn`, never the pure
variant, because merging two nullary clock calls would turn elapsed time into a
constant zero under optimization.

`TIMER` already returns BUBAS's `f64`. `TICKS` and `MSEC` retain the runtime
ABI's `i64` signatures and widen each result with BIR `sitofp`; declaring either
runtime function as returning `f64` would disagree with the shared ABI. Unix
milliseconds remain exactly representable at present magnitudes. A cycle count
above 2^53 can lose single-cycle precision in BUBAS's all-`f64` model, but an
elapsed interval containing real work remains usable at the coarser spacing.

The executable case prints only derived facts: monotonic non-regression,
positive elapsed cycles, and a wall-clock window between 2023-11-14 and
2050-01-01. It also prints the measured loop's accumulated-result predicate so
the optimizer cannot delete the loop and make the cycle assertion pass for the
wrong reason. A separate frontend case fixes the three token and AST shapes.

**Files changed:** canonical BUBAS grammar, AST, formatter and lowering JSON;
the BUBAS lowering header, implementation and dynamic dispatcher; the generic
lower-package emitter's BUBAS supplement; the BUBAS AI guide; generated Stable
BUBAS products; and new frontend/compile cases with tokens, AST, semantic, BIR,
LLVM and stdout goldens.

**Generated files regenerated:** `bucle gen --language bubas` regenerated all
47 indexed BUBAS products; the idempotence workflow submitted them, with 12
tracked Stable products changing. `phase_index.md` was regenerated after this
entry was written.

**Validated:** Stable and Dev release builds pass. Full BUBAS parity passes in
both trees: 16 frontend cases and 18 compile cases, 0 failures. The new compile
goldens were accepted only after deep hardcoded/dynamic parity. BUBAS
regeneration is idempotent and all 47 indexed Dev products match Stable. The
formatter prints all three keywords. All four runtime audits pass against Dev:
fragment/JIT resolution, ownership, dynamic loading and the ABI baseline. The
documentation validator and `git diff --check` pass after phase-index
regeneration. Initial runtime-audit invocations incorrectly supplied the
unsupported `--build dev` option and failed at argument parsing; rerunning via
the documented `BUCLE_BUILD=dev` selector passed. The first documentation
validation reported the pre-existing generated phase index stale; regeneration
followed before the final passing run.

**Remaining risk:** clock implementations remain Windows-only with the rest of
the runtime. A measured computation whose result is unobserved may still be
optimized away; the guide states the requirement and the executable case keeps
its loop result live. BUBAS necessarily exposes integer clocks through `f64`,
with the cycle precision limit above.
