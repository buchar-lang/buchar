<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/SYNERR-2 - Parser cut/commit engine (localized syntax errors)

**Commit:** `eff61475` (2026-06-18)

**Summary:**

Implemented the PEG-style `cut` (commit) mechanism in the BUCLE parser engine,
per the SYNERR-0 locked design. Once a rule passes a `cut`, a subsequent mismatch
with no local alternative pins a sticky, localized diagnostic at the offending
token and hard-fails (`-1`) instead of backtracking — fixing the wrong-line
(Mode 2) and silent-truncation (Mode 1) behaviours for the annotated rules. Both
the generated (hardcoded) parser and the dynamic `CodeParser` honour it
identically, because cut is defined on the shared `syntax::TNode` grammar model
(the parity fixpoint identified in SYNERR-0).

- **BGSYN front-end:** new `cut` keyword factor (parallel to `empty`/`nl`),
  tokenized as `TK_CUT_KW`, parsed into a sentinel `TNode` (`TK_CUT`,
  epsilon-like: matches nothing, consumes no input). `isCut()` predicate;
  `isTerminal()` excludes `TK_CUT`.
  - `include/bucle/compiler/frontend/syntax/syntax_specs.hpp`,
    `src/compiler/frontend/syntax/syntax_specs.cpp`,
    `include/bucle/compiler/frontend/syntax/syntax_kernel.hpp`,
    `src/compiler/frontend/syntax/syntax_kernel.cpp`,
    `src/compiler/frontend/syntax/syntax_parser.cpp`.
- **Parser IR:** `IRNode::Kind::Cut`; `build_ir` maps a `TK_CUT` node to it.
  - `include/bucle/gen/parser_ir.hpp`, `src/gen/parser_ir.cpp`,
    `src/gen/parser_ir_dump.cpp`.
- **Generated emitter:** kind code `3` for Cut; generated `parse_<rule>()` gets a
  per-invocation `bool committed`, a `case 3` that sets it, and committed-aware
  failure paths — terminal/nonterminal mismatch with no `alt` calls
  `pinMismatch(...)` and returns `-1` when committed (else unchanged). Crucially,
  `committed` does NOT alter local `alt`-taking, so post-cut optionals/alternations
  still work; it only converts the "no local alternative left" outcome from a
  backtrackable `0` into a pinned `-1`.
  - `src/gen/emit_parser_rules.cpp`.
- **Scaffold:** `PendingError.sticky`; `fartherThanBest` never overwrites a sticky
  pin; new `pinMismatch()` sets the error unconditionally at the current token and
  marks it sticky.
  - `src/gen/templates/parser/scaffold_class.tpl`,
    `src/gen/templates/parser/scaffold_methods.tpl`.
- **Dynamic `CodeParser`:** mirrors all of the above on the shared `TNode` walk —
  `committed` local, `isCut()` branch, sticky `farther()` guard, and a
  committed-no-alt sticky pin + hard-fail. Identical accept/reject and identical
  diagnostics to the generated parser.
  - `include/bucle/compiler/frontend/parser/code_parser.hpp`,
    `src/compiler/frontend/parser/code_parser.cpp`.
- **BUCHAR grammar annotations:** `cut` placed after the committing token in the
  typed and `:=` `let` forks, the typed and `:=` `var` forks, and the value-return
  form. Regenerated the BUCHAR frontend (dev tree).
  - `languages/buchar/grammar/modules/buchar_declarations.bgsyn`,
    `languages/buchar/grammar/modules/buchar_statements.bgsyn`.

**Generated files regenerated:** Yes — BUCHAR parser (`bucle gen --language buchar`,
dev tree). PASCALLI/BUBAS not regenerated (no `cut` in their grammars; their
pre-cut generated parsers remain self-consistent and behaviourally identical —
SYNERR-5 will regenerate them).

**Validated:**
- `python tests/buchar/harness/run_compile.py` — 180/180 OK (177 prior + 3 new),
  dynamic == hardcoded for every case.
- `python tests/harness/python/run_sem.py` (PASCALLI) — OK; the shared `CodeParser`
  change is inert for no-`cut` grammars.
- New error tests (hardcoded == dynamic, both verified): `t195_cut_let_typed_missing_semi`,
  `t196_cut_var_inferred_missing_semi`, `t197_cut_return_missing_semi`. Example:
  a missing `;` on `let k: … = 10` now reports `Expected ';', got 'print'` at the
  exact token, instead of the old "unknown dimension 'newton'" cascade.

**Remaining risk / follow-up:**
- The regenerated parser lives in the dev tree only; `bucle submit --language buchar`
  is needed for stable-preset consistency (developer-controlled).
- A committed nonterminal failure reports `expected <rulename>` (e.g.
  `<var_type_init_opt>`) rather than a concrete token — localized but coarse; finer
  messages come from placing cuts closer to mandatory terminals.
- The postfix/bare-expression-statement missing-`;` (`print(k)` with no committing
  prefix) is intentionally deferred to SYNERR-1's separator restructure, which now
  has the commit-after-content machinery it needs.
- PASCALLI/BUBAS parser regeneration + `check_regen_idempotence.py` are SYNERR-5.

---
