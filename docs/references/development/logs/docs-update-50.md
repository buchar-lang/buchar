<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-50 - The benchmark record name resolved by the release recipe

**Commit:** `797570fd` (2026-12-13)

**Date:** 2026-12-13

**Kind:** other-maintenance

**Features:** none

Step 1 of `installer_from_scratch.md` recorded the benchmarks with a literal
`<machine>` placeholder, so its block could not be pasted as it stood on the
clean integration worktree. The block now reads the record name from the
existing `benchmarks/*/*/results/*.json` and sets `$machine` only when every
record carries the same one, as `generate_content.py`'s one-record rule
requires. With none or several, it stops and leaves `$machine` empty, so each
`run.py` refuses its `--record` rather than writing a record under a wrong
name. The phase took no queue entry; it was opened on `OTHER/IP-6`'s branch
and renamed by the maintainer.

## Files changed

- `docs/references/development/installer_from_scratch.md`: step 1's record
  block and the two sentences that name its argument.

## Generated files regenerated

None.

## Validated

- The resolution block in Windows PowerShell 5.1: one name in the tree
  resolves to `ultra5-238v`; a tree with no record and one with two names each
  stop with the names found.
- `check_doc_closure.py` and `check_shipped_commands.py` pass.
- The benchmarks themselves were not run; that is the reference machine's.

## Remaining risk

- Not run under PowerShell 7, which is not installed on this machine.
