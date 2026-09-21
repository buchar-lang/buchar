<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/L13 - cross-unit const expressions

**Commit:** `0646eb5c` (2026-09-08)

PASCALLI constants now accept scalar expressions, and one checked evaluator
serves both ordinary semantic analysis and the imported-unit symbol walk.
Literals, references to earlier constants, unary `+`/`-`, and numeric
`+`/`-`/`*` fold to integer or real values; direct references also preserve
boolean and string values. Integer overflow and non-finite real results refuse
to fold. An unsupported or otherwise non-foldable initializer produces a
semantic error before lowering instead of leaving an imported constant without
a value and silently reading zero or blank.

The grammar change is confined to constant declarations: `case` selectors keep
their literal-only `<cvalue>` rule. The evaluator remains in PASCALLI's
handwritten semantic hook layer and is invoked from the canonical semantic JSON,
so generated hardcoded semantics and the dynamic interpreter share the same
folding rule.

**Files changed** - PASCALLI's constant grammar, semantic JSON, handwritten
semantic hooks and module-resolution pass; the PASCALLI language guide; new
compile cases `uses_const_expr` and `uses_const_expr_nonfoldable_error`; and
phase tracking.

**Generated files regenerated** - refreshed all three Dev language trees before
the build. Submitted PASCALLI's regenerated constant parser rule and semantic
`package.cpp`/`passes.cpp`; the other 73 indexed PASCALLI products remained
byte-identical. Regenerated the phase index after closure.

**Validated** - both release presets configure and build cleanly. The two new
cases pass targeted deep parity before their goldens are written; PASCALLI Dev
compile parity passes 104/104 and frontend parity passes 36/36. The Stable
hardcoded compile suite passes 104/104, including the in-file expression that
references an imported folded constant. PASCALLI generation is idempotent and
all 76 indexed files match Stable. Documentation validation and
`git diff --check` pass.

**Remaining risk** - imported-unit semantic diagnostics still use the module
resolver's established synthetic location, so the message names the unit and
constant precisely but the shared diagnostic printer anchors it at the importing
file's first line. Giving retained imported ASTs their own diagnostic filename
is a cross-component source-location change outside this phase.
