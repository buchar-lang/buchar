<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# L9b — Unit imports, Stage 2: `unit`/`interface`/`implementation`/`initialization`/`finalization` — complete

Nine sub-phases delivered end-to-end (L9b-1 through L9b-9).

**What was built:**

- Grammar + AST: `UnitDeclarationASTNode`, `InterfaceSectionASTNode`, `ImplementationSectionASTNode`; `<start>` accepts both program and unit forms; 5 new keywords.
- BIR: `bir::Module` gains `isUnit` flag and `exportedFunctions` set; `bir_to_llvm.cpp` assigns `InternalLinkage` to unexported defined functions in unit modules.
- Sem context: `unitScopes`, `unitFilePaths`, `unitInitNames`, `unitFinalNames`, `unitInitSet`, `unitFinalSet` added to `Context`; populated by `ModuleResolutionPass`.
- `ModuleResolutionPass`: extracts from `INTERFACE.DECLARATIONS` for `UnitDeclarationASTNode`; program-as-unit backward compat retained.
- `impl_lower_unit`: lowers `UnitDeclarationASTNode`; emits `{name}_init`/`{name}_final`; marks exported symbols; sets `isUnit`.
- `impl_lower_program`: emits `{name}_init` calls after `pascal_strings_init` (guarded by `unitInitSet`) and `{name}_final` before `ret i32 0` (guarded by `unitFinalSet`, reverse order).
- Multi-file exe: `linkObjects` replaces `linkEXE_Windows`; EXE path discovers unit files via `sem.unitFilePaths`, compiles each to `.obj`, links all.
- Test fixtures: `_uses_*` renamed (git mv) to `uses_*`; rewritten as proper unit files; `uses_cycle_error` carries `harness.skip`; goldens captured.
- Dynamic parity (L9b-9): pre-pass bridge in `run_dynamic_pipeline` runs `resolve-uses` before `interpretSemanticPackage`; context preserved across `sem={}`; `lower_unit` op added to dynamic interpreter, validator, and generator; dynamic EXE path compiles units via hardcoded provider pipeline.
- Pipeline parity design rules P1–P6 written into `CLAUDE.md` and `AGENTS.md`.

**Validated:** `run_sem.py` → OK with full dynamic==hardcoded parity. All three modes (`bucle compile --mode dynamic`, `--mode hardcoded`, `pascalli compile`) produce identical exe output.

---
