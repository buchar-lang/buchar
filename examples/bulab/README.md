<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bulab` starter grammars

Grammars a teacher can hand out and a student can change, for `bulab`, the
grammar lab. The guide that walks through them is
[Learn grammars with `bulab`](../../docs/howto/learn_grammars_with_bulab.md).

Each directory holds one or more grammars (`<g>.bgsyn`), one program
(`input.txt`), and `results/`, which keeps what `bulab` makes of them, run in
that directory:

- `results/<g>.check.txt` - `bulab check <g>.bgsyn`;
- `results/<g>.parse.txt` - `bulab parse <g>.bgsyn input.txt`, standard output
  then standard error;
- `results/<g>.flat.txt` - the same with `--flatten`, where that changes it;
- `results/<g>.svg` and `results/<g>.html` - `--tree svg` and `--tree html`
  with `--flatten`, when the grammar builds a tree and the program parses.

Each grammar names its program in a `// bulab-sample: input.txt` comment, so
the `.bgsyn` extension's *Show Parse Tree* in VS Code parses it without asking.

Everything under `results/` is licensed CC-BY-4.0, so a tree picture may be
reused with attribution; each SVG and HTML file carries the two SPDX tags
itself. The grammars and programs are Apache-2.0 WITH LLVM-exception, as
COPYRIGHT states.

`python tests/bulab/check_starters.py --build <dev|stable>` compares
`results/` with what the current `bulab` draws, and `--write` regenerates it.

| Starter | Shows |
| --- | --- |
| `01_arithmetic` | precedence and associativity: `+ - * /`, a unary minus, brackets |
| `02_statements` | a program as a list of statements |
| `03_json` | a JSON subset: objects, arrays, strings, numbers, `true`, `false`, `null` |
| `04_left_factoring` | an LL(1) conflict refused by `predict!`, and its left-factored repair |
| `05_syntax_only` | a recursive turtle language with no assembler: syntax only |
