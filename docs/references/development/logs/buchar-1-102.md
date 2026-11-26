<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-102 - `write` and `flush()`: a progress line on standard output

**Commit:** `694ad75e` (2026-11-25)

**Kind:** feature-implementation

**Features:** buchar:built-ins.output-and-input

The downstream report `2026-11-25-pump-probe-no-progress-line` asked for a
progress line: one status line, rewritten in place while a long run works.
BUCHAR could not write one. `print` always ended the line, and nothing flushed
standard output. A console showed each write at once, but through a pipe or a
file the output was fully buffered and arrived at exit. The project worked
around it by opening the Windows console device `CONOUT$` as a file at every
update. Reproduced with the 0.1.200 image the report names.

## What changed

- **DG-1-102-A, resolved (A).** Two builtins. `write(...)` is `print` without
  the line end: it takes the same values, separates them the same way and
  refuses the same types. `flush()` flushes standard output and answers
  nothing. Standard error stays out of the phase. The gate's record and its
  three rejected options are in `docs/languages/buchar/decisions.md`.
- **`write` reuses core's existing `BuiltinKind::Write`.** PASCALLI's `write`
  lowers through `impl_lower_call_stmt` and never reaches
  `emit_std_function`, so BUCHAR's `write` can share the print arm there,
  which leaves out `PrintNewline`. A language that maps `Write` but names no
  `PrintNoEol` writer gets nothing from that arm, rather than a print with a
  line end.
- **`flush()` is a new nullary kind, `FlushOutput`, Tier B like the clocks.**
  `buchar_lower.json` names `bucle_stdout_flush`, and the arm calls
  `ensure_fn`, so the call is never marked pure. The function joins the core
  console fragment, `bucle_console_rt.c`, through a new platform function,
  `bucle_rt_stdout_flush`. That function calls `fflush(__acrt_iob_func(1))`,
  and both names were already on the allowed CRT list. Under the JIT,
  `__acrt_iob_func` resolves through the named `ucrtbase.dll` generator, so it
  reaches the same `FILE` the host `printf` thunk writes to.
- **`print()` ends the line.** Folded in at the maintainer's direction. With
  no operands, `emit_std_function`'s empty-argument guard returned before the
  print arm, so `print()` wrote nothing. A program ending a line it had built
  with `write` stayed on that line, and Python's empty `print()` produced no
  empty line. A no-operand `Print` now writes `PrintNewline`. `write()` with
  no operands still writes nothing. No existing case called `print()`, so no
  other golden moved.
- **Semantics.** B0057 covers `write` in its own words: `'write' cannot write
  a value of type '...'`. The no-argument rule B0056 covers `flush`
  (`'flush' expects no arguments, got 1`), so a handle passed by mistake is
  refused rather than evaluated and dropped.

## Coverage

- `t1487_write_and_flush` writes several values, a loop that builds one line,
  `flush()`, a `print()` that ends a written line and one that prints an empty
  line, an enumeration, a `complex`, a `char`, and a last write with no line
  end. `t1488_write_refuses_aggregate` checks that a tuple and a list are
  refused. `t1489_flush_takes_no_arguments` checks that `flush(1)` is
  refused.
- `tests/runtime/check_buchar_flush.py` is new. The compile harness reads
  output as text after exit, so it cannot see a lone carriage return, a
  missing last line end, or a flush. The checker reads a running program's
  stdout pipe in three domains: the `--emit exe` executable, and `bucle run`
  in hardcoded and in dynamic mode. It checks:
  - the exact bytes;
  - that a flushed write arrives while the program waits for input;
  - that the same program without `flush()` delivers nothing until it exits.
    This control is what makes the second check mean something.
- The guide's *Output and input* section shows `write` and `flush()`, from
  `ai100` and from a region of `t1487`.

## Files changed

- **Core:** `include/bucle/compiler/sem/builtin.hpp`,
  `src/compiler/sem/helpers.cpp`, `src/compiler/sem/ops/sem_ops.cpp`,
  `src/compiler/lowering/ops/lower_ops.cpp`,
  `src/compiler/backend/runtime/fragments/bucle_rt_platform.h`,
  `src/compiler/backend/runtime/fragments/bucle_console_rt.c`,
  `src/compiler/backend/runtime/runtime_fragment.cpp`,
  `src/compiler/backend/runtime/bucle_abi.json`.
- **BUCHAR:** `languages/buchar/sem/buchar_sem.json`,
  `languages/buchar/lowering/buchar_lower.json`,
  `languages/buchar/sem/src/json_hooks.cpp`.
- **Tests:** the three cases above, `ai100_output_and_input`,
  `tests/runtime/check_buchar_flush.py`, and
  `tests/runtime/runtime_abi_baseline.json` (one row, `bucle_stdout_flush`).
- **Documentation:** the guide master and the feature catalogue,
  `decisions.md`, `python_tooling_reference.md`, and `docs/todo.md`, which
  loses this phase and gains `BUCHAR/1-103`.

## Generated files regenerated

- `bucle gen` for BUCHAR, PASCALLI and BUBAS with a freshly built Stable
  `bucle`, before the first Dev build. The Dev binary predated 30 integration
  commits. After the Dev build, generation was repeated with the Dev binary.
- `bucle submit --language buchar --what all` wrote three products: the
  semantic `package.cpp`, the lowering `package.cpp` and
  `lowering_engine.cpp`, each carrying only the new JSON entries.
- The guide, the BUCHAR status page and the phase index were regenerated.

## Validated

- Dev and Stable builds: no warnings.
- Dev, complete suites. Compile under `parity --deep`: BUCHAR 1926 passed,
  PASCALLI 379 passed, BUBAS 152 passed. Frontend under `parity`: BUCHAR 210
  passed, PASCALLI 93 passed, BUBAS 33 passed. Stable, BUCHAR compile under
  `parity`: 1926 passed.
- The three new goldens were written by `update --write-missing`, which is
  parity-gated, and then converted to LF.
- `check_buchar_flush.py`: every property holds on Dev and on Stable.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: passed.
  `test.py diagnose --build dev`: all six suites and regeneration idempotence
  passed.
- Runtime audits: `check_runtime_fragments.py`, `check_runtime_abi.py`,
  `check_vocabulary_agreement.py` and `check_runtime_ownership.py` passed.
  `harvest_runtime_abi.py --check-baseline` reported exactly one new row,
  `bucle_stdout_flush`, which was recorded.
- `validate_agent_docs.py`, `decision_routes.py --check`,
  `render_snippet_docs.py --check` and `git diff --check`: clean.
  `check_license_headers.py` raises only the `t1429` `run_serial` finding,
  which predates this phase and is queued as `OTHER/HARN-15`.

## Remaining risk

- **Standard error is still unreachable,** and runtime errors still go to
  standard output. A program whose output is redirected to a log gets its
  progress line in the log too.
- **The flush is not tested on a real console.** On a console, each write is
  already shown at once, and only the pipe case is asserted.
