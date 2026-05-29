# `bucle fmt` — Format source files

Reformat one or more source files using the compiled-in language formatter.
The formatter is a generated C++ class (`Generated<Lang>Formatter`) produced by
`bucle gen --language <lang> --fmt on` and registered at static-init time.

---

## Usage

```bash
bucle fmt --language <lang> [options] [--] <source_files>...
```

At least one `<source_file>` is required.

### Common invocations

```bash
# Write formatted output to stdout
bucle fmt --language pascalli examples/hello.pas

# Rewrite file in place
bucle fmt --language pascalli --in-place examples/hello.pas

# Check whether files are already formatted (CI mode)
bucle fmt --language pascalli --check examples/hello.pas

# Show what would change without writing
bucle fmt --language pascalli --print-diff examples/hello.pas
```

---

## Options

| Option | Description | Default |
|--------|-------------|---------|
| `--language <name>` | Language key (required) | — |
| `-i`, `--in-place` | Rewrite files in place via safe temp-file rename | false |
| `--check` | Exit 1 if any file would change; do not write | false |
| `--print-diff` | Print unified diff of changes | false |
| `--indent-width <n>` | Spaces per indent level | from language defaults |
| `--use-tabs` | Indent with tabs instead of spaces | false |
| `--keyword-case <lower\|upper\|preserve>` | Keyword case normalization | from language defaults |
| `--max-line-width <n>` | Soft line length limit (0 = unlimited) | from language defaults |
| `--verbosity <0..2>` | Diagnostic verbosity | 0 |

---

## Exit codes

| Code | Meaning |
|------|---------|
| 0 | All files formatted (or already formatted in `--check` mode) |
| 1 | `--check` mode: at least one file would change |
| 2 | Usage / configuration error (missing `--language`, no formatter registered, etc.) |
| 3 | Parse failure on at least one input file |
| 4 | Formatter internal error |

---

## Language defaults

Style defaults (indent width, keyword case, etc.) are compiled into the binary
from the `fmt.defaults` section of `languages/<lang>/manifest.json` at
code-generation time.  They are baked into the `get<Lang>FmtDefaults()` function
in `<lang>_fmt_defaults.cpp`.  No JSON files are read at runtime.

CLI options override the compiled-in defaults for a single invocation.

---

## How it works

For each source file:

1. **Comment harvest** — the file is lexed a second time with comment-token
   emission enabled.  All comments are collected into a `CommentMap` keyed by
   source line.  The normal compile-path lexer is unaffected.

2. **Parse** — the file is parsed by the hardcoded (generated) parser for the
   selected language.

3. **Format** — `Generated<Lang>Formatter::format_node()` walks the AST and
   emits source text using the print instruction sequences defined in
   `<lang>_fmt.json`.  Comments from the `CommentMap` are spliced in at
   structural boundaries via the `emit_comments_before` opcode.

4. **Output** — written to stdout (default), rewritten in place (`--in-place`),
   or compared for `--check` / `--print-diff`.

---

## Generating a formatter for a language

```bash
# 1. Author languages/<lang>/fmt/<lang>_fmt.json
# 2. Add fmt section to languages/<lang>/manifest.json
# 3. Generate
bucle gen --language pascalli --fmt on

# 4. Submit generated files to stable tree
bucle submit --language pascalli --what fmt

# 5. Rebuild
cmake --build out/build/clang-release-win -- -j 1
```

After rebuilding, `bucle fmt --language pascalli` and `pascalli fmt` are both available.

---

## Notes

- `bucle fmt` uses hardcoded mode only; there is no `--mode` flag.
  Dynamic grammar mode (`bucle parse --mode dynamic`) is for grammar development,
  not production formatting.
- `--in-place` is safe: the formatted content is written to `<file>.fmt.tmp`
  and the original is replaced only on success.
- `--check` mode is suitable for CI pipelines; exit code 1 means the repository
  contains unformatted code.
