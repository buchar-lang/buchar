<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# CLI/RUN-COMMAND - In-memory whole-program execution with LLVM ORC/LLJIT

**Commit:** `74555009` (2026-08-05)

Added `run` to `bucle`, `buchar`, `pascalli`, and `bubas`. The command compiles
one main source plus discovered units through the existing semantic/BIR/LLVM
path, transfers the owning LLVM modules to one ORC `LLJIT` symbol domain, runs
initializers, calls the generated zero-argument `i32 main()`, runs deinitializers
after a normal return, and propagates the program status without emitting a
compile artifact. Fused BUCLE supports dynamic and hardcoded modes; generated
cut CLIs remain hardcoded-only.

The backend is language-neutral. Dynamic dependency units still use the
hardcoded provider per P4, unit runtime definitions retain P5 linkage, and the
selected `-O` level controls ORC native code generation. Windows formatted I/O
is bridged explicitly to the host UCRT for `printf`, `scanf`, and `snprintf`;
this prevents ORC process lookup from selecting legacy `msvcrt` behavior that
differs from the CLI host.

The shared harness now accepts `--execution exe|jit`. JIT mode preserves the
ordinary compile/deep observations but obtains stdout, stdin behavior, runtime
status, and timeouts through `bucle run`. Existing CLI banners are flushed before
program output. Arguments and `--heaptrc-trace` remain intentionally outside
this phase.

**Files changed:** CMake ORC wiring; shared compile/run and LLVM JIT backend
headers/sources; fused `run` command and registry; tools generator emitter plus
`main`, `run_command_header`, and `run_command_impl` templates; generated cut
CLI `main.cpp` and `run_command.{hpp,cpp}` for BUCHAR, PASCALLI, and BUBAS;
shared harness model/CLI/process and language adapters; CLI/architecture docs;
and this record.

**Generated files regenerated:** all three language products were regenerated
and submitted through the indexed workflow. Each stable index gained the two
generated cut-command files: BUCHAR now has 61 indexed files, PASCALLI 76, and
BUBAS 47. Final Dev/Stable equivalence and two-cycle idempotence pass for every
language.

**Validated:** Dev and Stable release presets configure and build completely.
All four `run --help` surfaces pass. Cut hardcoded smoke execution passes for all
three languages; fused dynamic execution passes; unit/import, stdin, runtime
error, symbolic-log, and empty-directory artifact probes pass. Complete JIT
parity passes PASCALLI 91/91, BUBAS 15/15, and BUCHAR 540/540. Complete native
executable parity passes the same 646 cases. Aggregate diagnostics pass all
frontend/compile suites and regeneration checks. Python byte-compilation,
documentation-policy validation, JSON parsing, and `git diff --check` pass.

Interim failures were resolved and retained in the validation record: the first
Dev configure lacked generated Dev products; the initial BUBAS JIT gate exposed
missing/legacy Windows CRT formatted-I/O resolution in three cases; a generated
cut header initially lacked `<memory>`; and two over-parallel build invocations
timed out before bounded reruns completed. No final validation failure remains.

**Remaining risk:** execution is deliberately in-process. A program calling
`exit`, crashing, corrupting memory, or changing process-global CRT state can
terminate or affect the CLI/harness process, and deinitializers cannot run after
abnormal termination. This is the accepted safety model. Program `argv` and
heap-trace linkage are not implemented.
