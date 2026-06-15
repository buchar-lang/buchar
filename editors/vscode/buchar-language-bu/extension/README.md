# BUCHAR Language

Syntax highlighting for **BUCHAR** source files with the **`.bu`** extension.

## Supported syntax features

- `#` line comments and `/* ... */` block comments
- String literals, numeric literals, booleans, and symbolic `@...` forms
- Declaration keywords such as `module`, `import`, `let`, `var`, `def`, `type`, `record`, `basedim`, `dim`, `unit`, and `rules`
- Control keywords such as `if`, `else`, `while`, `for`, `match`, `case`, `return`, `break`, and `continue`
- Primitive, collection, function, quantity, and expression type keywords
- Common BUCHAR operators, statement terminators, and block terminators

## Dev run

1. Open this folder in VS Code.
2. Press **F5** to launch the Extension Development Host.
3. Open a `*.bu` file or `examples/example.bu`.

## Package a VSIX

```bash
npm i -g @vscode/vsce
vsce package
code --install-extension buchar-language-bu-*.vsix
```
