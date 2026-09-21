<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Dynamic semantic JSON interpretation (commit 02211ba)

* Implemented semantic JSON loader and interpreter in `bucle.exe`.
* `bucle --mode dynamic` loads `manifest.json`, follows `sem.main`, and interprets the semantic JSON package.
* Extended semantic execution: `dynamic` mode uses interpreted semantic JSON; `hardcoded` mode uses native C++ semantic passes.
* Added Pascalli JSON semantic hook registration and native hook implementations.
* Side-by-side comparison on focused sample confirmed semantic tables, BIR, LLVM IR, and executable output match between dynamic and hardcoded modes.
