# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Planned

---

### BUBAS — ZX Spectrum-flavoured Tiny BASIC

Language proving ground for BUCLE line-oriented / newline-significant lexing
and a BASIC-style interpreter runtime. Phases below must be completed in order.

---

#### BUBAS-1 — Grammar completeness and correctness *(grammar rewrite complete — validate with bucle parse)*

**Prerequisite scan complete. Findings recorded here.**

**Root file (`bubas.gbsyn`) — three structural defects:**
- Extension is `.gbsyn` (should be `.bgsyn`); must rename or correct.
- Still includes PASCALLI module paths (`modules/pascalli_*.bgsyn`) — all must be
  replaced with `modules/bubas_*.bgsyn`.
- `<start>` references `<program_sequence>` which is never defined; the actual
  top-level rule in `bubas_statements.bgsyn` is `<program>` / `<program_block>`.
  Either rename `<start>` or rename the statements rule.

**Missing rules (referenced but defined nowhere):**
1. `<identifier>` — used everywhere; no BUBAS definition exists (no `bubas_values.bgsyn`).
2. `<line_number>` — used in `<program_line>`, `<goto_statement>`, `<gosub_statement>`.
3. `<print_sequence>` — used in `<print_statement>`; ZX-BASIC PRINT separators
   (`;` suppresses newline, `,` advances to next tab zone) must be decided — **DECISION GATE**.
4. `<step_value_controller>` (grammar has typo `controler`) — optional `STEP` clause:
   `'STEP' <numeric_expression> , empty` — assembler wires `STEP` child of
   `ForStatementASTNode` when present; empty branch: no action, STEP child
   stays null; interpreter treats null STEP as 1.0.
5. `<parameter_list>` — used in `<def_fn_statement>` — **DECISION GATE** (see below).
6. `<numeric_expression_list>` — used in `<dim_statement>`.
7. `<string_fn_call>` — used in `<string_factor>` — **DECISION GATE** (see below).

**Grammar bugs that need fixing:**
- `<if_statement>` — rule body ends after `'then' <statement_sequence>` with no `;`
  terminator; parser will fail to close the rule.
- `<unary_expression>` — third alternative (plain `<power_expression>`) has an
  assembler snippet that wraps it in an unnecessary `UnaryOperatorASTNode` with
  `oper='not'`; must be the plain pass-through alternative with no action.
- `<or_expression>`, `<and_expression>`, `<relational_expression>`,
  `<additive_expression>`, `<multiplicative_expression>`, `<power_expression>` —
  all use the same wrong binary-operator assembler pattern: the snippet tries to
  `POP RB` as an already-created operator node, but no CREATE precedes it.
  The correct pattern (as in PASCALLI) creates the operator node inside
  `<relational_operator>` / `<additive_operator>` / `<multiplicative_operator>`
  and then pops lhs + operator + rhs. The outer expression rules should follow
  the same POP RA / POP RB / POP RC / wire pattern.
- `<numeric_function_call>` — `<numeric_unary_function>` pushes a
  `NumericUnaryFunctionASTNode`, but the outer snippet then CREATEs a separate
  `UnaryOperatorASTNode` and abandons the function node on the stack. Fix:
  pop the function node and set its ARG field instead.
- `<string_factor>` identifier alternative — creates `StringASTNode` and sets
  `text=@` (string token), but should create `IdentifierASTNode` and set
  `identifier=$`.
- `<string_expression>` concatenation (`+`) — same wrong binary pop pattern
  as numeric expressions (no CREATE for the `+` operator node).
- `<string_function_argument>` — same identifier/string mix-up as `<string_factor>`.

**Decisions recorded (all gates closed):**

D1 — **`<print_sequence>`**: full ZX-BASIC separators — `;` (suppress newline) and
`,` (advance to next tab zone) — but **not** `AT` or `TAB` modifiers (console
application constraint). Print items are expressions; separator tokens are part of
the print sequence AST.

D2 — **`<parameter_list>`**: zero-or-more parameters (multi-parameter style confirmed
from ZX BASIC original documentation). Grammar: `<identifier> [',' <identifier>]*`
with an empty alternative for zero-parameter functions.

D3 — **`<string_fn_call>`**: user-defined string functions supported via `FN$`
notation alongside built-ins (`CHR$`, `STR$`, `VAL$`).

D4 — **`<line_number>`**: dedicated `LineNumberASTNode` (fields: `value` scalar int,
source location). More practical for the interpreter jump table and diagnostics.

D5 — **string variable `$` suffix**: no lexer change; handled loosely in the
semantic pass. Lexer emits all names as `TK_IDENTIFIER`; semantic analysis
distinguishes string variables by the trailing `$` in the identifier string.

---

#### BUBAS-2 — AST node system revision *(JSON rewrite complete — run bucle gen ast, then bucle gen + submit)*

Depends on: BUBAS-1 decisions closed and grammar corrected.

**Reorganisation required:**
- The current `bubas_ast.json` has a single flat batch list that mixes all nodes.
  User requirement: one batch per grammar source file, producing matching
  `.hpp`/`.cpp` pairs:
  - `bubas_arithmetics` → `bubas_arithmetics.hpp` / `bubas_arithmetics.cpp`
  - `bubas_statements` → `bubas_statements.hpp` / `bubas_statements.cpp`
  - `bubas_strings` → `bubas_strings.hpp` / `bubas_strings.cpp`
  - A fourth `bubas_values` batch for shared leaf nodes
    (`IdentifierASTNode`, `NumberASTNode`, `StringASTNode`, `ArrayAccessASTNode`,
    `RandomNumberASTNode`).

**Nodes to add (currently missing from JSON, used in grammar):**
- `PrintStatementASTNode` — fields: `SEQUENCE` (child)
- `InputStatementASTNode` — fields: `TARGET` (child)
- `NextStatementASTNode` — fields: `VARIABLE` (child)
- `ReturnStatementASTNode` — no fields beyond source location
- `StopStatementASTNode` — no fields
- `FunctionDeclarationASTNode` — fields: `NAME`, `PARAMETERS`, `BODY` (children)
- `DimStatementASTNode` — fields: `IDENT`, `DIMENSIONS` (children)
- `ProgramLineASTNode` — fields: `LINE_NUMBER`, `STATEMENTS` (children); models one
  numbered BASIC line including its statement sequence.
- `AssignmentASTNode` — the grammar creates this name; JSON currently has
  `AssignmentStatementASTNode` (mismatch).

**Nodes to fix (field name mismatches between JSON and grammar):**
- `GotoStatementASTNode`: JSON has `LINE`, grammar uses `TARGET`.
- `GosubStatementASTNode`: JSON has `LINE`, grammar uses `TARGET`.
- `ForStatementASTNode`: JSON has `FROM`, `TO`, `STEP_VALUE`, `BODY`;
  grammar uses `INITIALIZATION`, `CONDITION` (for TO), and a `STEP` child;
  the `BODY` field does not appear in grammar at all (FOR has no body node
  in a line-oriented BASIC — the body is the lines between FOR and NEXT).

**Nodes to remove or defer (PASCALLI remnants, unused in grammar):**
- `TernaryOperatorASTNode` — not referenced anywhere in BUBAS grammar.
- `ProgramDeclarationASTNode` — grammar does not build this node.
- `ParamDeclarationItemASTNode`, `ParamDeclarationBlockASTNode` — PASCALLI-style;
  replace when DEF FN parameter design is decided (D2).
- `CompoundStatementASTNode` — not used; BUBAS uses `SequenceItemASTNode` chain.

**Run `bucle gen` after JSON is finalized** to regenerate AST headers, sources,
and the visitor interface.

---

#### BUBAS-3 — AST Assembler snippet revision *(complete — all snippets correct; see notes)*

Depends on: BUBAS-2 complete and generated AST in place.

Fix the following classes of assembler errors identified in BUBAS-1:

- **Binary operator pattern** (all expression levels): adopt the PASCALLI pattern
  where the operator node is created inside the operator rule and the expression
  rule pops `RA=rhs / RB=op / RC=lhs`, wires them, and pushes `RB`.
- **`<numeric_function_call>`**: pop the pushed `NumericUnaryFunctionASTNode` from
  `<numeric_unary_function>`, set its `ARG` field, push it back.
- **`<unary_expression>`** pass-through alternative: remove the spurious
  `CREATE + PUSH` action; leave it as the bare nonterminal reference.
- **`<string_expression>` concatenation**: same operator pattern fix as numeric.
- **`<string_factor>` / `<string_function_argument>`** identifier cases: replace
  `StringASTNode` / `@` with `IdentifierASTNode` / `$`.
- **`<let_statement>`**: field names must match revised `AssignmentASTNode`
  (`TARGET`, `VALUE` already correct in grammar; verify JSON matches).
- **`<for_statement>`**: align field names (`INITIALIZATION`, `TO`, `STEP`) with
  whatever is decided in BUBAS-2 for `ForStatementASTNode`.
- **`<print_statement>`**: implement once `<print_sequence>` is decided (D1).
- **`<def_fn_statement>`**: implement once parameter design is decided (D2).

After all snippets pass, validate with `bucle parse --language bubas` on a small
set of hand-written `.bas` test files before moving to semantic phases.

---

### Semantic generation

* Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

---

### Pascalli language completeness

Roadmap phases L1–L8 in dependency order.
Each phase touches the same four layers: grammar → AST → semantic passes → lowering.

---

#### L1 — Mutable strings and ARC *(complete — see `done.md`)*

---

#### L3 — Pointer types *(complete — see `done.md`)*

---

#### L4 — Enumeration types + ordinal integer subtypes + char *(complete — see `done.md`)*

---

#### L5 — Subrange types *(complete — see `done.md`)*

---

#### L6 — Procedure variables and forward declarations *(complete — see `done.md`)*

---

#### L7 — Set types *(complete — see `done.md`)*

---

#### L9 — Unit imports via `uses` clause (Option 2 / Stage 1) *(complete — see `done.md`)*

---

#### L9b — Unit imports, Stage 2: `unit`/`interface`/`implementation`/`initialization`/`finalization` *(complete — see `done.md`)*

---

#### L8 — Nested procedures and static links (optional, last)

Hardest phase; conflicts with the performance goal due to added indirection.
Implement only if real use cases require it.

* Nested procedure declarations inside a procedure body.
* Static link (parent frame pointer) passed as hidden first argument.
* Access to enclosing scope variables through the static link.
* Changes calling convention; requires the scope chain to carry frame addresses.

---

### BUCLE infrastructure phases

---

#### B4 — Newline-significant lexer mode and BGSYN `nl` keyword *(complete — see `done.md`)*

---

#### B0 — ARC framework (BUCLE shared infrastructure) *(complete — see `done.md`)*

---

#### B1 — Runtime ownership decision

Decide whether the BUCLE/PASCALLI runtime stays LLVM-materialized (current model,
implemented via `llvm_runtime.cpp`) or is externalized as a separately compiled
and linked library. Decision must account for PASCALLI distribution and the
longer-term BUCHAR deployment model.

---

#### B2 — Generator scaffold: extend `bucle gen init` to full language skeleton *(complete — see `done.md`)*

---

#### B3 — CLI tool scaffold (`bucle gen tools`) *(complete — see `done.md`)*

---

### BUCHAR preparation

* ARC framework (B0) is the primary shared infrastructure step toward BUCHAR.
  BUCHAR object types will register with `bucle_arc_register_type` the same way
  Pascalli strings do in L1b.
* Identify which Pascalli semantic/lowering helpers are genuinely language-agnostic
  and can be promoted to shared BUCLE infrastructure.
* Design a clearer long-term runtime ABI naming and ownership strategy (see B1).

---

## Notes

* PASCALLI remains the active proving ground; work done here should prepare
  reusable infrastructure for BUCHAR.
* Final fixes must remain in canonical sources, not only in generated outputs.
* The `run_sem.py` harness is the gating validation path for any lowering change.
* Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
* Correct sem harness: `python tests/harness/python/run_sem.py`
* Correct test cases root: `tests/pascalli/sem/`
* Open question: `src/cli/` eventual home — stays at `src/cli/` for now; revisit
  if a second tool is added.
