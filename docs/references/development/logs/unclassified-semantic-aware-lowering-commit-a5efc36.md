<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic-aware lowering (commit a5efc36)

* Lowering now consumes semantic context instead of relying only on raw syntax.
* Added semantic-aware Pascalli lowering for identifiers, assignments, variable-backed storage slots, typed `write`/`writeln`.
