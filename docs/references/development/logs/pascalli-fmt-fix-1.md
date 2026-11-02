<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/FMT-FIX-1 - a routine without parameters formats without `()`

**Commit:** `c1353af4` (2026-11-02)

Found by `BUCLE/FMT-6`: `procedure Hello;` formatted as `procedure hello();`,
which PASCALLI refuses, so formatting a valid source produced an invalid one.

## Outcome

`ParamDeclarationBlockASTNode` prints its parentheses only when it holds a
parameter. The block is shared, so the fix covers all four of its owners:
`procedure P;`, `function F: integer;`, `procedure` and `function: integer`
types. Each now formats without `()`, and each with parameters formats as
before.

## Decisions

- **No new opcode.** A parameterless block carries a null `PARAMETERS` head (the
  grammar's `<procedure_param_list>`, `<function_param_list>` and both type
  forms create an empty block), so the existing `emit_token_if_child` expresses
  the rule in `pascalli_fmt.json` alone. No core, grammar or AST change.
- **Submitted, not only generated.** The PASCALLI formatter has no Dev/Stable
  selector: both presets compile `languages/pascalli/fmt/src/`, so the fix
  reaches a binary only through `bucle submit`.

## What was found on the way

- `pascalli fmt` breaks a parameter list across lines and opens it with a
  space, `procedure show( a,` / `b : integer;`. The output is valid; queued as
  `PASCALLI/FMT-FIX-2`.

## What changed

- `languages/pascalli/fmt/pascalli_fmt.json`: the block's two parentheses.
- Regenerated all three languages with the Stable `bucle.exe` (the build trees
  predated the `BUCLE/FMT-7` and `BUCLE/PARSER-1` merges) and submitted
  PASCALLI: of 76 indexed products, only `pascalli_formatter.cpp` changed.
- New fmt case `tests/pascalli/fmt/parameters.pas` and its golden: both
  routine kinds and both type kinds, each with and without parameters.

## Validation

- Stable built, generated, Dev built, submitted, both built again; no warnings.
  `test.py idempotence --build dev`: PASCALLI, BUCHAR and BUBAS idempotent.
- `tests/<lang>/fmt/run_fmt.py` under `BUCLE_BUILD=dev` and `stable`: PASCALLI
  7, BUBAS 5, BUCHAR 10, all passing. The new case's output reparses, formats
  to itself, is identical from `bucle fmt` and `pascalli fmt` and from both
  trees, and runs (hardcoded) to the source's output. Before the submit it
  failed to reparse at `procedure();`.
- `--strategy parity --build dev`: PASCALLI frontend 80, PASCALLI compile 272,
  all passing.

## Remaining risk

- The BUCHAR and BUBAS language suites were not run: neither language's
  products moved, which idempotence confirms.
