<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR 5-1b — BIR global variables and cross-module variable access

**Commit:** pending

Completed the cross-module symbol story `5-1` deferred: exported `let`/`var`
top-level declarations now resolve to real, linkable BIR `Global` storage, so
importing modules can read (and, for `var`, write) them — mirroring Python's
`module.attr` access. Per the confirmed decision gate: both `let` and `var`
are exportable (B); constant-foldable scalar initializers become data-section
LLVM initializers, everything else (currently `string`) becomes a
zero-initialized global plus a one-time runtime assignment in `<module>_init`
and an `arc_release` in `<module>_final` (A); multi-import dedup reuses the
existing `unitInitSet`/`unitFinalSet` machinery (A).

Key changes: added `Global`/`GlobalInit`/`isExternalDecl` to BIR core
(`module.hpp`, replacing the `// TODO: globals` placeholder) and
`createGlobal`/`createExternalGlobal` to `Builder`; added generic `symToGlobal`
to `LoweringContext` and extended `ensure_slot` to resolve global-backed
symbols via `Op::GlobalAddr` — giving load/store/assign transparent global
support with zero changes to `impl_load_symbol_value`/`impl_lower_assign`
(parity-by-construction); `bir_to_llvm.cpp` materializes external decls as
definition-less `ExternalLinkage` globals and real globals per the P5 linkage
rule. In BUCHAR's `lower_ops.cpp`, `predeclare_external_function_stubs` now
also bridges `Variable` symbols to externs, and `lower_module_program` was
rewritten to lower module-level `let`/`var`/grouped declarations to `Global`s
directly (constant-folding scalars, deferring everything else as
prelude/epilogue thunks spliced into `<module>_init`/`<module>_final`).
`validate_module_structure` now gates `unitInitSet`/`unitFinalSet` on the
presence of module-level value declarations, not just explicit lifecycle
blocks, so ARC-managed globals always get construction/release functions.

New test `t74_module_globals` exercises a constant-folded `let`, a mutable
`var` mutated via an internal `def`, and an ARC-managed `let: string`, with
`initialization:`/`finalization:` ordering (`expected.stdout.txt`:
`counter / 10 / 3 / 7 / 7 / 7`).

**Validation:** clean release build; `run_compile.py` 65/65 OK (new
`t74_module_globals` plus `t70_import_symbols`/`t71_import_lifecycle`,
dynamic==hardcoded parity holds — P6/LA6).

**Remaining risk:** only scalar and `string` types are supported for
cross-module storage (compound types raise a clear lowering error; extending
them is future work if a use case arises).

---
