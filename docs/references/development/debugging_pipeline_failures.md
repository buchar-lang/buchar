# Debugging Pipeline Failures

Use this page to localize a compiler failure by pipeline stage before changing
code.

Related references:

* [Common Entry Points](common_entry_points.md)
* [Validation Commands](validation_commands.md)
* [Dynamic vs Hardcoded Modes](../architecture/dynamic_vs_hardcoded_modes.md)
* [Parity and Validation](../architecture/parity_and_validation.md)

## First Split: Which Stage Fails?

The normal compile path is:

```text
source
-> lex
-> parse / AST
-> semantic context
-> BIR
-> LLVM IR
-> object
-> executable / DLL
```

Localize with the earliest command that reproduces the failure:

| Symptom | First Command to Try | Likely Area |
| --- | --- | --- |
| token stream differs | `bucle lex ... --reference-output` | lexer spec, grammar terminals, generated lexer |
| parse error or wrong AST | `bucle parse ... --print-ast` | grammar, parser generation, AST assembler |
| semantic facts missing | `bucle compile ... --print-sem --emit ll` | semantic passes, context, dynamic interpreter |
| BIR differs or verifier fails | `bucle compile ... --print-bir --emit bir` | AST-to-BIR lowering, BIR builder, sem facts |
| LLVM verify fails | `bucle compile ... --emit ll --verify-llvm` | BIR-to-LLVM lowering or runtime materialization |
| object emission fails | `bucle compile ... --emit obj` | LLVM target setup or object pipeline |
| link fails | `bucle compile ... --emit exe` | LLD invocation, runtime helpers, external declarations |
| executable output differs | parity harness or run emitted exe | lowering, runtime helpers, language semantics |

Write ad-hoc outputs under `out/ir/` or `local/playground/`, not the project
root.

## Dynamic Versus Hardcoded Triage

When a failure is mode-specific, the location is usually narrow:

| Result | Likely Cause |
| --- | --- |
| dynamic fails, hardcoded passes | dynamic semantic package, dynamic lowering package, interpreter, bridge pass, manifest path |
| hardcoded fails, dynamic passes | generated C++ pass/lowerer, language init registration, provider adapter, stable submitted output |
| both fail the same way | shared grammar, shared AST, shared semantic helper, BIR, LLVM, or runtime layer |
| both compile but outputs differ | parity defect in semantic facts, lowering op implementation, runtime helper materialization, or normalization |

Always compare both modes through `bucle compile` for parity-sensitive work. Cut
CLIs are hardcoded language entry points and are not sufficient for dynamic
pipeline validation.

## Lexing and Parsing Failures

Start from:

* `languages/<lang>/grammar/`
* `docs/cli/lex.md`
* `docs/cli/parse.md`
* `src/core/lexer/`
* `src/core/parser/`
* `src/core/ast/`
* generated parser/lexer output under `out/generated/languages/<lang>/`

If the generated parser or lexer shows the failing code path, trace the fix
back to the generator or grammar source. Do not leave the final fix only under
`out/generated/`.

Useful commands:

```text
bucle lex --language <lang> --mode dynamic --syntax languages/<lang>/grammar/<lang>.bgsyn --reference-output <file>
bucle parse --language <lang> --mode hardcoded --print-ast <file>
bucle parse --language <lang> --mode dynamic --syntax languages/<lang>/grammar/<lang>.bgsyn --print-ast <file>
```

## Semantic Failures

Start from:

* `include/bucle/compiler/sem/context.hpp`
* `src/compiler/sem/interpreter.cpp`
* `src/compiler/sem/execution.cpp`
* `src/compiler/sem/validator.cpp`
* `src/gen/emit_sem_passes.cpp`
* `languages/<lang>/sem/`

Common checks:

* Is the semantic pass registered in both dynamic and hardcoded paths?
* Does dynamic mode need a C++ AST bridge pass before interpreting the package?
* Did `interpretSemanticPackage` reset `sem::Context` and drop a precomputed
  field that must be saved/restored?
* Does the package opcode exist in validator, interpreter, and generator paths?
* Does the hardcoded pass plan match the dynamic package dependency order?

Useful command:

```text
bucle compile --language pascalli --mode dynamic --syntax languages/pascalli/grammar/pascalli.bgsyn --print-sem --emit ll --output-dir out/ir <file>
```

Run the same command with `--mode hardcoded` and compare.

## Lowering Failures

Start from:

* `include/bucle/compiler/dyn-lower/package.hpp`
* `src/compiler/dyn-lower/interpreter.cpp`
* `src/compiler/dyn-lower/validator.cpp`
* `src/gen/emit_lower_package.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`
* `languages/<lang>/lowering/`

Common checks:

* Does the lowering op exist in all canonical opcode sites?
* Do dynamic and generated paths call the same shared lowering helper?
* Is the node hook running in `expr` or `stmt` mode as expected?
* Are semantic facts available in `sem::Context` before lowering?
* Is the BIR builder emitting the expected type and opcode?

Useful command:

```text
bucle compile --language pascalli --mode hardcoded --print-bir --emit bir --output-dir out/ir <file>
```

Run the dynamic equivalent for parity-sensitive cases.

## BIR and LLVM Failures

Start from:

* `include/bucle/compiler/bir/`
* `src/compiler/bir/`
* `src/compiler/lowering/bir_to_llvm.cpp`
* `src/compiler/backend/runtime/llvm_runtime.cpp`
* `src/compiler/backend/llvm/pipeline.cpp`
* `src/cli/cmd/compile_engine.cpp`

Common checks:

* Does the BIR dump show the expected value types and instruction order?
* Does the BIR-to-LLVM lowering support the BIR opcode and operand shape?
* Is a runtime helper declaration materialized before it is called?
* For unit modules, are non-exported runtime helper definitions demoted to
  internal linkage?
* Is the LLD link command seeing duplicate definitions or missing externals?

Useful commands:

```text
bucle compile --language pascalli --mode hardcoded --emit ll --output-dir out/ir <file>
bucle compile --language pascalli --mode hardcoded --emit obj --output-dir out/ir <file>
bucle compile --language pascalli --mode hardcoded --emit exe --output-dir out/ir <file>
```

## Harness Failure Triage

For `tests/harness/python/run_sem.py`:

* A semantic dump mismatch usually points to semantic pass/context parity.
* A BIR mismatch with matching semantic output usually points to lowering.
* An LLVM IR mismatch with matching BIR usually points to BIR-to-LLVM or runtime
  materialization.
* A stdout mismatch with matching IR usually points to runtime behavior, object
  emission, linking, or undefined behavior in generated code.

For `tests/bubas/harness/run_compile.py`, compare the hardcoded and dynamic
temporary output trees under `local/tmp/bubas_compile_harness` after a failure.
