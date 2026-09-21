<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-18Z - isolate harness runtime files

**Commit:** `98acab76` (2026-08-20)

Established a hermetic runtime-filesystem contract for BUCHAR compile cases.
Compilation remains rooted at the repository for Symbolic VM path compatibility,
while emitted executables run from their wiped per-case, per-mode output trees.
The adapter copies a case-local `fixtures/` directory there before execution, so
future I/O cases can consume committed inputs and produce relative outputs
without touching the source tree or colliding across modes and parallel cases.

Added the `exe_only` marker and first-class skipped results. JIT runs now report
filesystem-dependent cases as skipped without counting them as passes or
failures, without triggering fail-fast, and without weakening the existing JIT
compile-artifact-change check. Focused self-tests cover marker discovery,
fixture staging, compiler-versus-executable working directories, scheduler
behavior, and summary reporting; the harness guide and the inherited 1-18
campaign contract document the conventions.

**Files changed** - BUCHAR compile adapter; shared harness model, scheduler and
reporting; harness self-tests and README; BUCHAR 1-18 campaign and work tracking.

**Generated files regenerated** - refreshed local ignored BUCHAR Dev products
before validation; no submitted generated artifact changed.

**Validated** - harness self-tests 13/13; Python byte-compilation; focused
BUCHAR JIT parity 1/1; complete BUCHAR executable parity 774/774; permitted
`build-clang-cl-release-(buchar/dev)` release build; documentation validator;
`git diff --check`.

**Remaining risk** - `exe_only` is an explicit case-author obligation. The
fixture path is covered at the harness boundary with a binary self-test, but an
end-to-end BUCHAR program cannot open it until 1-18A supplies the file API.
