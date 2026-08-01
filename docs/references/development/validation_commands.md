# Validation Commands

This page lists validation commands by change type. Use the narrowest relevant
command first, then broaden when shared infrastructure or parity is affected.

Related references:

* [Common Entry Points](common_entry_points.md)
* [Debugging Pipeline Failures](debugging_pipeline_failures.md)
* [Regeneration Workflow](regeneration_workflow.md)
* [Live Repository Inventory](live_repository_inventory.md)
* [Parity and Validation](../architecture/parity_and_validation.md)

## Build Presets

Default development configure/build:

```text
cmake --preset "clang-cl-release (buchar/dev)"
cmake --build --preset "build-clang-cl-release-(buchar/dev)"
```

Stable validation configure/build:

```text
cmake --preset "clang-cl-release (buchar/stable)"
cmake --build --preset "build-clang-cl-release-(buchar/stable)"
```

Use the development preset for fast iteration. Use the stable preset when a
change affects submitted generated outputs, source-mode selection, or release
behavior.

## Locate the Built CLI

Common Windows build outputs:

```text
out/build/clang-release-win/bin/Release/bucle.exe
```

Harnesses usually discover `bucle.exe` from common build locations. If needed,
set the `BUCLE` environment variable to the explicit executable path for
harnesses that support it.

## Documentation-Only Changes

For docs-only edits:

```powershell
python tests/docs/validate_agent_docs.py
git diff --check
rg -n "currently t[0-9]+|current (tree|inventory).*[0-9]+|[0-9]+ active.*cases" `
  docs --glob '*.md' --glob '!done.md'
```

A compiler rebuild is not required unless the documentation claims new behavior
that should be proven.

## Lexer and Parser Changes

Narrow checks:

```text
bucle lex --language <lang> --mode hardcoded --reference-output <file>
bucle parse --language <lang> --mode hardcoded --print-ast <file>
bucle parse --language <lang> --mode dynamic --syntax languages/<lang>/grammar/<lang>.bgsyn --print-ast <file>
```

Pascalli parser harness:

```text
python tests/harness/test.py run pascalli frontend --strategy parity
python tests/harness/test.py run pascalli frontend --strategy parity --filter <case-filter>
```

BUBAS parser harness:

```text
python tests/harness/test.py run bubas frontend --strategy parity
```

If generated parser/lexer output changed, rebuild after regeneration and submit
only the relevant artifacts when stable validation is required.

## Semantic Changes

Focused compile checks:

```text
bucle compile --language pascalli --mode dynamic --syntax languages/pascalli/grammar/pascalli.bgsyn --print-sem --emit ll --output-dir out/ir <file>
bucle compile --language pascalli --mode hardcoded --print-sem --emit ll --output-dir out/ir <file>
```

Parity harness:

```text
python tests/harness/test.py run pascalli compile --strategy parity
python tests/harness/test.py run pascalli compile --strategy parity --filter <case-filter>
```

Golden refresh when intentionally changing expected behavior:

```text
python tests/harness/test.py update pascalli compile --write-missing
```

Only refresh goldens after confirming the dynamic and hardcoded outputs are
supposed to change together.

## AST-to-BIR Lowering Changes

Focused BIR checks:

```text
bucle compile --language pascalli --mode dynamic --syntax languages/pascalli/grammar/pascalli.bgsyn --print-bir --emit bir --output-dir out/ir <file>
bucle compile --language pascalli --mode hardcoded --print-bir --emit bir --output-dir out/ir <file>
```

Full parity:

```text
python tests/harness/test.py run pascalli compile --strategy parity
```

Run a filtered case while iterating, then the full harness before finishing a
shared lowering change.

## BIR-to-LLVM and Runtime Changes

Focused checks:

```text
bucle compile --language pascalli --mode hardcoded --emit ll --output-dir out/ir <file>
bucle compile --language pascalli --mode hardcoded --emit obj --output-dir out/ir <file>
bucle compile --language pascalli --mode hardcoded --emit exe --output-dir out/ir <file>
```

For parity-sensitive cases, repeat through dynamic mode:

```text
bucle compile --language pascalli --mode dynamic --syntax languages/pascalli/grammar/pascalli.bgsyn --emit exe --output-dir out/ir <file>
```

Then run:

```text
python tests/harness/test.py run pascalli compile --strategy parity
```

## BUBAS Compile Changes

BUBAS compile parity harness:

```text
python tests/harness/test.py run bubas compile --strategy parity
python tests/harness/test.py run bubas compile --strategy parity --filter <case-filter>
```

Golden refresh:

```text
python tests/harness/test.py update bubas compile --filter <case-filter> --force
```

The harness compiles hardcoded and dynamic modes, compares stdout, and compares
against goldens when present.

## BUCHAR Compile and Diagnostic Changes

Run the focused BUCHAR parity harness:

```text
python tests/harness/test.py run buchar compile --strategy parity <case-filter>
```

It compares hardcoded/dynamic compile success and normalized diagnostics,
runtime-error exit/log behavior, and normal executable stdout. Refresh an
intentional stdout, compile-error, or runtime-error golden with:

```text
python tests/harness/test.py run buchar compile --strategy parity --write-golden <case-filter>
```

## Generation and Submit Changes

Regenerate narrowly:

```text
bucle gen ast --language <lang>
bucle gen sem --language <lang>
bucle gen lower --language <lang>
bucle gen lexer --language <lang>
bucle gen parser --language <lang>
bucle gen init --language <lang>
bucle gen tools --language <lang>
```

Submit narrowly:

```text
bucle submit --language <lang> --what ast
bucle submit --language <lang> --what sem
bucle submit --language <lang> --what lowering
bucle submit --language <lang> --what lexer
bucle submit --language <lang> --what parser
bucle submit --language <lang> --what cmake
bucle submit --language <lang> --what tools
```

After submit, validate both the Dev and Stable source-mode path if the submitted
artifact affects compiled language sources.

## CLI Behavior Changes

Smoke-test the affected command directly:

```text
bucle lex --help
bucle parse --help
bucle compile --help
bucle gen --help
bucle submit --help
```

For compile behavior, prefer direct `bucle compile` checks plus the relevant
harness. For cut CLI behavior, also build and run the affected language CLI.

## Broad Final Gate

Use a broader gate when the change touches shared infrastructure:

```text
cmake --build --preset "build-clang-cl-release-(buchar/dev)"
python tests/harness/test.py run pascalli compile --strategy parity
python tests/harness/test.py run bubas frontend --strategy parity
python tests/harness/test.py run bubas compile --strategy parity
python tests/harness/test.py run buchar compile --strategy parity
```

For release/stable confidence:

```text
cmake --build --preset "build-clang-cl-release-(buchar/stable)"
python tests/harness/test.py run pascalli compile --strategy parity
```

Adjust the final gate to the actual affected languages. Do not run broad checks
as a substitute for a focused repro; use them after the focused path is clean.
