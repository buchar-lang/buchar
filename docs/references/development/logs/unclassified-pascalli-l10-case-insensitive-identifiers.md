<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli L10 — Case-insensitive identifiers

**Commit:** pending

Flipped PASCALLI's identifier name policy from case-sensitive to
case-insensitive (`languages/pascalli/manifest.json`
`lexer.identifiersCaseSensitive`, `languages/pascalli/sem/pascalli_sem.json`
`namePolicy.caseSensitive`: `true -> false`), regenerated and resubmitted the
lexer and sem artifacts (`bucle gen`/`bucle submit --what lexer|sem`), and
regenerated all PASCALLI sem goldens. PASCALLI now matches traditional Pascal
and stands as BUCLE's worked example of a case-insensitive language in
deliberate contrast to case-sensitive BUCHAR — and resolves the
`Integer`/`integer` symbol-key mismatch noted in L9c-pre by design, since
`canonicalize_name` already lowercases when `caseSensitive == false`.

While unblocking this change, found and fixed a latent core parity bug:
`run_hardcoded_pipeline` (`src/compiler/sem/execution.cpp`) never actually
populated `sem::Context::identifiersCaseSensitive` from the language's
contract at runtime — the conditional path that would have done so was gated
behind `options.semanticContractPath`, which the hardcoded-mode call sites in
`compile_engine.cpp` never populate, silently defaulting the field to `true`.
This was previously masked because PASCALLI's old policy also happened to be
`true`; flipping it to `false` exposed the gap (BUCHAR has the same latent gap,
also currently masked by its `true` policy). Fixed per the developer's chosen
design — Option 2, no runtime semantic-contract I/O — by adding a generic
`registerLanguageNamePolicy`/`findLanguageNamePolicy` registry to
`bucle::sem` (`include/bucle/compiler/sem/package.hpp`,
`src/compiler/sem/package.cpp`, modeled on the existing
`registerSemStateHook` pattern), with PASCALLI registering its compiled-in
policy from `get_pascalli_semantic_package().namePolicy` inside the
handwritten `registerPascalliSemExtensions()`
(`languages/pascalli/sem/src/json_hooks.cpp`). `run_hardcoded_pipeline` now
looks up the policy by language key — zero runtime JSON I/O, single compiled-in
source of truth.

Added `tests/pascalli/sem/case_insensitive_identifiers` proving
case-insensitive resolution within a single scope (a function `Double` called
as `double`/`DOUBLE`, and its parameter `Value` read back as `value` inside
the body) — deliberately avoiding cross-function global-`var` access, which
PASCALLI currently lowers as per-function locals (a separate, pre-existing
characteristic unrelated to case-sensitivity).

Validated: rebuilt (`clang-release-win`); `update_golden_sem.py` regeneration
of all PASCALLI sem goldens produced zero dynamic/hardcoded parity warnings;
full `run_sem.py` returns `OK`.

**Follow-up — closed the same gap in BUCHAR and BUBAS:**

- **BUCHAR**: registered its compiled-in policy
  (`get_buchar_semantic_package().namePolicy`) in
  `registerBucharSemExtensions()` (`languages/buchar/sem/src/json_hooks.cpp`),
  identical to PASCALLI — BUCHAR already has a generated `package.cpp`/
  `get_buchar_semantic_package()`. Validated: rebuilt; full
  `tests/buchar/harness/run_compile.py` parity harness returns `OK`.
- **BUBAS**: `sem.enabled` is `false` in `languages/bubas/manifest.json`, so
  `bucle gen` never produces a compiled-in `SemanticPackage` for it (no
  `get_bubas_semantic_package()` exists). Per the developer's chosen approach
  (Option 1), registered a hand-maintained literal —
  `registerLanguageNamePolicy("bubas", {false, "ascii"})` — directly in
  `languages/bubas/sem/src/json_hooks.cpp`, with an explicit comment marking
  it as deliberately UNLINKED from `languages/bubas/sem/bubas_sem.json`'s
  `namePolicy.caseSensitive` and warning that the two must be kept in sync by
  hand to preserve dynamic == hardcoded parity, until BUBAS sem generation is
  enabled and this can be sourced from a real compiled-in package the same way
  BUCHAR/PASCALLI do. Validated: rebuilt; `run_bubas_compile.py` returns `OK`.
