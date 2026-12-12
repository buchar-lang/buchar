<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2N - `@latex`: idiomatic, identity-safe symbolic rendering

**Commit:** `bfa77d72` (2026-08-11)

`@latex(expr)` now renders a deterministic LaTeX math fragment at compile time
and materialises it through the existing `TextResult` bridge as an ordinary
string literal. It is a renderer, not a rewrite: `@latex(x + x)` preserves
`x + x`, while `@latex(@simplify(x + x))` renders `2 \cdot x`.

The renderer is a separate precedence-aware term visitor beside `renderText`,
but shares `splitQuotient` and `negativeSummand`, so source-shape recovery has
one rule for division and signs. Products use `\cdot`, quotients `\frac`, powers
braced exponents, scientific notation `\times 10^{...}`, and standard unary
functions their mathematical forms. Arbitrary calls fall back to
`\operatorname{...}`. Multi-character identifiers use `\mathit{...}` and escape
underscores, preserving BUCHAR identity rather than silently creating a LaTeX
subscript. The fragment deliberately carries no `$` delimiters.

**Files changed:** `symbolic_term.{hpp,cpp}` for the renderer,
`symbolic_pass.cpp` for evaluator dispatch; language contract and AI guide;
deferred-ledger cases t455/t460; new executable case t616; phase tracking.

**Generated files regenerated:** no submitted product. The ignored local
`out/generated/languages/buchar` tree was refreshed only after a failed
Dev-preferred parity run proved it predated BUCHAR/3-2O and lacked
`derive_body_item`; Stable canonical products were already current in Git.

**Validated:** development release build clean before the local artifact
refresh; Stable release preset configured and built clean. Focused t455, t460
and t616 passed hardcoded/dynamic parity. The first complete harness run, which
auto-selected the stale Dev executable, reported 570 passed and 27 failed; all
failures were existing `derive`/`@dimcheck` cases rejected by that stale parser,
while t616 passed. Git history confirmed BUCHAR/3-2O committed the Stable parser
artifacts in `e31fec6e`; with `BUCLE` explicitly selecting the Stable fused CLI,
t609 and the three focused 3-2N cases passed, followed by the complete BUCHAR
compile suite at 597 passed, 0 failed. Documentation validation and diff checks
also pass.

**Remaining risk:** the function-specific LaTeX vocabulary is deliberately
finite, but its generic fallback keeps every future call renderable. The
interrupted post-refresh Dev rebuild remains a local workspace concern only;
the Stable source configuration used for final validation is clean and complete.
