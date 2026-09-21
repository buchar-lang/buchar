<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11c G1 — Named-type references in cross-module signatures & globals (DimName materialisation)

**Commit:** (pending, 2026-07-13)

First phase of the 5-11c cross-module gap closeout. A gap audit (2026-07-13) traced
several apparently-unrelated defects to **one** root cause: a named type (record /
alias) reference parses as a **`DimNameASTNode`** in *every* annotation position
(`var x: Point`, a `def` parameter `p: Point`, a return `-> Point`), whereas a
builtin parses as `PrimitiveTypeASTNode`. `materialize_type_spec` had no
`DimNameASTNode` arm, so a bare named type returned `nullptr`.

- **Fix:** one `DimNameASTNode` arm in `materialize_type_spec`
  (`languages/buchar/sem/src/module_resolution_pass.cpp`) — read `name`,
  `lookup_named_type` — mirroring the existing PrimitiveType non-builtin fallback.
- **Delivered:** (a) exported named-type **globals** now carry a real
  `declaredType`, so **direct field read of an imported record global** works
  (`origin.x` → previously printed nothing; **Gap D fixed**, subsumes roadmap G2);
  (b) a named/record **parameter** crosses a boundary (`def sumxy(p: Point)` called
  from the importer).
- **Discovered + gated:** by-value **aggregate RETURN** (record / tuple / static
  array) is broken cross-module — it returns only the first register-width
  (`3,0`) or IR-verify-fails (`{ i64, i64 }`), because the importer's materialised
  call site and the separately-compiled unit function disagree on the sret ABI
  (the same shape returns fine **in-file**). To avoid trading a clean diagnostic for
  a miscompile, `materialize_function_signature` keeps a **targeted gate**: a
  Record/Tuple/StaticArray return type → `nullptr` → diagnosed. The real ABI fix is
  roadmap **G1b**. The stale `diagnose_nonscalar_export` message was updated to
  reflect that aggregate params/globals cross but aggregate returns do not yet.

**Files changed:** `languages/buchar/sem/src/module_resolution_pass.cpp` (DimName
arm; aggregate-return gate in `materialize_function_signature`; accurate diagnostic
message). **Regenerated:** no (hand-written source). **Tests:** t327 (imported record
global field read), t328 (record param), t329 (aggregate-return still gated —
mirrors t315's import-time-diagnostic pattern to stay parity-clean). **Validated:**
full BUCHAR `run_compile.py` (both modes green incl. new), `run_sem.py`, dev release
build. **Remaining risk / next:** G1b (aggregate-return sret ABI) is the last piece
of the record cross-module story; G3 (dynarray globals), G4 (PASCALLI parity), G5
(function-typed values), G6 (Vector/Matrix, blocked on 5-8) remain per the 5-11c
roadmap.
