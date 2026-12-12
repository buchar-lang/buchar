<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/SYNERR-6 - a keyword where a name belongs is reported as a keyword

**Commit:** `e10cdaa1` (2026-10-15)

A keyword written where only a name can stand is now reported at the word as
`'at' is a keyword and cannot be used as a name.`, in place of the rule the
parser was matching and the raw `got token: id=2080` line. Core and
language-neutral: it fires in BUCHAR (`let at`, `var record`, `def show`,
`for unit`, a record field `unit`), PASCALLI (`procedure end`) and BUBAS
(`LET PRINT`), with byte-identical output from the dynamic and the generated
parser. Found by `DOCS/WEB-12`.

## When the message fires

Both parsers accumulate, per keyword token, what the grammar wanted there: on
every terminal mismatch, and for every FIRST token of a `predict` fork that
matched no branch. The message replaces a failure reported at that token when
an identifier was wanted and nothing else word-like was:

- **a wanted literal** (`<number>`, `<string>`, `<char>`) means a value could
  stand there, so a keyword there is a missing operand, not a misused name -
  BUBAS `IF THEN`, PASCALLI `P( end`, BUCHAR `x = else` (t1316);
- **a wanted keyword** means a statement, expression or type could start there -
  PASCALLI `repeat until` with an empty body, BUCHAR `let typed: expr`.

An optional element resolved to empty at the token clears what was wanted
before it, so `for [ref] unit` is a pure name position. The first draft, which
fired on any wanted identifier, misreported five existing goldens this way;
the rule above fires on exactly one existing golden, `ai172_log`
(`@log[type="trace"]`), a real misuse.

`LexerEngine::isKeywordId` is new, so both parsers classify a wanted terminal
from the lexer spec. Message, accumulation and reset sit in
`code_parser.cpp` and the scaffold templates
(`scaffold_class.tpl`, `scaffold_methods.tpl`); the predict and epsilon sites
in the generated rule bodies come from `emit_parser_rules.cpp`.

## DG-SYNERR-6-A - a rule that consumed input cannot hand over

At BUCHAR's top level, `def show(`, `let show` and `var if` placed the error
after the keyword: the failed declaration had consumed its first token, and the
next `<top_decl>` alternative read `show`/`if` as a statement of its own. The
maintainer chose the engine fix over grammar commits at the name (record in
`docs/visions.md`, *A rule that consumed input cannot hand over*): a
nonterminal that fails after the token position moved no longer tries a
sibling; committed, it pins; otherwise it fails hard, so a `recover`
resynchronises. Identical in both parsers.

It rejected no program any of the six suites accepts. It moved 50
expected-error goldens: BUCHAR 16, BUBAS 28, PASCALLI compile 1 and frontend 5,
plus one new `expected.got.txt` for `missing_semicolon_after_var_item`, whose
error now names a token. Almost all moved from an outermost
`Expected <program_body>`/`<program>`/`<unit_sequence>` to the construct that
failed. `t174`, `t178` and `t179` lost the semantic `unterminated 'using SI:'
block - missing closing '.'`: the parser used to accept the unclosed block and
leave a body-less node for `block_integrity_pass.cpp`; it now reports
`Expected '::', got <end of file>. While matching rule: using_decl`, like the
`initialization`, `finalization`, `def` and record cases already did.

Two old parity differences surfaced once errors stopped bubbling to the
outermost rule (eight BUBAS cases differed between modes), and were aligned on
the generated parser, which every golden was captured from: the dynamic
`farther()` keeps the older mismatch at an equal position and depth, and the
emitter describes the `nl` terminal as `<newline>`.

## Cases

BUCHAR `t1311`-`t1316` (let in a block, top-level `def show`, top-level
`var if`, `for unit`, record field `unit`, and the value-position control),
BUBAS `t124_keyword_as_let_name`, PASCALLI
`frontend/errors/synerr_keyword_as_procedure_name`. The guide case
`guide_source_unit_assign_bad` carries its message in a comment; updated, and
the BUCHAR AI guide re-rendered.

## Generated files regenerated

`bucle gen` and `bucle submit --what all` for BUCHAR, PASCALLI and BUBAS: the
parser products of all three (scaffold and rule bodies) changed; nothing else.

## Validated

- Dev and Stable release presets build without warnings.
- `test.py run <lang> <compile|frontend> --strategy parity`, all six suites,
  on both trees: BUCHAR compile 1460, BUCHAR frontend 201, PASCALLI compile
  272, PASCALLI frontend 80, BUBAS compile 147, BUBAS frontend 30 - every case
  passed, hardcoded and dynamic.
- `test.py idempotence` for BUCHAR, PASCALLI and BUBAS: OK.
- `render_snippet_docs.py --check` and `validate_agent_docs.py`: OK;
  `git diff --check`: clean.

## Remaining risk

- **Not covered:** a parameter named by a keyword (`def f(record: int)`)
  still reads `Expected ')'` - `ref`/`own` share its fork, and core cannot tell
  a modifier keyword from a statement keyword. A keyword used as a value
  (`print(at)`) keeps the ordinary message by design. Recorded in
  `BUCLE/SYNERR-7`, with the bare tuple swap `low, high = high, low;`, which
  the entry also named: the engine change placed it (`Expected ';', got ','`
  at the top level, `Expected '::'` inside a block), but the parentheses hint
  needs a gate.
- `block_integrity_pass.cpp`'s unterminated-block checks are now unreachable
  from the suites; left in place, not removed by this phase.
- `docs/references/development/logs/bucle-diag-code-1.md`: its `pending`
  marker was repaired by `sync_log_metadata.py` to `94878de7`, because the
  validator fails fast on it before checking anything else.
- The phase entry proposed `cannot name a binding`; the message says
  `cannot be used as a name`, which also reads right for a function or field.
