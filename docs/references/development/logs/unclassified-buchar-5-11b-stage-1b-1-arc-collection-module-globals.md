<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11b Stage 1b-1 — ARC-collection module globals (export variables)

**Commit:** (pending, 2026-07-12)

The headline "export/share variables" slice: a module can now export a `list[T]` or `set[T]`
**global variable**, and any importer (another module or the main program) reads it across the
boundary. `module store; var data: list[int] = list[int](10,20,30)` → importer `print(data.len)`
→ `3`; `var mine: list[int] = data; mine.append(99)` grows the clone to `4` while `data.len`
stays `3` (DG-5-R read/borrow + value-decl deep-clone verified). Full hardcoded == dynamic.

**Storage lowering** (`languages/buchar/lowering/src/lower_ops.cpp`,
`lower_module_program`). `classify` maps `List`/`HashSet` to the existing ARC-pointer class
(alongside `String`): a single owning heap pointer, constructed by the deferred-init thunk in
`<module>_init` (lower the constructor expression, store the pointer) and `arc_release`d in
`<module>_final`. The `DeferredGlobalInit::isString` flag/field was renamed `isArcPtr` to reflect
the widened meaning. The sem gate `is_global_storable` (module_resolution_pass.cpp) admits
`List`/`HashSet`, so the importer materialises and injects them instead of diagnosing.

**Pre-existing lifecycle bug fixed (folded in).** A module with value-globals but without *both*
explicit `initialization:`/`finalization:` blocks linked to undefined `<mod>_init`/`_final`: the
importer always calls both (validate_module_structure widens unitInit/FinalSet for any value
decl), but the empty-lifecycle synthesis was gated on `unitInitSet`, which is empty when the
module is compiled standalone as a unit (P4). Now also synthesized when the module created any
global (`anyGlobalCreated`). t74/t234 pass only because they carry both explicit blocks; a scalar
global with no blocks now links (verified).

**Tests.** t317_module_collection_global (list+set globals, no explicit blocks, importer reads +
independent clone; hardcoded == dynamic, prints 3/4/4/3). t315 repointed to a still-gated
value-composite global (`tuple[int,int]`) — the sem gate still fires there, parity-clean.

**Deferred (see `docs/todo.md` 5-11b):** Stage 1b-2 value-composite globals (static array / tuple
/ record / dynarray — address-only value storage, not a single ARC pointer); PASCALLI walker;
Stages 2-4 (records need module-level `type` grammar). Full run_compile.py, run_sem.py,
check_regen_idempotence.py green.
