<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L1b complete: L1b-5 golden tests + L1 sign-off

**`tests/pascalli/sem/string_aliasing/main.pas`** — new test: assigns `s := 'hello'`,
then `t := s` (retain, no copy), then `Insert(' world', s, 6)` (in-place mutation),
then `writeln(s); writeln(t)`. Both print `hello world` — the Insert mutation is
visible through `t`, proving the shared backing buffer (aliasing semantics).

**`lower_ops.cpp`, `emit_string_scope_releases`** — release order changed from
unordered_map iteration (non-deterministic across compilation modes) to alphabetical
by symbol name via `std::sort`. This fixed a `[ll] dynamic != hardcoded` failure
where the order of `arc_release` calls for `s` and `t` was swapped.
`<algorithm>` added to includes.

All goldens force-refreshed. `run_sem.py` → OK.

**L1 is now complete:** L1a (mutable strings + Insert/Delete) and L1b (strings on ARC
with aliasing semantics and scope-exit cleanup) are both done.

Known limitation: string temporaries from `pascal_string_from_literal`, `Concat`, and
`Copy` carry one unbalanced reference that leaks. Eliminating this requires an
ownership-tracking pass deferred beyond L1.

---
