<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Documentation accuracy audit — factual correction pass

**Commit:** (pending, 2026-07-16)

Applied the remaining factual corrections identified by
`local/docs/audits/documentation_accuracy_audit_2026-07-15.md`.

- BUCHAR references now cover the 86-node AST, all 131 grammar rules, eight
  semantic passes and 63 referenced hook names, 51 lowering node hooks, 22
  Tier-C entries / 21 unique names, fixed strings, records/aggregates, dynamic
  arrays, lists, sets, module composites, runtime extents, and current genuine
  limitations.
- PASCALLI references now distinguish 32 active Tier-A/B node hooks from zero
  Tier-C opcodes, document all five referenced semantic hooks, and describe five
  JSON passes plus the handwritten `resolve-uses` bridge.
- BUBAS references now cover all 25 node hooks and 29 language-owned Tier-C
  opcodes, including the previously omitted numeric/raw/program/assignment ops.
- Shared architecture, language-integration, source-of-truth, workflow, and
  validation pages now use current `src/compiler/...` paths, independent source
  modes, corrected language profiles, unified PASCALLI/BUBAS commands, and the
  actual per-language parity observations. BUCHAR success, compile-error,
  runtime-error, stdout, and compile-only behavior is documented explicitly.

**Generated files regenerated:** no.

**Validated:** parsed all AST/semantic/lowering JSON contracts and confirmed
every AST node, referenced semantic hook name, and Tier-C opcode is present in
the corresponding language documentation; confirmed all 78 PASCALLI, 54 BUBAS,
and 131 BUCHAR grammar rules are indexed; changed-document Markdown links
resolve; obsolete current-reference counts, claims, and legacy paths are absent;
`git diff --check` passed.

**Remaining risk:** runtime helper pages were synchronized at feature-family
level rather than generated symbol-by-symbol. Harness inventories prove intended
coverage but the release binaries were not rebuilt or executed for this
documentation-only pass. The separate agent-routing/AI-guide restructuring plan
has not been implemented here.
