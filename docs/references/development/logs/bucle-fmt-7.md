<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/FMT-7 - a comment before a closing keyword stays before it

**Commit:** `a7c8c19b` (2026-11-02)

Found by `BUCLE/FMT-6`: `fmt` places a comment before the next node whose own
token follows it, and a closing keyword is no node. The queued entry named
three PASCALLI positions; probes found the family wider, in two languages.

## Outcome

A comment written before `end` (block, `case`, `record`, unit), `until`,
`else`, `otherwise`, `interface`, `implementation`, `initialization`,
`finalization`, or a PASCALLI case item now stays before it, and in BUCHAR one
before any `::`, before `else`, or before a `match` arm. BUCHAR `if` and `while`
no longer lift a comment from the end of their body above themselves. A comment
before a closer keeps the body's indentation. BUBAS needed nothing: every line
carries its own number token.

## Decisions

- **DG-FMT-7-A - where a closing keyword's position lives.** Resolved for a
  closing location on `BaseASTNode`, set by a new assembler instruction
  `ENDTOKEN<Reg>`; the option analysis is in `docs/visions.md`. It is no field,
  so the AST contract, AST dumps and every pass are untouched, and the
  generated parser executes the same instruction list as the interpreting one.
- **Scope: PASCALLI and BUCHAR together**, at the maintainer's choice at the
  gate, rather than PASCALLI with BUCHAR queued.
- **Two fmt opcodes.** `emit_comments_before_end` places the comments before
  the node's closer, or before a named child's for a construct with more than
  one body (BUCHAR `if` and its `else` arm, a `match` and its `else` arm,
  PASCALLI `case` and its items, `repeat` and its body). It keeps the line state
  it found, so a hook with nothing pending emits exactly what it did before; no
  existing fmt golden moved. `emit_comments_before_child` places a node's
  comments from a child's token where the node's own token trails its body:
  the PASCALLI case item from `SELECTORS`, BUCHAR `if` and `while` from `COND`.
  Those nodes keep their tokens.
- **A closer is recorded only on the node the keyword belongs to.** A PASCALLI
  `if` records `else` and nothing when it has none, because the token after its
  branch closes an enclosing construct; recording it there would pull that
  construct's comment into the branch.
- **PASCALLI's unit sections take their keyword as their token.**
  `interface` and `implementation` were in no node; `InterfaceSectionASTNode`
  carried `implementation` and `ImplementationSectionASTNode` the token after
  its declarations. With `PUSHTOKEN` at the keyword they now carry their own,
  and so do the `initialization` and `finalization` blocks. That is the only
  golden this phase moved outside the new cases.

## What was found on the way

- `buchar fmt` deletes every `case type T name:` arm, header and body:
  `buchar_fmt.json` has no `TypeCaseItemASTNode` hook, and an unhooked node
  prints nothing. It predates this phase; queued in `docs/todo.md`.

## What changed

- Core: `BaseASTNode` closing location (`ast_kernel`); `ENDTOKENA`..`ENDTOKEND`
  in the assembler IR, compiler, executor, `ASTComputer::endToken` and the
  parser-rule generator; the two fmt opcodes in the vocabulary, package loader,
  validator, `FmtContext::emit_comments_before_end` and `emit_fmt_package`.
- Grammars: PASCALLI compound, `if`/`else`, `case`, `repeat`, `record` and unit;
  BUCHAR's fifteen `::` sites, the `if` then-body and `match` arms (an empty arm
  too). The fmt packages of both languages use the opcodes.
- Regenerated all three languages and submitted PASCALLI and BUCHAR: of the
  indexed products, only the parser rule files of the edited grammar modules and
  the two formatters changed; BUBAS's products did not move.
- Goldens: `unit_lifecycle` and `unit_declaration_extended` (PASCALLI
  frontend), six lines of section token kinds. New fmt cases
  `tests/pascalli/fmt/closers.pas`, `tests/pascalli/fmt/unit_closers.pas` and
  `tests/buchar/fmt/closers.bu`.
- Docs: the instruction set (v0.5), the AST computer API, formatter rule R8 and
  its opcode table, DG-FMT-7-A in `docs/visions.md`; `ENDTOKEN` highlighting in
  the `.bgsyn` VS Code extension.

## Validation

- Dev built, generated, built again; Stable built after the submit; no
  warnings. `test.py idempotence --build dev`: all three languages idempotent.
- `tests/<lang>/fmt/run_fmt.py` under `BUCLE_BUILD=dev` and `stable`: PASCALLI
  6, BUBAS 5, BUCHAR 10 (`bucle` and `buchar` each over five sources), all
  passing, the 17 earlier cases unchanged. Each new case reformats to itself,
  reparses, and prints the same from the cut and the fused CLI.
- `--strategy parity --build dev`: PASCALLI frontend 80, PASCALLI compile 272,
  BUBAS frontend 30, BUBAS compile 147, BUCHAR frontend 201, BUCHAR compile
  1812, all passing. PASCALLI frontend failed exactly the two unit cases
  predicted before the run, and each golden moved only in its section lines.
- `run_bulab.py` 40 cases and `check_starters.py` 5 starters on Dev and Stable;
  `check_bgsyn_extension.py` 31 checks; `test_editor_packages` 10;
  `check_license_headers.py`, `validate_agent_docs.py`, `git diff --check`.

## Remaining risk

- A comment between two constructs keeps its tokens but not always its column:
  one before a BUCHAR arm's `case` that follows a non-empty arm is indented
  with that arm's body, because both stand before the same closer.
- A comment before `initialization` or `finalization` gains a blank line after
  it: the guarded block opens with its own newline.
- A comment between `initialization` and its `begin` lands inside the block.
