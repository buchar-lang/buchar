<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# CLI/BUCLE-LAB-1 - `bulab` parses any grammar

**Commit:** `6d9455ef` (2026-10-30)

The first phase of the `CLI/BUCLE-LAB` campaign, a grammar workbench for the
*For teachers* section of `buchar-lang.org`. Before it, a teacher's own `.bgsyn`
grammar could only be syntax-checked: `ASTNodeFactory::create` refused every
node type no language provider had registered as a compiled class, and with no
manifest the interpreting lexer had no string or comment delimiters at all.
`bulab` now reads a grammar and a source and shows the tree the grammar's
snippets build, with nothing else - no provider, manifest, semantics, lowering
or LLVM. It is 2.6 MB; `bucle.exe` is 98 MB.

The campaign was scheduled in the same branch: the queue entries, the
specification `docs/references/phases/cli-bucle-lab.md`, and the campaign gates
DG-BUCLE-LAB-A (the name), -B (schema-free nodes, schema later) and -C (four
views in four phases).

## Gates

Four gates, all answered by the maintainer; their record is in
`docs/visions.md`, *A grammar is enough to see its tree*.

- **DG-BUCLE-LAB-1-A - the grammar states its own lexer with `#lexer` lines.**
  The maintainer proposed the directive form so that the grammar parser stays
  untouched, and chose that the lines override a manifest everywhere. The lexer
  captures a registered directive's raw line instead of tokenising it; one
  merge function applies the lines in every reader. Rejected: a clause-list
  header (changes the grammar parser), defaults or flags only, a lexer INI, and
  the header only where no manifest exists.
- **DG-BUCLE-LAB-1-B - a *Tool kinds* subsection in `AGENTS.md`** and its two
  mirrors: fused CLI, language cut CLI, grammar workbench.
- **DG-BUCLE-LAB-1-C - subcommands and one view flag**: `check`, `parse
  [--tree text|json] [--flatten] [-o]`, `version`; `bucle parse`'s exit codes;
  JSON `bulab-tree/1`. Surveyed against `antlr4-parse` (flags only) and
  `tree-sitter parse` (one flag per format).
- **DG-BUCLE-LAB-1-D - the shared `version` now, `licence` in LAB-2.** Found
  during the phase: both commands lived in the LLVM-linked engines library and
  their text is a compiler's.

## What changed

| Piece | Where |
| --- | --- |
| Captured directives: a registered `#<name>` keeps its raw line and emits no token; unregistered names stay `TK_DIRECTIVE` | `lexer_engine.hpp/.cpp` (`captureDirective`, `capturedDirectives`) |
| One builtin token-name table, moved from three copies | `token_names.hpp/.cpp` (`builtin_token_id_from_name`) |
| The grammar parser registers `lexer` and exposes the lines; rule parsing unchanged | `syntax_parser.hpp/.cpp` (constructor, `lexerDirectives`) |
| `#lexer` validation and merge over a `generator.lexer.spec` object | `syntax/lexer_directives.hpp/.cpp` (`apply_lexer_directives`) |
| The dynamic presets mapping, moved from `parse_engine`; `compile_engine`'s verbatim copy now calls it | `parser/lexer_presets.hpp/.cpp` (`lexer_presets_from_spec`) |
| The merge applied by every grammar reader | `parse_engine.cpp`, `lex_engine.cpp`, `compile_engine.cpp`, `gen_command.cpp` |
| Schema-free generic AST nodes, registered as an opt-in | `ast/ast_generic_node.hpp/.cpp` (`GenericASTNode`, `GenericNodeSet`) |
| `VersionScope` (`Compiler` default, byte-identical; `Tool`); `version` and build info in the LLVM-free `bucle_cli_version` | `version_command.hpp/.cpp`, `CMakeLists.txt` |
| The tool: grammar session (defaults, `#lexer`, vocabulary walk), tree model, text and JSON views, console output | `src/tools/bulab/` |
| The case runner and fourteen cases | `tests/bulab/` |
| `#lexer` highlighting | `editors/vscode/bucle-grammar-bgsyn/extension/` |

The generic node exists because the kernel looks a field up by its descriptor
before setting it, so a node cannot grow fields on first `SET`. Every generic
type of one grammar therefore shares one descriptor list: the union of the
field names its snippets use, collected by a walk from `<start>`. Each type
gets its own type id, so the factory's id-to-name lookup still names it.

A node's token is the parser's lookahead at `CREATE`, with its position only:
the dynamic parser seeds `CopyLocOnly`. The views therefore show the token's
name and position and print a lexeme only when a node carries one, and the
campaign specification records this for the views that will highlight spans.

On a Windows console `bulab` writes UTF-16 through `WriteConsoleW`, so the
box-drawing tree reads correctly in any console code page without changing
it; a pipe or a file gets UTF-8.

## Coverage

`tests/bulab/run_bulab.py --build <dev|stable>` runs fourteen cases, comparing
exit code, standard output and standard error: a tree in text and JSON;
`check` with the default and a `#lexer` lexer; syntax check only; a source
syntax error; a grammar error; an LL(1) conflict at a `predict!` fork; a
statement list with and without `--flatten`, where one node type's fields are
set in opposite orders; a Pascal-like `#lexer` lexer; an unknown `#lexer` key;
several sources with one failing; and `--tree json` with two sources. Grammars
are CRLF, as a Windows checkout writes them, so the `#lexer` reader's `\r`
handling is exercised.

The manifest override was probed by hand, outside the suites, on a copy of
`languages/pascalli/` whose grammar starts with `#lexer
identifiersCaseSensitive true`. `bucle parse --language pascalli --mode
dynamic --syntax <copy>/grammar/pascalli.bgsyn` refused `PROGRAM`, which the
manifest's case-insensitive lexer accepts; and `bucle gen lexer -L <copy root>
--language pascalli`, with the copy's `outRoot` moved to scratch, emitted a
lexer differing from the real one only in its file banner and
`identifiersCaseSensitive = true`.

## Files changed

- `AGENTS.md`, `CLAUDE.md`, `GEMINI.md` - *Tool kinds*.
- `CMakeLists.txt` - new sources in `ast_core`, `syntax`, `parser`; their
  `third_party` include; `bucle_cli_version`; the `bulab` target.
- `include/bucle/cli/cmd/version_command.hpp`, `src/cli/cmd/version_command.cpp`.
- `include/bucle/compiler/frontend/lexer/lexer_engine.hpp`,
  `src/compiler/frontend/lexer/lexer_engine.cpp`,
  `include/bucle/compiler/frontend/lexer/token_names.hpp`,
  `src/compiler/frontend/lexer/token_names.cpp`.
- `include/bucle/compiler/frontend/syntax/syntax_parser.hpp`,
  `src/compiler/frontend/syntax/syntax_parser.cpp`; new
  `syntax/lexer_directives.hpp/.cpp`.
- New `parser/lexer_presets.hpp/.cpp`, `ast/ast_generic_node.hpp/.cpp`.
- `src/cli/cmd/parse_engine.cpp`, `lex_engine.cpp`, `compile_engine.cpp`,
  `src/tools/bucle/commands/gen_command.cpp`.
- New `src/tools/bulab/` (`cli/main.cpp`, `cli/args.hpp`,
  `commands/check_command.*`, `commands/parse_command.*`, `lab/console.*`,
  `lab/grammar_session.*`, `lab/tree_model.*`, `lab/tree_render.*`).
- New `tests/bulab/run_bulab.py` and `tests/bulab/cases/` (14 cases).
- `editors/vscode/bucle-grammar-bgsyn/extension/syntaxes/bucle-grammar.tmLanguage.json`,
  its `README.md`.
- New `docs/cli/bulab.md`; `docs/cli/readme.md`,
  `docs/howto/write_a_language_grammar.md`, `docs/concepts/lexer_engine.md`,
  `docs/references/development/engineering_constraints.md`,
  `agent_session_bootstrap_router.md`, `python_tooling_reference.md`,
  `python_tooling_at_situations.md`.
- `docs/visions.md`, `docs/todo.md`, new
  `docs/references/phases/cli-bucle-lab.md`, this log.

## Generated files regenerated

`bucle gen --language buchar|pascalli|bubas` into `out/generated/` before the
first Dev build, and again by `test.py idempotence` with the new generator. No
grammar carries a `#lexer` line, so nothing generated changed and nothing was
submitted.

## Validated

- Dev and Stable configured and built. The presets silence warnings
  (`BUCLE_SILENCE_WARNINGS=ON`), so the logs' absence of warnings proves little.
- `tests/bulab/run_bulab.py`: 14 of 14 on Dev and on Stable, twice on Dev
  without `--write-missing`.
- `test.py idempotence --build dev`: BUCHAR 66, PASCALLI 76, BUBAS 51 indexed
  files equal to the Stable tree.
- `test.py run ... --strategy parity --jobs auto --build dev`: PASCALLI
  frontend 80 and compile 272, BUBAS frontend 30 and compile 147, BUCHAR
  frontend 201 and compile 1812; no failure.
- `bucle version` and `bucle version --help` byte-identical to the
  pre-phase Stable binary apart from build and commit.
- The console path, by the maintainer: `bulab parse` on the calc case in a
  PowerShell console printed the box-drawn tree correctly through
  `WriteConsoleW`; every automated check runs through pipes.
- `tests/editors/check_buchar_syntax.py --build dev`, `test_editor_packages.py`,
  `validate_agent_docs.py`, `check_license_headers.py`, `git diff --check`.

## Remaining risk

- **The extension version was not bumped.** `bucle-grammar-bgsyn` stays 0.3.0
  with new highlighting; `docs/editors/vscode.md` names that version's `.vsix`.
- **The lexer-spec readers still map one JSON shape four times**, and disagree
  on an absent `handleDirectives`. Queued in `docs/todo.md` with its code to be
  assigned; every shipped manifest states the key.
- **`bulab` is not distributed and has no `licence` command** - both are
  `CLI/BUCLE-LAB-2`.
- **The cases are named, not numbered.** The suite is new; renumbering is the
  maintainer's call.
