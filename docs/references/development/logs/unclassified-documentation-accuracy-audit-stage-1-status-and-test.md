<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Documentation accuracy audit — Stage 1: status and test references

**Commit:** (pending, 2026-07-16)

Refreshed the current implementation-status, validation, golden-harness, and
known-limitations pages for PASCALLI, BUBAS, and BUCHAR from the canonical
language contracts and current harness inventories.

- PASCALLI now records 93 semantic directories, 91 active four-artifact parity
  cases, and 2 skipped cases; the unified harness is the primary command.
- BUBAS now records 15 frontend cases and 18 compile directories: 14 stdout
  cases, 1 compile-only case, and 3 skipped cases. The stale `t08_def_fn` skip
  and obsolete BIR-7/BIR-8 limitation claims were removed.
- BUCHAR now records 86 AST nodes, 51 lowering hooks, 22 Tier-C entries / 21
  unique names, and 335 test directories. The 331 active cases are classified
  as 226 stdout, 96 compile-error, 4 runtime-error, and 5 compile-only cases.
- BUCHAR status/limitations now reflect implemented fixed strings, dynamic
  arrays, lists, sets, aggregate/ARC value semantics, module composites,
  runtime-sized extents, and mixed string/numeric concatenation, while retaining
  genuine slicing/view and Symbolic VM limitations.
- Parity wording now states what each harness actually compares instead of
  implying that BUBAS or BUCHAR compare PASCALLI's sem/BIR/LLVM artifact set.

**Generated files regenerated:** no.

**Validated:** harness-discovery-equivalent inventory script reproduced all
published counts and classifications; all 91 active PASCALLI cases have sem,
BIR, LLVM IR, and stdout goldens; all 226 normal BUCHAR cases have stdout
goldens; local Markdown links in the 12 revised language pages resolve; final
documentation diff and repository paths reviewed. No compiler build or harness
execution was required for documentation-only changes.

**Remaining risk:** counts are a 2026-07-16 tree snapshot and must be refreshed
when cases change. Test inventory proves intended coverage, not that binaries
currently pass; implementation changes still require the release-mode harnesses.
