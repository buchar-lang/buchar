<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lowering stable promotion — Phase D (`bucle submit --what lowering`)

* Ran `bucle submit --language pascalli --what lowering --clean=false` — promoted
  generated `package.hpp` and `package.cpp` into `languages/pascalli/lowering/`
  without disturbing the 11 existing stable files.
* Updated CMakeLists.txt: introduced `_PASCALLI_LOWER_ROOT` (mirrors `_SEM_ROOT`
  pattern); `package.cpp` and its include path are compiled from `_PASCALLI_LOWER_ROOT`
  whenever the file exists (existence-guarded — clean clones without prior gen/submit
  still build).
* After submit, `LOWER_SOURCE=Stable` now gets the pre-built package (skips JSON
  loading) with no need to use Dev mode.
* Validated: `run_sem.py` → OK (23 tests, Stable mode with promoted package.cpp).
