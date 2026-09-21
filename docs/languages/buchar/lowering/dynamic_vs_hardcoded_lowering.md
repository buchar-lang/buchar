<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Dynamic vs Hardcoded Lowering

BUCHAR dynamic and hardcoded lowering paths must produce identical BIR, LLVM IR,
objects, executables, and program output for supported features.

## Parity Points

* `buchar_lower.json` is the canonical node-to-op contract for both paths.
* Tier C op implementations in `lower_ops.cpp` are shared in intent by both
  dynamic dispatch and generated hardcoded calls.
* Runtime helper names are registered through BUCHAR's language runtime.
* The compile parity harness exercises both modes for every discovered case.

## Required Validation

After lowering changes, run:

```text
bucle gen --language buchar
bucle submit --language buchar --what lowering
cmake --build --preset build-llvm-mingw-release-stable
python tests/harness/test.py run buchar compile --strategy parity --build stable
```

Use the release/stable or release/dev presets required by the active workflow.
Do not validate BUCHAR with debug presets.
