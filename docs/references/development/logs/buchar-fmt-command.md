<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/FMT-COMMAND - Source formatter and CLI integration

**Commit:** `485443e6` (2026-08-10)

Added BUCHAR's generated source formatter to both `bucle fmt --language buchar`
and the hardcoded `buchar fmt` cut CLI. The canonical `buchar_fmt.json` covers
the complete source-shaped AST, including direct `NEXT` chains, mixed
terminators, reused nodes with context-specific variants, symbolic parameters,
case-sensitive identifiers, string quoting, and expression precedence. Generic
formatter extensions remain language-neutral and declarative.

The shared formatter now also harvests comments without relying on the lexer's
trivia-skipping path, preserves remaining comments, and rejects non-empty input
when parser recovery yields an empty root, preventing destructive in-place
rewrites. Cut-CLI `fmt` registration is emitted from manifest state so ordinary
generation and submission cannot remove the command.

## Files changed

- Generic formatter package, validator, context, comment map, opcodes, CLI
  engine, and formatter/tools generators under `include/bucle/`, `src/fmt/`,
  `src/cli/`, `src/gen/`, and `src/tools/bucle/commands/`.
- `languages/buchar/manifest.json`, `languages/buchar/fmt/`, BUCHAR cut-CLI
  command sources, generated cut-CLI main, and `CMakeLists.txt`.
- Focused fused/cut CLI goldens in `tests/buchar/fmt/`.
- Formatter CLI/architecture references and BUCHAR status/source-map pages.
- `docs/done.md` and the generated phase index; the completed phase was removed
  from `docs/todo.md` after validation.

## Generated files regenerated

- Five submitted BUCHAR formatter files under `languages/buchar/fmt/include/`
  and `languages/buchar/fmt/src/`.
- `languages/buchar/tools/buchar/cli/main.cpp` and
  `languages/buchar/.bucle/generated_files.lock.json`.
- `docs/references/development/phase_index.md`.

## Validated

- Configured and built both permitted BUCHAR release presets. The first Dev
  bootstrap build compiled the formatter core but failed its final `bucle` link
  because this fresh worktree had no generated Dev frontends; the Stable preset
  supplied the generator, after which the regenerated Dev preset built both
  `bucle.exe` and `buchar.exe` successfully.
- BUCHAR formatter goldens passed through both binaries: 6/6 invocations.
  Formatted goldens reparsed successfully, and `--check` returned zero through
  both fused and cut paths.
- Corpus campaign formatted and reparsed all 554 accepted BUCHAR compile cases
  with zero reparse failures; 24 malformed syntax cases were rejected,
  including recovery-produced empty roots, without changing the source file.
- PASCALLI formatter regressions passed 3/3 and BUBAS passed 4/4. Their first
  run exposed identifier-casing drift; moving preservation to BUCHAR's package
  restored both existing contracts.
- BUCHAR generation idempotence passed two cycles, and all 66 indexed Dev/Stable
  files were equivalent.
- Formatter/manifest/lock JSON parsing, documentation validation, phase-index
  generation, and `git diff --check` passed.

## Remaining risk

Inline comments are preserved but may move to a nearby standalone line because
the AST exposes node-start locations rather than source end ranges. The corpus
campaign proves formatted-source parseability, not semantic/BIR equivalence;
the formatter uses conservative parentheses to retain source grouping.
