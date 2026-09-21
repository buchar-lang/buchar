<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/EDITORS-2 - BUCHAR syntax highlighting for open-source editors

Closed phase specification. Completion record: `other-editors-2.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed. DG-EDITORS-A is resolved.** The phase inherits the
research and staged design completed by OTHER/EDITORS-1, depends on the
existing `editors/vscode/buchar-language-bu` package, and changes no compiler
or language contract.

## Goal

Make BUCHAR `.bu` and `.buex` files recognisable and usefully highlighted in a
representative set of open-source editors. Preserve the distinctions the VS
Code extension already exposes - comments and strings, declarations, types,
constants, builtins, member access, operators, and the runtime/symbolic split -
to the degree each editor's lexical engine can express them.

The canonical BUCHAR grammar under `languages/buchar/grammar/` remains the
authority on accepted syntax. The VS Code TextMate grammar is the behavioural
reference for editor token classes, not a second language specification.

## Required editors

The phase covers eight editors. Each editor owns a stage even when two editors
share one source format; sharing is verified at the consumer boundary rather
than assumed from the file format.

| Editor | Native integration | Source relationship |
| --- | --- | --- |
| VSCodium | Existing VSIX | Reuse the VS Code package and verify the open-source distribution. |
| Pulsar | TextMate package | Reuse `buchar.tmLanguage.json` with Pulsar metadata. |
| Notepad++ | UDL XML | Translate the lexical contract within UDL limits. |
| Kate | KSyntaxHighlighting XML | Own the shared KSyntax source definition. |
| Qt Creator | KSyntaxHighlighting XML | Consume the Kate definition without a divergent grammar. |
| Vim | Vim runtime package | Own the shared Vim syntax, filetype, and indentation sources. |
| Neovim | Vim runtime package | Consume the Vim package, adding compatibility code only if proved necessary. |
| GNU Emacs | Emacs major mode | Implement Font Lock, syntax-table, file detection, and indentation support. |

Autocomplete databases, function indexes, snippets, build commands, and theme
palettes may accompany a target only when they are small consequences of its
native package format. They do not substitute for the required highlighting.

## Scope boundary

This is lexical editor support. It does not add an LSP server, semantic tokens,
formatting, compiler diagnostics inside an editor, or integration for building
BUCHAR programs from an editor. Package-local compilation, assembly, install,
and verification scripts required by an editor's extension format are in
scope. The phase does not modify editor source, add a Lexilla lexer, or create
a Tree-sitter grammar. Zed and Helix therefore remain candidates for a separate
Tree-sitter phase; Lite XL, micro, nano, and Geany remain later breadth work.

Publishing to Open VSX, Pulsar's package registry, the Notepad++ UDL collection,
or an editor's upstream repository is maintainer-owned external work. This
phase leaves self-contained packages and local installation instructions ready
for that publication.

## Authority and drift control

DG-EDITORS-A is resolved for hand-authored native adapters checked against one
shared fixture corpus. The VS Code grammar remains the lexical scope reference;
the canonical BUCHAR grammar remains the syntax authority. The rationale and
rejected alternatives live in `docs/visions.md`.

## Shared stage contract

Before the first editor stage, inventory the current TextMate scopes and
editing behaviour and prepare compact valid BUCHAR fixtures. The fixtures cover
both file extensions, nested block and line comments, both string forms and
escapes, numbers, declarations, dotted module paths, types, constants,
builtins, member calls and properties, every operator family, `expr`/`derive`,
symbolic listings, and generic `@name` operators.

Every editor stage uses that corpus and follows the same five steps in order:

1. validation and preparation;
2. implementation of sources;
3. writing the compiling or packaging script, when the native format needs one;
4. compiling or building the package or plugin, when the native format needs it;
5. writing installation, removal, capability, limitation, and validation documentation.

Steps 3 and 4 may be recorded as not applicable only when the editor consumes
the authored source files directly. A format with fewer token classes may merge
related scopes, but it must not colour comments or strings as code, hide
accepted operators, or advertise syntax the canonical grammar does not accept.

## Staging

### E1 - VSCodium

- **i - Validation and preparation.** Verify the VS Code manifest, declared
  engine version, `.bu`/`.buex` associations, grammar, language configuration,
  snippets, and shared fixtures against the selected VSCodium release.
- **ii - Source implementation.** Reuse the existing VS Code extension. Change
  shared sources only for a demonstrated compatibility or highlighting defect;
  do not create a VSCodium-only grammar fork.
- **iii - Build script.** Add or extend the repository packaging/install script
  so it can produce the VSIX and address the `codium` executable when needed.
- **iv - Package build.** Build the VSIX, install it into VSCodium from the
  local artifact, and run the fixture inspection.
- **v - Documentation.** Document packaging, installation, removal, supported
  versions, and the relationship to the VS Code package.

### E2 - Pulsar

- **i - Validation and preparation.** Confirm Pulsar's current TextMate JSON,
  scope, file-detection, package-layout, and local-development requirements.
- **ii - Source implementation.** Create native Pulsar metadata around the
  existing `buchar.tmLanguage.json`; add editor-specific configuration without
  changing shared scopes merely for theme appearance.
- **iii - Build script.** Add a packaging or local-install script only if
  Pulsar's native package workflow requires one.
- **iv - Package build.** Build or locally link the package as appropriate,
  load it in Pulsar, and inspect the shared fixtures.
- **v - Documentation.** Document development loading, installation, removal,
  supported versions, and any editing feature not carried over from VS Code.

### E3 - Notepad++

- **i - Validation and preparation.** Map the lexical contract onto UDL keyword,
  comment, number, delimiter, operator, and folding facilities and list every
  material TextMate distinction UDL cannot express.
- **ii - Source implementation.** Add a BUCHAR UDL for `.bu` and `.buex` with
  useful reduced-fidelity highlighting and folding. Do not simulate missing
  context with misleading keyword groups.
- **iii - Build script.** Record this step as not applicable unless validation
  identifies a repeatable transformation or packaging operation worth scripting.
- **iv - Package build.** Import the raw UDL through Notepad++'s documented
  mechanism and inspect the shared fixtures; no compilation is expected.
- **v - Documentation.** Document import, removal, supported versions, colour
  customisation, and the known fidelity limits.

### E4 - Kate

- **i - Validation and preparation.** Confirm the supported
  KSyntaxHighlighting schema, regular-expression features, definition location,
  and validation tools for the selected Kate release.
- **ii - Source implementation.** Add the shared BUCHAR KSyntaxHighlighting XML
  definition with contexts for all lexical families the format can represent.
- **iii - Build script.** Add schema-validation or installation automation only
  where it improves the documented native workflow.
- **iv - Package build.** Validate the XML with the official tooling, install
  it into Kate's user definition location, and inspect the shared fixtures.
- **v - Documentation.** Document validation, installation, reload, removal,
  supported versions, and reduced-fidelity behaviour.

### E5 - Qt Creator

- **i - Validation and preparation.** Confirm the selected Qt Creator version's
  KSyntaxHighlighting compatibility, user search path, reload mechanism, and
  any divergence from Kate's consumer behaviour.
- **ii - Source implementation.** Consume the Kate XML without forking its
  lexical rules; add only Qt Creator packaging or path metadata if required.
- **iii - Build script.** Add a Qt Creator installation or verification script
  only if the native user-definition workflow benefits from it.
- **iv - Package build.** Install and reload the shared definition in Qt
  Creator, then inspect the fixtures independently of the Kate result.
- **v - Documentation.** Document installation, reload, removal, supported
  versions, and the fact that Kate owns the shared source definition.

### E6 - Vim

- **i - Validation and preparation.** Confirm runtime-package layout, Vim regex
  capabilities, filetype detection, comment settings, and indentation hooks.
- **ii - Source implementation.** Add syntax, `ftdetect`, `ftplugin`, and
  indentation sources for BUCHAR, with `:` opening and `::` closing blocks.
- **iii - Build script.** Add package/archive or installation automation only
  if the chosen Vim distribution form requires it.
- **iv - Package build.** Load the runtime package in a clean Vim configuration,
  run available headless checks, and inspect the shared fixtures.
- **v - Documentation.** Document installation by native package managers and
  manual runtime placement, removal, configuration, and supported versions.

### E7 - Neovim

- **i - Validation and preparation.** Validate the Vim runtime package in the
  selected Neovim release before assuming compatibility, including filetype,
  syntax, indentation, and comment behaviour.
- **ii - Source implementation.** Reuse the Vim package unchanged; introduce a
  Neovim compatibility shim only for a demonstrated incompatibility and do not
  add Tree-sitter in this phase.
- **iii - Build script.** Add Neovim-specific packaging or installation logic
  only when the shared Vim distribution cannot express the native workflow.
- **iv - Package build.** Load the package in a clean Neovim configuration, run
  headless checks, and inspect the fixtures independently of Vim.
- **v - Documentation.** Document native plugin-manager and manual installation,
  removal, supported versions, and the deliberate absence of Tree-sitter.

### E8 - GNU Emacs

- **i - Validation and preparation.** Confirm the selected Emacs version's
  major-mode, Font Lock, syntax-table, indentation, package, and batch-check
  interfaces against the shared lexical contract.
- **ii - Source implementation.** Add a BUCHAR major mode with `.bu`/`.buex`
  detection, comments, Font Lock rules, and `:`/`::` indentation behaviour.
- **iii - Build script.** Add a repeatable batch byte-compilation and package
  assembly script if distribution as a compiled/package artifact is selected.
- **iv - Package build.** Byte-compile when applicable, load the mode in a clean
  Emacs configuration, run batch checks, and inspect the shared fixtures.
- **v - Documentation.** Document source and package installation, removal,
  customisation, supported versions, and validation.

## Validation and completion

The phase is complete when:

* every required target recognises both `.bu` and `.buex` without a manual
  language override;
* the shared fixture corpus exercises every promised lexical family;
* each package loads without diagnostics in the supported editor version;
* comments, strings, declarations, types, runtime calls, symbolic constructs,
  operators, and block terminators receive their documented token class or
  documented reduced-fidelity equivalent;
* installation instructions work from a clean user configuration and do not
  edit files outside the editor's documented extension locations;
* documentation validation and `git diff --check` pass.

No compiler build or language parity run is required unless implementation
escapes the editor tree or changes canonical BUCHAR input, which this phase is
specified not to do.
