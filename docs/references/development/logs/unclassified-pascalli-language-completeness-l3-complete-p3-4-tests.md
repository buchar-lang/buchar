<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L3 complete: P3-4 (tests)

Four golden test cases bootstrapped under `tests/pascalli/sem/`:

- `ptr_basic/` — `new(p)`, `p^ := 42`, `x := p^`, `p^ := p^ + 1`, `dispose(p)`.
  Exercises deref LHS assignment, deref RHS read, arithmetic through pointer. Prints `42`, `43`.
- `ptr_nil/` — `p := nil`, `p = nil` / `p <> nil` comparisons driving `if`/`else` branches.
  Exercises nil assignment, pointer equality comparison via `icmp eq/ne`. Prints `1`, `99`, `1`.
- `ptr_alias/` — `type PInt = ^integer`; two aliased pointer variables, `new`/assign/read/dispose.
  Exercises pointer type aliases resolved through the existing two-pass alias mechanism. Prints `10`, `20`, `30`.
- `ptr_param/` — `increment(ptr: ^integer)` modifies heap integer through value-parameter pointer.
  Exercises pointer passed by value; deref on LHS inside a called procedure. Prints `5`, `6`, `8`.

Validated: `run_sem.py` → OK (48 tests, up from 44).

**L3 — Pointer types is fully complete.** All five phases (P3-0 through P3-4) shipped:
BIR pointer opcodes (`PtrNull`/`New`/`Dispose`), `sem::TypeKind::Pointer`, grammar + AST
(`^T`, `p^`, `@v`, `nil`, `new`/`dispose`), semantic passes, lowering
(`malloc`/`free` via get-or-insert LLVM declarations), and test coverage.
Pointer variables, nil comparison, type aliases, and value-parameter pointer passing
all work end-to-end.

Note: `p^.field` (deref + field chain) explicitly deferred as a follow-up design pass.
Note: `p := nil` compatibility relies on LLVM 23 opaque pointers making all `ptr` types
interchangeable; no sem-level nil subtype rule exists yet.

---
