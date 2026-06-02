# BUCHAR Documentation

BUCHAR (BUCHAR's Universal Computational Hammer for Analysis and Research) is a
statically-typed scientific computing language implemented on BUCLE. It targets
numeric and symbolic computation with physical dimension checking.

## Current implementation status

- **BUCHAR-0** (complete): grammar, AST, lexer/parser provider
- **BUCHAR-1** (complete): core types (`bool`, `int`, `float`), `let`/`var`
  declarations, `def` functions, `if`/`while` control flow, `print` builtin,
  compile parity harness (`tests/buchar/harness/run_compile.py`), 8 test cases
- **BUCHAR-1b** (planned): `let` immutability enforcement (BU5 from audit)
- **BUCHAR-2** (planned): physical dimension system (`basedim`, `dim`, `quantity[D]`)
- **BUCHAR-3** (planned): symbolic expressions and Symbolic VM

## Language source tree

```
languages/buchar/
  grammar/          — bgsyn grammar files
  ast/              — buchar_ast.json + generated AST classes
  sem/              — buchar_sem.json + semantic passes
  lowering/         — buchar_lower.json + Tier C ops, context, runtime
  interface/        — provider adapter, control panel, lowering entrypoint
  cmake/            — buchar_init.cmake (manifest-driven, generated)
  tools/            — cut CLI (buchar.exe)
```

## Key contracts

| Contract | Path |
|---|---|
| Grammar | `languages/buchar/grammar/buchar.bgsyn` |
| AST nodes | `languages/buchar/ast/buchar_ast.json` |
| Sem contract | `languages/buchar/sem/buchar_sem.json` |
| Lowering contract | `languages/buchar/lowering/buchar_lower.json` |
| Ownership manifest | `languages/buchar/manifest.json` |

## Safe regeneration

BUCHAR uses schema-v2 indexed ownership. Regenerate and promote every generated
artifact while preserving handwritten semantic hooks, Tier C lowering,
runtime, interface, and grammar files with:

```text
bucle gen --language buchar
bucle submit --language buchar --what all
```

BUCHAR intentionally has no formatter artifact until a canonical formatter
JSON contract is added.

## Builtin type names

| BUCHAR name | TypeKind | Notes |
|---|---|---|
| `bool` | Boolean | Literals: `true`, `false`; print: `buchar_print_bool` |
| `int` / `int64` | Integer | 64-bit signed; print: `buchar_print_i64` |
| `float` | Real | 64-bit IEEE-754; print: `buchar_print_f64` |
| `int8`–`int32`, `uint8`–`uint64` | Integer / Longword | Fixed-width; mapped to shared TypeKinds |

## Test cases

Located in `tests/buchar/sem/`. Run the parity harness:

```
python tests/buchar/harness/run_compile.py
```

Cases are discovered automatically. Add `harness.skip` to exclude a case.

## Known limitations (open issues)

- `let` bindings are not enforced as immutable (BU5 — see `docs/to-do.md` BUCHAR-1b)
- `basedim`, `dim`, `quantity[D]`, `for`, `unsafe`, and symbolic expressions are
  parsed but produce no BIR output (pending BUCHAR-2/3)
