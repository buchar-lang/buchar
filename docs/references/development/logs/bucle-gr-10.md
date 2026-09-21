<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/GR-10 - deterministic generator output regardless of host toolchain

**Commit:** `1c997739` (2026-08-24)

Found while validating `BUCLE/TOOLCHAIN`: `bucle gen`/`bucle submit` regenerated
33 Stable-tree files across buchar, pascalli, and bubas with no functional
change but a different byte order, purely depending on whether `bucle.exe` was
built with MSVC STL (clang-cl) or libc++ (the self-hosted LLVM-MinGW build).
Reproduced deterministically per binary (3 identical `gen` runs each) but
differently across the two toolchains - never ASLR/pointer-hash noise.

**Root cause.** Four emitters in `src/gen/` walked a `std::string`-keyed
`std::unordered_map` directly to produce generated text: `dispatchExpr`/
`dispatchStmt`/the exec-method loop and the dyn-lower `package.cpp` builder in
`emit_lower_package.cpp` (`LoweringPackage::nodeHooks`); the terminator table,
precedence-override table, variant-format table, and operator-precedence-table
builder in `emit_fmt_package.cpp` (`FmtPackage::hooks`/`nodePrecedenceOverrides`/
`variants`/`operatorPrecedence`); and the callee-index build in
`emit_parser_rules.cpp` (`IRProgram::byName`). A `std::unordered_map`'s
iteration order is standard-library-implementation-defined, so the emitted
text's byte order silently depended on which toolchain built `bucle.exe`.
`nlohmann::json::items()` calls throughout the same files were not affected -
`json::object_t` is a `std::map`, already deterministically ordered.

**Fix.** Added `bucle::gen::sorted_by_key()` (a small template in
`gen_common.hpp`) that copies an `unordered_map<string, V>` into a
`vector<pair<string, V>>` sorted by key; every affected iteration site now
walks that instead of the raw map. `emit_lower_package.cpp` keeps its own
bespoke (pre-existing, already-validated) `sortedNodeHooks()` rather than
being switched to the shared helper, to avoid unrelated churn on code already
proven correct.

**Files changed.** `include/bucle/gen/gen_common.hpp`,
`src/gen/emit_fmt_package.cpp`, `src/gen/emit_parser_rules.cpp`,
`src/gen/emit_lower_package.cpp` (comment only - already fixed while
diagnosing this).

**Regenerated and resubmitted** (one-time resort against the old,
toolchain-dependent committed order): 33 files across
`languages/{buchar,pascalli,bubas}/{fmt,lowering,parser}/`.

**Validated.** Two consecutive `gen`+`submit` cycles for all three languages
produce byte-identical output (full `diff -rq` over `languages/`, zero
differences) - confirms determinism independent of run, not just of the fix
compiling. Full clean rebuild after resubmission: 0 errors. Full
`buchar`/`pascalli`/`bubas` compile suites, hardcoded strategy, on the rebuilt
binaries: 950 cases, 0 failures - unchanged from before the fix.

**Remaining risk.** Not swept: `src/gen/emit_sem_passes.cpp`,
`emit_ast_nodes.cpp`, `emit_init_wiring.cpp`, `emit_tools.cpp`, and
`emit_code_parser.cpp` were not audited for the same pattern - only the three
files already proven to reorder output were fixed. Not verified against an
actual MSVC-STL (clang-cl) build on this machine, since that preset's own
environment issue (`CMAKE_MT-NOTFOUND`) blocks configuring it here; determinism
was confirmed by two runs of the *same* (LLVM-MinGW) binary rather than by
comparing outputs across both toolchains directly.
