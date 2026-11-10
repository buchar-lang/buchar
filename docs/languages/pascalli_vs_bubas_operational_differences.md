<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli vs BUBAS Operational Differences

Use this page when switching between language tasks. Pascalli and BUBAS share
BUCLE infrastructure, but their current implementation shapes are different.

## Completion Status

Pascalli is the most complete proving-ground language. It exercises grammar,
AST, semantic passes, dynamic and hardcoded lowering, BIR, LLVM, runtime helpers,
units, source formatting, and parity validation.

BUBAS is substantial. Core statement types include `DEF FN`, `INPUT`, math
library functions, `RND`, runtime guards, and source formatting. Establish
current accepted and skipped coverage from active harness cases, not this
summary.

Query current PASCALLI and BUBAS totals, marker classes, skips, and highest test
numbers with
[Live Repository Inventory](../references/development/live_repository_inventory.md).

## Semantic Layer

Pascalli has a real semantic package and pass chain:

`resolve-uses -> build-scopes -> collect-decls -> resolve-names -> resolve-builtins -> resolve-types`

BUBAS currently has a minimal semantic contract and no registered semantic pass
factories. Do not assume `resolvedType`, `resolvedSymbol`, or `resolvedCall` are
available for BUBAS.

## Lowering Layer

Pascalli lowering is package-driven from `pascalli_lower.json`, with dynamic and
generated hardcoded paths calling shared lowering ops.

BUBAS lowering is centered on a state-machine dispatch model. The canonical contract
is `languages/bubas/lowering/bubas_lower.json`; the generator produces both
`package.cpp` (dynamic pipeline registry) and `lowering_engine.cpp` (hardcoded
`GeneratedLowerer` dispatch), following the same model as Pascalli.

## Runtime

Pascalli-specific runtime behavior is materialized by the PASCALLI language
runtime callback under `languages/pascalli/lowering/`; shared I/O, CRT, and ARC
infrastructure remains in `src/compiler/backend/runtime/llvm_runtime.cpp`.

BUBAS runtime behavior includes print helpers, power, ARC-managed strings, string
conversion/comparison helpers, and state-machine control-flow lowering. BUBAS
also has its runtime fragments, `languages/bubas/runtime/bubas_rt.c` and `bubas_string_rt.c`.

## Validation

Pascalli primary validation:

```powershell
python tests/harness/test.py run pascalli compile --strategy parity --build dev
```

BUBAS primary validation:

```powershell
python tests/harness/test.py run bubas frontend --strategy parity --build dev
python tests/harness/test.py run bubas compile --strategy parity --build dev
```

## Formatter

Both languages have a compiled-in source formatter driven by `<lang>_fmt.json`.

Pascalli defaults: 2-space indentation, keywords lowercase, no trailing newline.

BUBAS defaults: no indentation (BASIC does not use blocks), keywords uppercase.
BUBAS uses `visit_inline_sequence` for argument lists and DIM/FOR/PRINT inline
items; newlines are never inserted inside a program line.

Cut CLI: `pascalli fmt <files>` and `bubas fmt <files>` (no `--language` flag).
Multi-language: `bucle fmt --language pascalli <files>` / `bucle fmt --language bubas <files>`.

Harnesses:

```powershell
python tests/pascalli/fmt/run_fmt.py
python tests/bubas/fmt/run_fmt.py
```

## Common Mistakes

Do not use Pascalli semantic assumptions for BUBAS.

Do not add BUBAS Tier C opcodes or state-machine context fields to shared core.
They belong under `languages/bubas/lowering/`.

Do not implement final fixes only in `out/generated`.

Do not validate one mode only when a feature affects semantics, lowering,
runtime, or compile output.
