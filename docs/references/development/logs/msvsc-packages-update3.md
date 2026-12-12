<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# MSVSC/PACKAGES-UPDATE3 - BUCHAR collection and outer-product editor support

**Commit:** `e1abc23c` (2026-08-14)

Updated `buchar-language-bu` from 0.3.0 to 0.4.0. The TextMate grammar now
scopes `vector`, `matrix`, `sparsearray`, and `sparsematrix` as collection
types; recognises the planned `><` infix outer product as one arithmetic token;
and covers the inverse-trigonometric and linear-algebra builtins absent from the
previous package. Type and planned-operator snippets, the executable smoke
example, package documentation, installer, and VSIX version now agree.

The `><` support is deliberately lexical and forward-looking: BUCHAR's grammar
does not accept the operator yet, and the package directs current programs to
`outer(left, right)`. The language-guide audit also refreshed the README's
Symbolic VM vocabulary, replacing obsolete `@eval` with `@init` and adding the
documented calculus, fraction, dimension-checking, and rendering operators.

## Files changed

- `editors/vscode/buchar-language-bu/extension/syntaxes/buchar.tmLanguage.json`
- `editors/vscode/buchar-language-bu/extension/snippets/buchar.json`
- `editors/vscode/buchar-language-bu/extension/examples/example.bu`
- `editors/vscode/buchar-language-bu/extension/package.json`
- `editors/vscode/buchar-language-bu/extension/README.md`
- `editors/vscode/buchar-language-bu/install_to_vsc.bat`
- `docs/done.md` and the generated phase index

## Generated files regenerated

- `docs/references/development/phase_index.md`
- `editors/vscode/buchar-language-bu/extension/buchar-language-bu-0.4.0.vsix`
  (ignored installation artifact; eight files; 8,122 bytes; SHA-256
  `B5A31C45D69FA29C72BDB24B82B5D7EF9E1B78203DD83C94FBD6111CA6C1CC50`)

## Validated

- Parsed every extension JSON file successfully and tokenized representative
  type, builtin, `><`, `>`, and `<` lines with VS Code's bundled TextMate and
  Oniguruma engines; all nine asserted scopes passed. Electron emitted a
  sandboxed Crashpad access warning, which did not affect tokenization.
- Configured and built both permitted BUCHAR Dev and Stable release presets.
  The first short invocations and one 60-second Stable invocation timed out
  while compiling; resumed builds completed cleanly (69 Dev and 100 Stable
  steps across the invocations).
- Compiled the refreshed example through LLVM emission with the Stable
  hardcoded compiler. The first pre-build Dev attempt rejected `norm` because
  the ignored Dev generated semantic package was stale; the Dev rebuild itself
  passed but retained that local generated-input mismatch. A Dynamic diagnostic
  invocation also lacked its required `--syntax` argument. The first Stable
  example revision exposed an existing IR verifier failure from directly
  printing a vector-valued contraction; the final scalar-output sample passed.
- Packaged the extension with VSCE 3.9.2. Two `npx` package/list attempts timed
  out without output; invoking the same cached VSCE executable directly then
  produced the verified 0.4.0 VSIX.

## Remaining risk

- `><` cannot be compiler-validated until BUCHAR/5-25 adds its lexer/grammar
  contract; the editor scope and snippet intentionally anticipate that phase.
- The local ignored Dev generated semantic package remains older than the
  submitted Stable package. No generated compiler product was changed for this
  editor-only phase.
  
