<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/TOOLCHAIN - link-path hygiene, the explicit target descriptor, and the private MinGW-UCRT sysroot (T1-T3)

**Commit:** `94eec847` (2026-08-24)

`linkObjects()` no longer speaks only MSVC. Three slices of the four-slice
phase landed: T1 (link-path hygiene), T2 (the explicit target descriptor), and
T3 (the MinGW driver and the private sysroot). `DG-TC-A`, `DG-TC-B` and
`DG-TC-C` resolved to MinGW-UCRT as the only program target, `x86-64-v3` as
the default CPU baseline with `--cpu native` opt-in, and the sysroot as a
directory beside the compiler executable, packaged by CMake; the option
analysis moved to `docs/visions.md`. T4 (the release gates) remains open.

**Two prerequisite fixes were needed before any of that, to stand up the new
`llvm-mingw-release-{dev,stable}` presets at all.** `ASTComputer::
setPreserveHandleOnAttach` was declared without `noexcept` and defined with
it - ill-formed C++ that clang-cl tolerated silently and real clang++
correctly rejects, so it was the first thing the from-scratch build hit.
`.vscode/launch.json` had no `PATH` entry for the LLVM-MinGW runtime DLLs
(`libc++.dll`, `libunwind.dll`), so both plain execution and the VS Code
debugger failed with `STATUS_DLL_NOT_FOUND` (`0xc0000135`) against a
correctly-built `buchar.exe`.

**T1.** Every `linkObjects()` argument string is now built into a
`std::vector<std::string>` before any `.c_str()` is taken, closing the
`BUCLE_LIBPATHS` defect where a reused `thread_local` buffer made every `-L`
beyond the first alias the last path. The obsolete `LLD_LINK` diagnostic is
gone; the complete logical link recipe prints at `--verbosity 1`. Concept
4.4's `-lldignoreenv` was deliberately **not** carried forward - it is a
WinLink-only flag, and the GNU-flavour driver this phase ends up using never
reads `%LIB%` in the first place, so passing it is parsed as `-l dignoreenv`
and fails the link outright; the determinism requirement is met by driver
choice instead.

**T2.** The three `getDefaultTargetTriple()` sites and the one
`getHostCPUName()` site in `pipeline.cpp` are replaced by fixed
`kProgramTargetTriple` (`x86_64-w64-windows-gnu`) and `kProgramCpuBaseline`
(`x86-64-v3`) constants, so a generated program's ABI and CPU floor no longer
depend on whichever toolchain happened to build the compiler (concept 3.2).
`--cpu native` / `EmitOptions::cpuNative` is the explicit opt-in the old
silent `getHostCPUName()` default used to be.

**T3.** The driver table registers only `{ lld::MinGW, &lld::mingw::link }` -
`lld::WinLink` was removed outright, not kept behind a flag, per `DG-TC-A`.
CMake (`BUCLE_TARGET_SYSROOT_SOURCE`) packages the sysroot's thirteen files
plus `LICENSE.TXT` into `<exe dir>/lib/targets/x86_64-windows-ucrt/` with a
generated `toolchain.json` manifest describing the triple, CPU baseline,
subsystem, entry point, startup objects, library directories and default
libraries in link order; `linkObjects()` locates it at run time via
`GetModuleFileNameW`, never an environment variable, and fails with a
diagnostic rather than silently if the sysroot is missing or incomplete.

**Files changed.** `include/bucle/compiler/backend/llvm/pipeline.hpp`,
`src/compiler/backend/llvm/pipeline.cpp`, `CMakeLists.txt`,
`CMakePresets.json`, `include/bucle/cli/cmd/compile_engine.hpp`,
`src/cli/cmd/compile_engine.cpp`, `src/tools/bucle/commands/compile_command.cpp`,
`include/bucle/compiler/frontend/ast/ast_computer.hpp`, `.vscode/launch.json`,
and the documentation set (`docs/todo.md`, `docs/visions.md`,
`docs/references/phases/bucle-toolchain.md`).

**Validated.** Full from-scratch configure and build of
`llvm-mingw-release-stable`: 311/311 targets, zero errors.
`t846_map_into_family`, `t308_set_string_key` and `t253_list_insert_remove`
link, run, and match `expected.stdout.txt` byte-for-byte through the packaged
sysroot; import tables carry no `VCRUNTIME140.dll`/`MSVCP140.dll`, only
`api-ms-win-crt-*` API sets and ordinary Windows system DLLs. Full
`buchar`/`pascalli`/`bubas` compile suites, hardcoded strategy: 950 cases, 0
failures. `--heaptrc-trace` and `--cpu native` both link and run correctly
through the new path. `tests/docs/validate_agent_docs.py` clean.

**Remaining risk.** T4 (the release gates) is open: no automated
import-table audit, no CPU-baseline instruction scan, no clean-machine
Windows Sandbox validation - see `docs/todo.md` and
`docs/references/phases/bucle-toolchain.md`. The `clang-cl-release
(buchar/stable)` preset now routes through the same MinGW-only link path but
could not be validated on this machine: its own CMake compiler sanity check
fails independent of this change (`CMAKE_MT-NOTFOUND`, a missing Windows SDK
manifest tool in this shell environment), so that host-toolchain path is
unverified, though the changed code itself does not depend on which
toolchain built the compiler.
