<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/TOOLCHAIN-ROOT-1 - the presets read the toolchain from two environment variables

**Commit:** `ca4c94a4` (2026-11-26)

**Kind:** fix

`CMakePresets.json` named `E:/Code/llvm-mingw-built-full` and `E:/Code/msys64`
on 22 lines, and `.vscode/launch.json` named them on 10, so nobody could
configure without editing a tracked file. The README and the build howtos said
a local `CMakeUserPresets.json` could override the paths. It could not: CMake
refuses a user preset that reuses a tracked preset's name as
`Duplicate preset`.

DG-TOOLCHAIN-ROOT-1-A resolved this as **(A)**. The presets read
`BUCLE_LLVM_MINGW_ROOT` (the SDK) and `BUCLE_MSYS2_ROOT` (Ninja and Python).
The record is in `docs/decisions/build.md`. The two release presets keep their
names and their structure. Only the path prefix changed.

## Change

- **Presets and launch configurations.** Every `E:/Code/llvm-mingw-built-full`
  is now `$env{BUCLE_LLVM_MINGW_ROOT}`, and every `E:/Code/msys64` is now
  `$env{BUCLE_MSYS2_ROOT}`. In `.vscode/launch.json` they are spelled
  `${env:...}`. Set to the old paths, the variables expand to byte-identical
  cache values, so existing build trees reconfigure without a cache reset.
- **An unset variable is named before `project()`.** CMake expands an unset
  `$env{}` to an empty string, which turns the compiler into `/bin/...`. Before
  `project()`, `CMakeLists.txt` now checks `CMAKE_MAKE_PROGRAM`,
  `CMAKE_C_COMPILER` and `CMAKE_CXX_COMPILER`. If one is an absolute path that
  does not exist, configuration stops with a message naming both variables and
  their current values. A bare program name is left for CMake to resolve.
- **The tools that read the toolchain out of the presets expand the macro.**
  They are `check_gr0_configure_baseline.py`, `check_onemkl_provider.py` and
  `build_superlu_provider.ps1`. Each expands `$env{NAME}` and `$penv{NAME}`
  from its own environment, and names the variable when the resolved path is
  missing.
- **Documentation.** These pages now say how to set the two variables and drop
  the same-name override that never worked:
  - `README.md`;
  - `docs/howto/build_buchar.md`, in the prerequisites and the troubleshooting;
  - `docs/howto/build_the_llvm_mingw_sdk.md`;
  - the opening of `llvm_mingw_toolchain_setup.md`.

  The SDK howto keeps `E:/Code` as its worked example. The setup record's
  `E:\Code\llvm-mingw` commands describe a separate downloaded package and
  are unchanged.

## Housekeeping: what the build prints

Requested by the maintainer while `CMakeLists.txt` was open.

- **No phase code reaches the build log any more.** Seven printed texts carried
  one:
  - the parser-fixture build comment;
  - the SuperLU index-width error;
  - two install-image errors and the oneMKL file-list error;
  - the two CPack signing errors in `cpack_sign_payload.cmake`.

  Each now reads as the same sentence without the code. Comments that cite a
  phase are untouched, because they are never printed.
- **The two direct-solver adapters print one vocabulary.**
  - At configure time, SuperLU and oneMKL PARDISO now print
    `BUCHAR direct solver adapter <name>: building from <root>` or
    `...: not built (<VAR> is unset)`.
  - At build time, both print
    `Building direct solver adapter <name> -> <dll>`.
  - Every oneMKL root error now opens with `BUCHAR_ONEMKL_ROOT=<root>`, as
    SuperLU's already did.

  SuperLU keeps its version in both lines. oneMKL has no version source.
  `docs/howto/build_direct_solver_providers.md` quotes the two "not built"
  lines and is updated with them.

## Files changed

- `CMakePresets.json`
- `.vscode/launch.json`
- `CMakeLists.txt`
- `tests/harness/python/check_gr0_configure_baseline.py`
- `tests/providers/check_onemkl_provider.py`
- `src/scripts/windows/providers/build_superlu_provider.ps1`
- `README.md`
- `docs/howto/build_buchar.md`
- `docs/howto/build_the_llvm_mingw_sdk.md`
- `docs/references/development/llvm_mingw_toolchain_setup.md`
- `providers/onemkl/onemkl.cmake`, `src/scripts/windows/packaging/cpack_sign_payload.cmake`,
  `docs/howto/build_direct_solver_providers.md`: the housekeeping
- `docs/decisions/build.md`: DG-TOOLCHAIN-ROOT-1-A appended
- `docs/todo.md`: the phase and its gate row removed
- `docs/references/development/logs/bucle-toolchain-root-1.md`

## Generated files regenerated

- No tracked generated file changed.
- `out/generated/` was regenerated for buchar, pascalli and bubas before the
  first Dev build.
- `out/docs/phase_index.md` was regenerated.

## Validated

- **Unset variables.** `cmake --preset llvm-mingw-release-stable` into a
  scratch binary directory stopped at the new check. The message named
  `CMAKE_MAKE_PROGRAM` as `/mingw64/bin/ninja.exe` and both variables as empty.
- **Set variables.** Both release presets reconfigured their existing trees
  with the variables set to the old paths. No cache reset, no warning. The
  compiler, Ninja, Python, `LLVM_DIR` and sysroot entries matched the earlier
  values exactly.
- **Builds.** `build-llvm-mingw-release-stable` and
  `build-llvm-mingw-release-dev` both exited 0 with 0 warnings.
- **gr0 configure regression.** `check_gr0_configure_baseline.py` passed the
  Stable, Dev and both mixed configures with the variables set. With them unset
  it exited 2 and listed the unresolved paths.
- **oneMKL checker.** `toolchain_clang()` resolved to the existing SDK
  compiler. The lane itself skipped because no oneMKL SDK is named.
- **SuperLU script.** It parses with 0 errors, and its expansion expression
  resolved the Stable preset's compiler to an existing file. The full script was
  not run, because it fetches and builds SuperLU.
- **Harness.** `t308_set_string_key` passed parity on Dev and on Stable,
  including `--emit exe` through the env-derived sysroot.
- **Housekeeping, codes.** Rescanning every `message()`, `COMMENT` and
  `echo` text in the three CMake files found no phase or gate code. The only
  hits were `UTF-8` and `IA-32`.
- **Housekeeping, adapter lines.** Stable, with both adapter roots set,
  printed both "building from" lines. Dev, with neither set, printed both
  "not built" lines. Both trees' `build.ninja` carry the new build
  descriptions, and both presets rebuilt with exit 0 and 0 warnings.
- **Housekeeping, oneMKL errors.** Three fake oneMKL roots, configured into
  scratch binary directories, produced the three reworded errors.
- **Housekeeping, CPack.** The two signing errors were not triggered. Their
  text changed only by dropping the code.
- **Documentation checks.** `decision_routes.py --check` passed.

## Remaining risk

- **The maintainer's machines need the two variables set once.** Use `setx`
  with forward slashes, then restart the terminals and VS Code. Until then,
  configuring fails at the new check.
- **A configure with the variables unset poisons the cache.** It writes the
  empty-prefix values into the existing tree's cache. That includes a VS Code
  CMake Tools auto-configure started before `setx` took effect. The next
  correct configure then sees a changed compiler and resets that tree's cache,
  which forces a full rebuild.
- **A backslash spelling of the same path also resets an existing tree.**
  CMake compares the compiler path as text.
- **Not run:** the full SuperLU script and the oneMKL lane, as above.
- **Not run:** the complete harness suites. The compiled output is unchanged
  because the cache values are identical.
