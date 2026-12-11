<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Regeneration Workflow

This page describes the safe workflow for generated language artifacts.

Related references:

* [Generated Outputs Policy](../architecture/generated_outputs_policy.md)
* [Language Generation and Submit Contract](../architecture/language_generation_contract.md)
* [JSON Sources of Truth Reference](../language-integration/json_sources_of_truth_reference.md)
* [Language Manifest Reference](../language-integration/language_manifest_reference.md)
* [Source Mode Reference](../language-integration/source_mode_reference.md)
* [Python Tooling Reference](python_tooling_reference.md)
* `docs/cli/gen.md`
* `docs/cli/submit.md`

## Core Rule

Generated files under `out/generated/` are development-side outputs. They may
be inspected and used in Dev builds, but they are not canonical final source.

If a generated file reveals the right fix:

1. identify the generator or language input that produced it
2. make the fix at that source-of-truth point
3. regenerate
4. submit only the relevant artifact if stable sources need updating
5. rebuild and validate the affected path

Do not finish a task with the only real change under `out/generated/`.

## Generation Commands

Use `bucle gen` from the configured build output.

Common commands:

```text
bucle gen --language pascalli
bucle gen ast --language pascalli
bucle gen sem --language pascalli
bucle gen lower --language pascalli
bucle gen lexer --language pascalli
bucle gen parser --language pascalli
bucle gen init --language pascalli
bucle gen tools --language pascalli
```

For grammar diagnostics without emitting files:

```text
bucle gen --language pascalli --print --dump-ir --dump-only
```

The manifest at `languages/<lang>/manifest.json` controls input and output
paths.

## Safe Submit Commands

Use targeted submit commands:

```text
bucle submit --language <lang> --what ast
bucle submit --language <lang> --what sem
bucle submit --language <lang> --what lowering
bucle submit --language <lang> --what cmake
bucle submit --language <lang> --what lexer
bucle submit --language <lang> --what parser
bucle submit --language <lang> --what tools
```

For full promotion without deleting stable-only files:

```text
bucle submit --language <lang> --what all
```

`--clean` removes only obsolete files listed in the previous stable submitted
lock for the selected artifact set. It does not recursively delete artifact
directories.

## Full-Submit Status

PASCALLI, BUBAS, and BUCHAR support full factory-reset submission:

```text
bucle gen --language pascalli
bucle submit --language pascalli --what all
bucle gen --language bubas
bucle submit --language bubas --what all
bucle gen --language buchar
bucle submit --language buchar --what all
```

## Init Versus Bootstrap

Ordinary init wiring and one-time bootstrap scaffolds have different commands.

| Command | Use |
| --- | --- |
| `bucle gen init --language <lang>` | Ordinary generated integration wiring. |
| `bucle bootstrap --language <lang>` | One-time scaffold creation for a brand-new language. Existing files are skipped unless `--force` is supplied. |

Bootstrap output is emitted below
`out/generated/languages/<lang>/bootstrap/` and tracked by
`bootstrap_files.json`. It is never part of ordinary generation or submission.
Use `--dry-run --force` to review potential overwrites on an established tree.

## Change-Type Workflows

### Grammar, Lexer, or Parser Change

1. Edit grammar or generator source.
2. Run the narrow generation command, usually `bucle gen lexer` or
   `bucle gen parser`.
3. Inspect generated output if needed.
4. Submit `lexer` and/or `parser` if stable sources must change.
5. Rebuild the relevant preset.
6. Run a parse or compile smoke test.

### AST Schema Change

1. Edit `languages/<lang>/ast/<lang>_ast.json`.
2. Run `bucle gen ast --language <lang>`.
3. Submit `ast` if stable sources must change.
4. Rebuild.
5. Run parser/AST harnesses and any semantic/lowering cases affected by the
   shape change.

### Semantic Package Change

1. Edit semantic package input under `languages/<lang>/sem/`.
2. If op behavior changes, update semantic validator, interpreter, and C++
   generation together.
3. Run `bucle gen sem --language <lang>`.
4. Submit `sem` if stable sources must change.
5. Rebuild.
6. Run `python tests/harness/test.py run pascalli compile --strategy parity --build dev` or a filtered case.

### Lowering Package Change

1. Edit lowering package input under `languages/<lang>/lowering/`.
2. If an opcode changes, update all canonical lowering opcode sites together:
   validator, interpreter, C++ emitter, shared lowering ops, and JSON mapping.
3. Run `bucle gen lower --language <lang>`.
4. Submit `lowering` if stable sources must change.
5. Rebuild.
6. Run parity harnesses.

### Tooling or Provider Scaffold Change

1. Edit generator templates or language manifest/tool metadata.
2. Run `bucle gen init` or `bucle gen tools`.
3. Submit `cmake`, `sem`, `lowering`, or `tools` as needed. Init emits the CMake
   fragment and the sem/lowering composition adapters. Use `bucle bootstrap`
   only when creating a new language tree.
4. Rebuild `bucle` and the affected cut CLI.
5. Smoke-test the affected command.

## Source Mode Check

After regeneration, confirm which source tree is compiled:

| Preset | Expected Source Mode |
| --- | --- |
| `llvm-mingw-release-dev` | generated development outputs where configured |
| `llvm-mingw-release-stable` | stable language-tree outputs |

If a change works in Dev mode but fails in Stable mode, the generated output may
not have been submitted or the stable tree may contain stale artifacts.
