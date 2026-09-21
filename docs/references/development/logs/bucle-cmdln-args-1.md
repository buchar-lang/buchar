<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/CMDLN-ARGS-1 - compiled programs read their command-line arguments

**Commit:** `8ab9d657` (2026-09-15)

No BUCHAR, PASCALLI, or BUBAS program could see an argument: `main` was `i32()`,
the JIT called it with none, `bucle run` could not forward one, and no harness
case could supply one. This phase adds the BUCLE infrastructure and each
language's surface. DG-CMDLN-A..D were resolved on their recommended options and
are recorded in `docs/visions.md`.

**The primitive.** A new BUCLE fragment, `bucle_args_rt`, provides
`bucle_args_count() -> i64` (user arguments, excluding the program name) and
`bucle_args_get(i64) -> ptr` (index 0 is the program name, `1..count` the
arguments, anything else an empty string). It reads `GetCommandLineW` through a
new `process command line` door in `bucle_rt_platform.h`, splits it with the
UCRT's own quote and backslash rules on every call, converts the argument from
UTF-16 to UTF-8, and returns a fresh string through the language's
`bucle_string_arc_from_bytes` adapter. It holds no state, so HEAPTRC balances and
P5 is untouched. The C runtime's `argv` was not used: it is code-page converted
and lossy in an executable without a UTF-8 manifest.

**The transport.** Under `bucle run` the process is the compiler, so `jit.cpp`
defines `GetCommandLineW` in its hand-defined table as a host thunk returning a
command line composed from the `run` arguments and quoted by the same rules.
One splitter serves both domains, so an executable and a JIT run agree on where
an argument ends by construction; only argument 0 differs, by design. `bucle
run`, `buchar run`, `pascalli run` and `bubas run` pass everything after `--` to
the program; `RunOptions::program_args` and `executeInMemory`'s new
`ProgramCommandLine` carry it.

**The surfaces.** Core semantics and lowering gained `BuiltinKind::ArgumentCount`
and `ArgumentString`, Tier B like the clocks and never pure. BUCHAR maps
`argc()`/`argv(i)` in its builtin table with `hook_buchar_validate_argument_builtin`
refusing a wrong arity or a non-`int` index; PASCALLI maps `ParamCount` as a value
builtin and `ParamStr(i)`, validated in its string-builtin hook; BUBAS adds the
`COMMANDCOUNT` keyword atom as a Tier-C op on the `TIMER` pattern and `COMMAND$`
beside `CHR$`, and implements `bucle_string_arc_from_bytes` over
`bubas_string_from_cstr`.

**The harness channel.** A case may carry `args.json`, a JSON array of strings.
`process.program_args` reads it and every execution lane passes it: the exe run,
the JIT run after `--`, the heap probe and the fault sweep.

**A drift repaired on the way.** `BUCLE/RUNTIME-14B` added `--lto` to the six cut
CLI command files in `languages/<lang>/tools/` only, while their canonical owners
are `src/gen/templates/tools/compile_command_impl.tpl` and
`run_command_impl.tpl`. This phase's first `bucle submit` therefore put the
pre-`--lto` scaffold back over them. The `--lto` text was moved into both
templates verbatim and the products regenerated, so the submitted tools are
again HEAD's plus this phase's `--` handling, and a later submit no longer
reverts `RUNTIME-14B`.

**Files changed**

- `src/compiler/backend/runtime/fragments/bucle_args_rt.c` (new),
  `bucle_rt_platform.h`, `runtime_fragment.cpp`, `bucle_abi.json`,
  `CMakeLists.txt`
- `include/bucle/compiler/backend/llvm/jit.hpp`, `src/compiler/backend/llvm/jit.cpp`,
  `include/bucle/cli/cmd/run_engine.hpp`, `src/cli/cmd/run_engine.cpp`,
  `src/tools/bucle/commands/run_command.cpp`
- `include/bucle/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`,
  `src/compiler/sem/ops/sem_ops.cpp`, `src/compiler/dyn-lower/interpreter.cpp`,
  `src/compiler/lowering/ops/lower_ops.cpp`, `src/gen/emit_lower_package.cpp`,
  `src/gen/templates/tools/compile_command_impl.tpl`, `run_command_impl.tpl`
- BUCHAR: `buchar_sem.json`, `buchar_lower.json`, `json_hooks.cpp`/`.hpp`
- PASCALLI: `pascalli_sem.json`, `pascalli_lower.json`, `json_hooks.cpp`
- BUBAS: `bubas_arithmetics.bgsyn`, `bubas_strings.bgsyn`, `bubas_ast.json`,
  `bubas_fmt.json`, `bubas_lower.json`, `bubas_lower_ops.cpp`/`.hpp`,
  `dynamic_lowerer.cpp`, `bubas_string_rt.c`, `bubas_runtime.cpp`
- Harness: `tests/harness/bucle_harness/process.py`, `languages/behavior.py`,
  `languages/buchar.py`; `tests/runtime/check_runtime_fragments.py`,
  `tests/runtime/runtime_abi_baseline.json`
- Cases: BUCHAR `t1073_command_line_arguments`, `t1074_command_line_argument_errors`;
  PASCALLI `command_line_arguments`, `command_line_argument_errors`; BUBAS
  `t22_command_line_arguments`; nine BUCHAR `expected.ll` refreshed (below)
- Docs: `docs/cli/run.md`, the three `language_ai_guide.md`, `docs/visions.md`

**Generated files regenerated**

- BUCHAR, PASCALLI, and BUBAS Dev products regenerated with the rebuilt
  generator and submitted (`bucle submit --what all`), including the cut CLI
  tool commands from the corrected templates.
- `tests/runtime/runtime_abi_baseline.json`: only `bucle_args_count i64()` and
  `bucle_args_get ptr(i64)` added, from the harvested inventory.
- `docs/references/development/phase_index.md`.

**Validated**

- Dev and Stable LLVM-MinGW release builds, no warnings.
- Every new executable case under exe and JIT in both modes by hand, then through
  the harness: seven arguments covering an empty one, a space, embedded quotes,
  a trailing backslash beside a space, a backslash before a quote, and a
  non-ASCII word read back as 13 UTF-8 bytes, identical across all four lanes in
  all three languages. `t1073` passes its heap-balance lane.
- Dev before the golden refresh: PASCALLI compile parity 109/0, BUBAS frontend
  parity 16/0, BUBAS compile parity 19/0, BUCHAR compile parity 1057/0.
  `--execution jit` parity on the five new cases 5/0.
- Dev after the golden refresh and template repair: BUCHAR compile hardcoded
  `--deep` 1057/0, PASCALLI 109/0, BUBAS 19/0. Idempotence: BUCHAR and BUBAS
  pass; PASCALLI's first run failed when `bucle gen` could not remove a
  non-empty `out/generated/languages/pascalli/parser` directory, a file-system
  error rather than a content difference, and the rerun passed with 76 indexed
  files matching the Stable tree.
- Stable: PASCALLI compile parity 109/0, BUBAS frontend parity 16/0, BUBAS
  compile parity 19/0, BUCHAR compile parity 1057/0;
  `check_runtime_fragments.py` passes.
- `check_runtime_fragments.py` and `check_vocabulary_agreement.py` pass on Dev
  (477 provided symbols across 28 fragments). `harvest_runtime_abi.py
  --check-baseline` still fails on `read_sparse` alone, as before this phase.
- Each cut CLI on Dev and Stable: `run <case> -- <args>` and `run --lto -- <args>`
  match the case golden, and `--lto` is listed by `run --help` and
  `compile --help`.
- `tests/docs/validate_agent_docs.py` and `git diff --check`.

**Remaining risk**

- Nine BUCHAR deep goldens (`t585`, `t761`, `t929`, `t931`, `t932`, `t933`,
  `t951`, `t956`, `t957`) changed in private string-constant suffixes only: each
  is identical to its old golden once those suffixes are normalized, their
  semantic and BIR goldens are byte-identical, and no `bucle_args` symbol reaches
  them. What shifts the uniquing counter by five was not isolated.
- `harvest_runtime_abi.py --check-baseline` still fails on the unowned
  `read_sparse`, deliberately not absorbed.
- The splitter is Windows' convention. A POSIX target receives `argv` split
  already and needs its own door.
- An unpaired UTF-16 surrogate reads back as U+FFFD; `bucle run` refuses a
  program argument that is not valid UTF-8.
- BUBAS implements one of the five shared-string adapters. `COMMAND$` of a
  string operand has no semantic refusal, the gap `CHR$` already has.
- No harness lane drives a cut CLI; that coverage is the by-hand check above.
- Deviation from the phase plan: the template repair above was not in it, and
  was required so the phase's own submit did not revert committed work.
  
