# `buchardk parse` — Parse program code by a given grammar rules

Parse code files using a grammar-driven (dynamic) parser, with options to print the compiled grammar and resulting ASTs, or to run in a “syntax-only” validation mode.

> **Status**
>
> * **Dynamic mode** (grammar-driven): ✅ implemented
> * **Hardcoded mode** (built-in parser): 🚧 planned (CLI flag exists; not implemented)

---

## Usage

```bash
buchardk parse [options] [--] <program_files>...
```

### Most common

```bash
# Parse one or more program files using a grammar
buchardk parse -m dynamic -s path/to/grammar.syn path/to/code1.prg path/to/code2.prg

# Validate grammar only (don’t parse any code files)
buchardk parse -m dynamic -s path/to/grammar.syn --syntax-only --print-syntax
```

---

## Arguments & Options

### Core

* `-m, --mode <dynamic|hardcoded>`

  * Parser mode. Default: `dynamic`.
  * `hardcoded` is not yet implemented (invoking it returns an error).

* `-s, --syntax <file>`

  * Path to the grammar file (required when `--mode=dynamic`).

* `<program_files>...` (positional)

  * One or more code files to parse. Optional when using `--syntax-only`.

### Output / Behavior

* `--print-syntax`
  Print the compiled syntax rule graph (per rule), including optional code snippets when `--printcode` is enabled. Default: `false`.

* `--print-ast`
  Print the AST of each successfully parsed program. Default: `true`. (Ignored if `--syntax-only` is set.)

* `--syntax-only`
  Compile & validate the grammar only; do not parse program files or build ASTs. Default: `false`.

* `--printcode`
  When printing syntax rules, include inline assembler code attached to grammar nodes. Default: `false`.

* `--copy`
  Echo source lines while parsing program files (useful when debugging). Default: `false`.

* `-v, --verbosity <0..2>`
  Controls diagnostic verbosity of the parser pipeline. Default: `0`.

### Notes

* Positional program files are accepted after options. Use `--` to separate options from filenames if needed.
* Include paths for the grammar or code lexer can be supported via project-specific flags (if exposed). This command internally forwards configured include paths to the lexers; consult your build/scripts for `-I` style wiring if present.

---

## What it does

1. **Grammar phase (dynamic mode)**

   * Loads the syntax file and compiles it into an NFA-like rule graph.
   * Collects terminal spellings into a **TerminalCatalog**, assigning stable `TokenId`s.
   * (Optional) Prints the compiled grammar with `--print-syntax`.
   * If `--syntax-only` is given, the command exits here.

2. **Code phase**

   * For each program file:

     * Builds a `LexerSpec` from the **same TerminalCatalog** (ensuring the code lexer emits the exact `TokenId`s referenced by grammar nodes).
     * Parses the file according to the compiled grammar.
     * On success, prints the AST if `--print-ast` is enabled.

---

## Diagnostics

* **Lexer/Parser errors** are printed with file, line, and column, followed by the source line and a caret `^` pointing at the error location.
* **Grammar mismatches** typically include:

  * Expected token (pretty-printed; terminals shown as `'spelling' (TOKEN_NAME)` where available).
  * Got token (id + lexeme), and
  * The **rule** being matched (e.g., `While matching rule: factor`).
* Example:

```bat
path/to/code.prg:12:8: error: Unexpected token. Expected '^', got '+'. While matching rule: factor.
  j1 + j2 * j3
       ^
  got token: id=2011, lexeme='+'
```

> Tip: Use `-v 2` for more verbose tracing in development builds.

---

## Examples

**Parse multiple files and print ASTs (default):**

```bash
buchardk parse -s grammar/arithmetics.syn code/a.prg code/b.prg
```

**Print grammar only:**

```bash
buchardk parse -s grammar/arithmetics.syn --syntax-only --print-syntax
```

**Quiet parse (no ASTs):**

```bash
buchardk parse -s grammar/arithmetics.syn --print-ast=false code/a.prg
```

**Debug: echo lines while parsing and print inline code in grammar:**

```bash
buchardk parse -s grammar/arithmetics.syn --copy --print-syntax --printcode
```

---

## Exit codes

* `0` — success
* `2` — CLI option error or unsupported mode (e.g., `--mode=hardcoded`)
* `3` — grammar failed to compile
* `4` — at least one program failed to parse (continues parsing others)

> Exit codes may evolve; use them as general categories in scripts.

---

## Implementation notes (for contributors)

* **Dynamic mode** wires the grammar’s `TerminalCatalog` to the code lexer by exporting terminals to a `LexerSpec`. This keeps `TokenId`s aligned between grammar nodes and code tokens.
* The AST assembler’s placeholders are resolved as follows (as currently bound in `CodeParser`):

  * `#` → **any current token lexeme** (matched terminal)
  * `$` → **identifier lexeme only**
* The grammar printout uses an ASCII tree per rule, shows sequencing via `next`/`alt` edges, and prints **cross-links** to previously seen nodes as `-> [nX]` to indicate cycles or shared tails.

---

## Roadmap

* Implement `--mode=hardcoded` with a built-in parser.
* Expose include-path flags (e.g., `-I <dir>`) directly in the CLI (currently possible to pass via project wiring).
* Add more printing formats (JSON dumps of grammar/AST) for tooling.

---

## Version

This document describes the CLI as implemented for **Buchar v5.0**.
