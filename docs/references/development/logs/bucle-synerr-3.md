<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/SYNERR-3 - Panic-mode recovery with sync sets (multiple errors per compile)

**Commit:** `412205cf` (2026-06-20)

**Summary:**

Implemented PEG-style panic-mode recovery in the BUCLE parser engine, per the
SYNERR-0 / DG-B1 locked design and the decision gate resolved 2026-06-20
(`recover(...)` keyword factor + rule-local boundary + ordered stderr multi-error
output). A `recover( ';', '::' )` boundary on BUCHAR's `<stmt_seq>` now catches a
committed (`cut`-induced `-1`) statement failure, emits the localized diagnostic,
discards the partial AST, skips to the next `;` (consuming it) or block closer
`::` (stopping before), and resumes parsing — reporting many errors per compile
instead of aborting at the first. Cut localizes *within* a statement (SYNERR-2);
recover is the boundary that resynchronizes *between* statements. Both the
generated (hardcoded) parser and the dynamic `CodeParser` honour it identically
because recovery is defined on the shared `syntax::TNode` model (the SYNERR-0
parity fixpoint) — verified byte-identical multi-error sequences across modes.

**Mechanics:**

- **`recover` sentinel** — epsilon-like `TNode` (`TK_RECOVER`) carrying a
  `std::vector<TokenId>` stop set. Convention: `set[0]` is the consumable
  separator (`;` — consumed on match so parsing resumes at the next statement);
  `set[1..]` are stop-before tokens (`::` — left for the enclosing block). EOF is
  an implicit stop.
- **Catch = the `-1` channel.** A recover handler is installed per rule
  invocation (sync set, resume target = node after `recover`, AST stack depth at
  entry). When a child item returns `-1` and the handler is active with budget
  left: emit the pinned diagnostic, unwind the AST operand stack back to the entry
  depth (pop non-owning handles; arena owns the nodes), skip to a sync token,
  and jump to the resume target (a node-table loop / `s = recResume` — no stack
  growth despite the right-recursive `<stmt_seq>`).
- **Progress/termination** is guaranteed because every recovery cycle is preceded
  by ≥1 token consumed past the item's `cut`; a soft cap (`kMaxSyntaxErrors = 20`)
  guards against cascades. `parseFile`/`parseCode` fail overall when ≥1 error was
  emitted (errors already printed in source order).

**Changes:**

- **Front-end (shared `TNode` model):** `TK_RECOVER_KW`/`TK_RECOVER` sentinels +
  `(`/`)` meta-tokens (`syntax_specs.*`); `TNode::recoverSet` + `isRecover()`,
  `isTerminal()` excludes `TK_RECOVER` (`syntax_kernel.*`); `FactorNode` parse of
  `recover( <terminal-list> )` and `isFactorStart` (`syntax_parser.cpp`).
- **Parser IR:** `IRNode::Kind::Recover` + `recoverSet` carry; `build_ir` maps
  `TK_RECOVER`; dump label (`parser_ir.*`, `parser_ir_dump.cpp`,
  `include/bucle/gen/parser_ir.hpp`).
- **Generated emitter:** node kind `4`, per-recover `g_sync_*` arrays + two node
  columns (`syncSet`, `syncLen`), per-invocation recovery handler, and the
  recovery action in the nonterminal hard-fail path (`emit_parser_rules.cpp`).
- **Scaffold:** `syntaxErrorCount_`/`kMaxSyntaxErrors`, `recoveryBudgetLeft()`,
  `emitPendingSyntaxError()`, `unwindAstTo()`, `skipToSync()`; `parseFile` reset +
  fail-on-recovered-error (`scaffold_class.tpl`, `scaffold_methods.tpl`).
- **Dynamic `CodeParser`:** mirrored handler on the shared `TNode` walk —
  `isRecover()` branch, recovery state, `-1`-intercept, and the three helpers
  (using `machine`/`L`); reset + fail-on-recovered-error
  (`code_parser.hpp/.cpp`).
- **BUCHAR grammar:** `<stmt_seq> = recover(';','::') <stmt_seq_body>`; body split
  into `<stmt_seq_body>` (AST actions unchanged) (`buchar_statements.bgsyn`).

**Generated files regenerated:** Yes — BUCHAR parser (`bucle gen --language
buchar`, dev tree). PASCALLI and BUBAS parsers were regenerated + submitted by
`check_regen_idempotence.py` because the shared scaffold changed; their node
tables gained the two inert sync columns and the kind-4 case, but carry **no**
`recover` node, so behaviour is identical (the mechanical half of SYNERR-5).

**Validated (dev release preset):**
- `python tests/buchar/harness/run_compile.py` — OK, dynamic == hardcoded for
  every case, incl. new `t212_recover_multi_let_expr` (two `let := ;` errors,
  valid statement recovered between) and `t213_recover_block_boundary`
  (recovery inside an `if` block + at def-body level).
- `python tests/harness/python/run_sem.py` (PASCALLI) — OK (scaffold inert).
- `python tests/bubas/harness/run_compile.py` — OK (scaffold inert).
- `python tests/harness/python/check_regen_idempotence.py` — OK; all three
  languages idempotent and dev == stable.

**Remaining risk / follow-up:**
- **Empty-block cascade:** recovering the *only* statement of a non-`cut` block
  (e.g. an `if` body) empties it, so the block soft-fails and backtracks, yielding
  a coarser second diagnostic at the enclosing boundary. Parity still holds (both
  parsers identical); it is a standard panic-mode limitation. Tests avoid it by
  keeping a valid statement in the block. A future refinement could cut-protect
  block bodies so an empty recovered body is accepted.
- **Coarse pin from a committed nonterminal** carries over from SYNERR-2 (e.g.
  `Expected <expr>`); finer messages come from cuts closer to mandatory terminals.
- **SYNERR-5 remainder:** add `recover(…)` annotations to the PASCALLI and BUBAS
  grammars (their parsers already carry the inert scaffold).
- Lives in the dev tree + stable tree (submitted by the idempotence check); merge
  is the developer's call.
