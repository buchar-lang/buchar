<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bglab` starter grammars

Grammars a teacher can hand out and a student can change, for `bglab`, the
grammar lab. The guide that walks through them is
[Learn grammars with `bglab`](../../docs/howto/learn_grammars_with_bglab.md).

Each directory holds one or more grammars (`<g>.bg`), one program
(`input.txt`), and `results/`, which keeps what `bglab` makes of them, run in
that directory:

- `results/<g>.check.txt` - `bglab check <g>.bg`;
- `results/<g>.sets.txt` - `bglab check <g>.bg --sets`;
- `results/<g>.parse.txt` - `bglab parse <g>.bg input.txt`, standard output
  then standard error;
- `results/<g>.flat.txt` - the same with `--flatten`, where that changes it;
- `results/<g>.<s>.ast.txt` - `bglab parse <g>.bg input.txt --ast <s>.json`,
  for each schema `<s>.json` the starter holds;
- `results/<g>.svg` and `results/<g>.html` - `--tree svg` and `--tree html`
  with `--flatten`, when the grammar builds a tree and the program parses.

Each grammar names its program in a `// bglab-sample: input.txt` comment, so
the `.bg` extension's *Show Parse Tree* in VS Code parses it without asking.

Everything under `results/` is licensed CC-BY-4.0, so a tree picture may be
reused with attribution; each SVG and HTML file carries the two SPDX tags
itself. The grammars and programs are Apache-2.0 WITH LLVM-exception, as
COPYRIGHT states.

`python tests/bglab/check_starters.py --build <dev|stable>` compares
`results/` with what the current `bglab` draws, and `--write` regenerates it.

| Starter | Shows |
| --- | --- |
| `01_arithmetic` | precedence and associativity: `+ - * /`, a unary minus, brackets |
| `02_statements` | a program as a list of statements |
| `03_json` | a JSON subset: objects, arrays, strings, numbers, `true`, `false`, `null` |
| `04_left_factoring` | an LL(1) conflict refused by `predict!`, and its left-factored repair |
| `05_syntax_only` | a recursive turtle language with no assembler: syntax only |
| `06_dangling_else` | the conflict FOLLOW sets find and FIRST sets miss |
| `07_own_lexer` | a Pascal-like program read by a lexer the grammar states |
| `08_tree_contract` | a schema the tree meets, and one it breaks |
| `09_identifier_or_call` | a name, an assignment or a call, told apart from one token |
| `10_tiny_imperative` | a small whole language: variables, loops, conditions |

Each starter has a page of its own in the bglab documentation,
`docs/bglab/starters/<starter>.md`, rendered from a master under
`docs/bglab/authoring/starters/`.
