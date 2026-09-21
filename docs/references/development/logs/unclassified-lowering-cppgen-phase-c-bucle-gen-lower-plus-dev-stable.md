<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lowering cppgen — Phase C (`bucle gen lower` + Dev/Stable source selection)

* Added `LowerEmitOptions` / `LowerEmitResult` / `emit_lower_from_package` emitter
  in `include/bucle/cppgen/emit_lower_package.hpp` + `src/core/cppgen/emit_lower_package.cpp`.
  Generates two files into `outRoot`:
  * `include/bucle/langs/<lang>/lowering/package.hpp` — declares `get_<lang>_lowering_package()`
  * `src/package.cpp` — builds `LoweringPackage` from compiled-in data; auto-registers
    via `registerPrebuiltLoweringPackage` so `runLoweringPipeline` skips JSON loading
* Added `PrebuiltLoweringPackageFn` registry to `bucle_lower` (`execution.hpp/cpp`):
  `run_dynamic` checks for a pre-built package first and uses it if present, falling
  back to JSON loading otherwise.
* Added `bucle gen lower --language <lang>` subcommand to `gen_command.cpp`
  (mirrors `bucle gen sem`; triggered by `sub == "lower"` or `--lower ON`).
* Added `BUCLE_LANG_<LANG>_LOWER_SOURCE=Dev|Stable` CMake variable (default: Stable).
  In Dev mode the generated `package.cpp` is compiled into the Pascalli provider adapter
  and its include dir is added to the target.
* Added `emit_lower_package.cpp` to `bucle_cppgen`; added `bucle_lower` link dep.
* Validated: `bucle gen lower --language pascalli` generates two files; build succeeds
  in both Stable and Dev modes; `run_sem.py` → OK (23 tests) in both modes.
