<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Debugging Pipeline Failures

Use this page to localize a compiler failure by pipeline stage before changing
code.

Related references:

* [AI Agent Session Bootstrap Router](agent_session_bootstrap_router.md)
* [Python Tooling Reference](python_tooling_reference.md)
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

Write ad-hoc outputs under `out/ir/` or `local/tmp/<phase>/`, not the project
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
* `src/compiler/frontend/lexer/`
* `src/compiler/frontend/parser/`
* `src/compiler/frontend/ast/`
* generated parser/lexer output under `out/generated/languages/<lang>/`

If the generated parser or lexer shows the failing code path, trace the fix
back to the generator or grammar source. Do not leave the final fix only under
`out/generated/`.

Useful commands:

```text
bucle lex --language <lang> --mode dynamic --syntax languages/<lang>/grammar/<lang>.bg --reference-output <file>
bucle parse --language <lang> --mode hardcoded --print-ast <file>
bucle parse --language <lang> --mode dynamic --syntax languages/<lang>/grammar/<lang>.bg --print-ast <file>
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
bucle compile --language pascalli --mode dynamic --syntax languages/pascalli/grammar/pascalli.bg --print-sem --emit ll --output-dir out/ir <file>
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

## Numeric Output Differs From Expected Value

When a compiled program prints a numeric result that is close to the expected
value but off by a small fraction (tenths-of-a-percent range), the fault is
usually in the compiler's constant-reading path, not in runtime arithmetic.

Common cause: `getField<double>` on a `NumberLiteralASTNode` routes through
`std::to_string(double)`, which uses `"%.6f"` formatting.  For small literals
such as `3.33564095e-3` this produces only four significant digits
(`"0.003336"`), and the error propagates through every computation that uses
that constant.

Diagnostic steps:

1. Emit LLVM IR with `--emit ll --output-dir out/ir` and inspect the
   `double` constant embedded in the IR.  If it differs from the source
   literal in the fourth significant digit or beyond, the truncation has
   already occurred upstream.
2. Trace the constant back to the semantic pass or lowering helper that
   evaluated it.  Search for `getField("value",` or `getField<double>` at
   that call site.
3. Apply the established fix: read the `"text"` field (original source
   spelling) and convert with `std::stod`.

Full explanation and fix pattern:
[Reading Small Floats from Strings](reading_of_small_floats_from_strings.md).

## Harness Failure Triage

For `python tests/harness/test.py run pascalli compile --strategy parity --deep --build dev`:

* A semantic dump mismatch usually points to semantic pass/context parity.
* A BIR mismatch with matching semantic output usually points to lowering.
* An LLVM IR mismatch with matching BIR usually points to BIR-to-LLVM or runtime
  materialization.
* A stdout mismatch with matching IR usually points to runtime behavior, object
  emission, linking, or undefined behavior in generated code.

For behavioral failures, re-run one exact case with `--strategy parity
--timings`; temporary outputs are under `local/tmp/unified_harness/<language>`.
