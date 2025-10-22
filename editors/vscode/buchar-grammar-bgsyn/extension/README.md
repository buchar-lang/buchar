# Buchar Grammar (BGSYN)

Syntax highlighting for **Buchar grammar description** files with the **`.bgsyn`** extension.

## Supported syntax features

- **Includes**: `#include "modules/blocks.bgsyn"`
- **Nonterminal definitions** with angle brackets: `<name> = ... ;`
- **Nonterminal references** anywhere in expressions: `<identifier>`
- **Terminals**: single-quoted and double-quoted strings
- **Placeholders**: `$` (identifier), `#` (number), `@` (string) — highlighted as language constants
- **EBNF-ish operators**: `,` (alternative), `[]` (optional), `()` / `{}` for grouping and repetition, `? * +`
- **Action blocks** after `:`: `{ ... }` blocks containing **AST Assembler** instructions
  - Opcodes: `CREATE POP PUSH DUP SETA SETB SETC SETNODEA SETNODEB SETNODEC LOG LOGINDENT LOGSTACK LOGREG LOGREGALL`
  - Registers: `RA RB RC`
  - AST classes: `*ASTNode`
  - Fields: `IDENT`, `VALUE`, `NEXT`, etc.
  - Directions: `UP`, `DOWN` (e.g., `LOGINDENT UP`)

> ```json
> {
>   "files.associations": {
>     "*.syn": "buchar-grammar",
>     "*.syn_mod": "buchar-grammar"
>   }
> }
> ```

## Dev run
1. Open this folder in VS Code.
2. Press **F5** to launch the Extension Development Host.
3. Open a `*.bgsyn` file (or `examples/example.bgsyn`) and verify the highlighting.

## Package a VSIX
```bash
npm i -g @vscode/vsce
vsce package
code --install-extension buchar-grammar-bgsyn-*.vsix
```

