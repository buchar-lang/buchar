<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Agent-policy critical-rule restoration

**Commit:** (pending, 2026-07-16)

Compared the committed agent policies from `HEAD` with the compact synchronized
version and restored the architecture-preserving operational substance in a
token-efficient normative form.

- Restored explicit P1–P6 pipeline parity rules, LA1–LA6 language-authoring
  rules, and SG1 semantic-error ownership with their concrete fix points.
- Restored source-mode, generator/template, indexed-submit, frontend strategy,
  CLI mode ownership, C++/LLVM discipline, and change-type validation rules.
- Kept `AGENTS.md` canonical and `CLAUDE.md` byte-identical.
- Extended documentation validation to require critical rule identifiers,
  registration APIs, lowering sites, linkage guard, and submit index.

**Generated files regenerated:** no.

**Validated:** synchronized-policy validator passed; policy hashes are
identical; all P1–P6, LA1–LA6, and SG1 markers are present; `git diff --check`
passed.

**Remaining risk:** the restored policy is intentionally condensed to 296
lines, so explanatory examples from the committed files remain omitted. The
normative constraints and concrete architectural fix points are retained.
