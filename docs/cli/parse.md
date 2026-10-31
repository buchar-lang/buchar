<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bucle parse` — Parse program code using a dynamic or hardcoded parser

Parse one or more source files either with a **dynamic (grammar-driven)** parser or with a **hardcoded (generated C++)** parser. You can also pretty-print the effective lexer spec and (in dynamic mode) the compiled grammar.

---

## Usage

```bash
bucle parse --language <lang> [options] [--] <program_files>...
```

> At least one `<program_file>` is required.

### Common invocations

```bash
# Hardcoded parser (generated C++), parse a Pascalli program and print its AST
bucle parse --language pascalli --mode hardcoded examples/hello.pas

# Dynamic parser, provide grammar + includes, print grammar and AST
bucle parse --language pascalli --mode dynamic \
  --syntax languages/pascalli/grammar/pascalli.bgsyn \
  --print-syntax \
  examples/hello.pas
```

---

## Options

### Selection

* `--language <name>`
  Language to use (folder under `languages/<name>`).
  Languages with a compiled-in hardcoded provider: `pascalli`, `buchar`.
  **Required.**

* `--mode <hardcoded|dynamic>`
  Parser mode. Default: `hardcoded`.

### Dynamic mode only

* `--syntax <file>`
  Path to the `.bgsyn` grammar file. **Required for `--mode=dynamic`.**

* `-I, --include <dir>` (repeatable)
  Extra include directories for the grammar (module resolution).

* `-L, --languages-dir <dir>`
  Root directory where language folders live (used to locate the language manifest
  for dynamic lexer presets). If omitted, defaults to the project layout.

* `--print-syntax`
  Print the compiled syntax rule graph.

* `--print-syntax-code`
  When printing syntax rules, also show inline assembler snippets attached to grammar nodes.

### Output / behavior (both modes)

* `--print-ast`
  Print the AST of each successfully parsed program. Default: `true`.

* `--print-specs`
  Print the effective `LexerSpec` (summary, terminals, delimiters).

* `--print-flattened`
  Flatten `SequenceItemASTNode` chains when printing the AST.

* `--syntax-check`
  Stop after syntax checking; do not build or print the AST.

* `--log-lexer-engine`
  Log lexer engine token processing (for diagnostics).

* `--log-ast-engine`
  Log AST computer/assembler activity (for diagnostics).

* `--reference-output`
  Print output in the form expected by the regression test harness.

* `--trace-snippets <file>`
  Write every grammar snippet the parser runs to `<file>`, one line each and in
  the order they run, before the snippet runs: `<rule> <grammar-file>:<line>:<column>`,
  where the file is the grammar file's name without its directories and the
  position is the grammar element the snippet follows. Each source starts with
  a `-- <source> --` line. Both modes write the same lines for the same grammar
  and source; the frontend parity harness compares them.

* `--verbosity <0..2>`
  Diagnostic verbosity. Default: `0`.

* `--`
  Separator before positional program files when needed.

---

## What happens under the hood

### Hardcoded mode

1. Initializes the selected language control panel (registers AST node factories, pass plan, lowering hooks).
2. Loads the **generated** lexer spec via the language provider.
3. Invokes the **generated** parser:
   `provider->parse_file_with_spec(<path>, root, spec)`
4. Pretty-prints the AST (if `--print-ast`) using names derived from the lexer spec.

### Dynamic mode

1. Parses the `.bgsyn` grammar into a rule graph and builds a **TerminalCatalog** with stable token IDs.
2. Optionally prints the compiled grammar (`--print-syntax`, `--print-syntax-code`).
3. Builds a `LexerSpec` from the catalog and applies **manifest-driven presets** (delimiters, whitespace/comment handling, include paths) if the language manifest is found.
4. Runs the dynamic `CodeParser` over each input file and prints the AST if requested.

---

## Examples

**Hardcoded parser — Pascalli:**

```bash
bucle parse --language pascalli examples/hello.pas
```

**Hardcoded parser — quiet (no AST):**

```bash
bucle parse --language pascalli --print-ast=false examples/hello.pas
```

**Hardcoded parser — print the effective lexer spec:**

```bash
bucle parse --language pascalli --print-specs examples/hello.pas
```

**Dynamic parser — Pascalli grammar:**

```bash
bucle parse --language pascalli --mode dynamic \
  --syntax languages/pascalli/grammar/pascalli.bgsyn \
  --print-syntax \
  examples/hello.pas
```

---

## Exit codes

* `0` — success
* `1` — usage error (e.g., missing `--language` or no input files), or the `--trace-snippets` file cannot be written
* `2` — CLI parsing error or unknown `--mode`/language
* `3` — grammar failed to compile (dynamic mode)
* `4` — at least one program failed to parse (continues with others)

---

## Notes

* In dynamic mode, `-I` controls grammar include resolution; the manifest at `--languages-dir/<lang>/manifest.json` imports lexer presets (delimiters, directive handling, etc.).
* `--print-specs` works in both modes and is useful to verify terminal IDs and delimiter behavior.
* `--syntax-check` stops before AST construction and is faster when only token-level validity is needed.
