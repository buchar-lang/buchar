# Pascalli vs BUBAS Operational Differences

Use this page when switching between language tasks. Pascalli and BUBAS share
BUCLE infrastructure, but their current implementation shapes are different.

## Completion Status

Pascalli is the most complete proving-ground language. It exercises grammar,
AST, semantic passes, dynamic and hardcoded lowering, BIR, LLVM, runtime helpers,
units, and parity validation.

BUBAS is substantial but not complete. `docs/to-do.md` still lists `DEF FN`,
`INPUT`, math functions, `RND`, and runtime error handling. Some string slice and
array/string compile tests remain skipped.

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

Pascalli runtime behavior is mostly represented by helpers materialized in
`src/compiler/backend/runtime/llvm_runtime.cpp`, including Pascal strings, sets,
I/O, numeric builtins, and ARC helpers.

BUBAS runtime behavior includes print helpers, power, ARC-managed strings, string
conversion/comparison helpers, and state-machine control-flow lowering. BUBAS
also has `languages/bubas/runtime/bubas_runtime.cpp`.

## Validation

Pascalli primary validation:

```powershell
python tests/harness/python/run_sem.py
```

BUBAS primary validation:

```powershell
python tests/bubas/harness/run_parse.py
python tests/bubas/harness/run_compile.py
```

## Common Mistakes

Do not use Pascalli semantic assumptions for BUBAS.

Do not look for `languages/bubas/lowering/bubas_lower.json`; it does not exist in
the stable tree.

Do not implement final fixes only in `out/generated`.

Do not validate one mode only when a feature affects semantics, lowering,
runtime, or compile output.
