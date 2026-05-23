# BUBAS Builtin Procedures and Functions

## Sources of Truth

* `languages/bubas/grammar/modules/`
* `languages/bubas/lowering/src/bir_lowerer.cpp`
* `languages/bubas/lowering/src/package.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`
* `src/compiler/backend/runtime/llvm_runtime.cpp`
* `docs/to-do.md`

## Statement-Level Builtins

| Construct | Runtime/lowering behavior |
| --- | --- |
| `PRINT` | Emits number, string, newline, and tab helper calls. |
| `STOP` | Emits a return terminator from `main`. |
| `GOTO` | Stores target line in `pc` and dispatches. |
| `GOSUB` | Pushes return line on stack, stores target `pc`, dispatches. |
| `RETURN` | Pops stack into `pc` and dispatches. |
| `FOR` / `NEXT` | Uses precomputed loop records and runtime line dispatch. |
| `DIM` | Allocates numeric array storage and records dimensions. |

## Expression Builtins

| Construct | Runtime/lowering behavior |
| --- | --- |
| `^` | Calls `bubas_pow`. |
| `CHR$` | Calls `bubas_chr`. |
| `STR$` | Calls `bubas_str_fn`. |
| `CODE` | Calls `bubas_code`. |
| `VAL` | Calls `bubas_val`. |
| string `+` | Calls `bubas_string_concat`. |
| string comparisons | Call `bubas_string_cmp`, then compare result. |

## Not Yet Implemented

From `docs/to-do.md`, BUBAS still needs:

* `DEF FN` lowering;
* `INPUT`;
* math functions such as `sin`, `cos`, `exp`, `log`, `sqrt`, `fabs`, `floor`;
* `RND`;
* BASIC runtime error handling.

Do not document those as implemented until source and tests prove it.
