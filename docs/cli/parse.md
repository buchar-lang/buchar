# `buchardk parse` — Parse program code using a dynamic or hardcoded parser

Parse one or more source files either with a **dynamic (grammar-driven)** parser or with a **hardcoded (generated C++)** parser. You can also pretty-print the effective lexer spec and (in dynamic mode) the compiled grammar.

---

## Usage

```bash
buchardk parse --language <lang> [options] [--] <program_files>...
```

> At least one `<program_file>` is required.

### Common invocations

```bash
# Hardcoded parser (generated C++), parse a program and print its AST
buchardk parse --language buchar --mode hardcoded examples/hello.prg

# Dynamic parser, provide grammar + includes, print grammar and AST
buchardk parse --language buchar --mode dynamic \
  --syntax languages/buchar/grammar/buchar.syn \
  -I languages/buchar/grammar/modules \
  --print-syntax --print-syntax-code \
  examples/hello.prg
```

---

## Options

### Selection

* `--language <name>`
  Language to use (folder under `languages/<name>`).
  **Currently supported:** `buchar`. **Required.**

* `--mode <hardcoded|dynamic>`
  Parser mode. Default: `hardcoded`.

### Dynamic mode only

* `--syntax <file>`
  Path to the `.syn` grammar file. **Required for `--mode=dynamic`.**

* `-I, --include <dir>` (repeatable)
  Extra include directories for the grammar (module resolution).

* `-L, --languages-dir <dir>`
  Root directory where language folders live (used to locate the language manifest for dynamic lexer presets). If omitted, defaults to the project layout.

* `--print-syntax`
  Print the compiled syntax rule graph.

* `--print-syntax-code`
  When printing syntax rules, also show inline assembler snippets attached to grammar nodes.

### Output / behavior (both modes)

* `--print-ast`
  Print the AST of each successfully parsed program. Default: `true`.

* `--print-specs`
  Print the effective `LexerSpec` (summary, terminals, delimiters).
  *Hardcoded:* prints the generated lexer spec.
  *Dynamic:* prints the spec built from the grammar’s terminal catalog plus manifest presets.

* `--verbosity <0..2>`
  Diagnostic verbosity. Default: `0`.

* `--`
  Separator before positional program files when needed.

---

## What happens under the hood

### Hardcoded mode

1. Loads the **generated** lexer spec:
   `buchar::langs::buchar::provider::make_lexer_spec()`
2. Invokes the **generated** parser:
   `buchar::langs::buchar::provider::parse_file(<path>, root, spec)`
3. Pretty-prints AST (if `--print-ast`) using names derived from the lexer spec.

Use this mode when you’ve already run `buchardk gen` and linked the generated frontend into the CLI.

### Dynamic mode

1. Parses the `.syn` grammar into a rule graph (TNodes) and builds a **TerminalCatalog** with stable token IDs.
2. Optionally prints the compiled grammar (`--print-syntax`, `--print-syntax-code`).
3. Builds a `LexerSpec` from the catalog and applies **manifest-driven presets** (delimiters, whitespace/comment handling, include paths) if the language manifest is found (with `-L`).
4. Runs the dynamic `CodeParser` over each input file and prints the AST if requested.

---

## Examples

**Hardcoded parser, quiet (no AST):**

```bash
buchardk parse --language buchar --mode hardcoded --print-ast=false examples/hello.prg
```

**Hardcoded parser, print the effective lexer spec:**

```bash
buchardk parse --language buchar --mode hardcoded --print-specs examples/hello.prg
```

**Dynamic parser with module include dir and grammar printout:**

```bash
buchardk parse --language buchar --mode dynamic \
  --syntax languages/buchar/grammar/buchar.syn \
  -I languages/buchar/grammar/modules \
  --print-syntax --print-syntax-code \
  examples/hello.prg
```

**Dynamic parser, print effective lexer spec (after applying manifest presets):**

```bash
buchardk parse --language buchar --mode dynamic \
  --syntax languages/buchar/grammar/buchar.syn \
  -L languages \
  --print-specs \
  examples/hello.prg
```

---

## Exit codes

* `0` — success
* `1` — usage error (e.g., missing `--language` or no input files)
* `2` — CLI parsing error or unknown `--mode`/language
* `3` — grammar failed to compile (dynamic mode)
* `4` — at least one program failed to parse (continues with others)

---

## Notes & tips

* Only the `buchar` language is currently wired. More languages can be added as generated frontends or via dynamic grammars.
* In dynamic mode, `-I` controls grammar include resolution; `-L` helps locate the language manifest to import lexer presets (delimiters, directive handling, etc.).
* `--print-specs` works in both modes and is often handy to verify terminal IDs and delimiter behavior match your expectations.
