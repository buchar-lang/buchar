# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Ongoing

To be specified 

---

## Planned

### Array type in Pascalli — infrastructure complete (F-4 done)

Purpose: validate the completed infrastructure. Adding `array[low..high] of T`
must require only `.bgsyn` + three JSON contract files — no handwritten C++.

#### Phase E-0 — BIR GEP wiring
Verify/complete `Builder::gep`, `Builder::typeArray`, `Op::GEP` wiring in
`bir_to_llvm.cpp`. Gate: build clean, `run_sem.py` OK.

#### Phase E-1 — Grammar + AST
Add `array`, `of`, `..` to grammar and lexer. Add `ArrayTypeSpecificationASTNode`
(children: `ELEMENT_TYPE`, `LOW`, `HIGH`) and `ArrayAccessASTNode` (children:
`ARRAY_VAR`, `INDEX`; scalar `role`) to `pascalli_ast.json`.
`bucle gen` all artifacts → submit.

#### Phase E-1t — AST parsing test harness
Smoke tests (array declaration, subscript read/write, loop fill) and error tests
(malformed syntax), validated with `bucle parse --print-ast`.

#### Phase E-2a — Shared BUCLE sem infrastructure: TypeKind::Array
Add `TypeKind::Array` to `sem/type.hpp`; add `lowBound`, `highBound`,
`elementType*` to `sem::Type`; add helpers `createArrayType`, `getArrayElementType`.
Gate: build clean, `run_sem.py` OK.

#### Phase E-2b — Pascalli array semantics (JSON only — no new C++)
Use new sem opcodes from F-2 + array helpers from E-2a in `pascalli_sem.json`.
Gate: `--print-sem` shows array type and element type.

#### Phase E-3 — Pascalli array lowering (JSON only — no new C++)
Use new lower opcodes from F-3 (array alloca + GEP opcodes) in
`pascalli_lower.json`. `bucle gen lower` → submit. Golden end-to-end tests pass;
`run_sem.py` OK.

---

### Semantic generation

* Thread identifier case-sensitivity policy from language manifests into shared semantic helpers so Pascalli can switch to case-insensitive handling without semantic-pass rewrites.
* Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

### Pascalli language completeness

* `readln(s)` / var-parameter form — grammar gap: bare `P` (no parens) in
  statement position fails to parse (`<after_ident_statement_forking>` has no
  empty alternative). Requires a grammar addition and semantic disambiguation.
* Richer string semantics.
* Fuller boolean operator coverage (short-circuit `and`/`or`).
* Decide whether the runtime stays LLVM-materialized or is externalized as a separately built library.

### BUCHAR preparation

* Keep BUCLE architecture changes open for BUCHAR reuse.
* Identify which Pascalli semantic/lowering helpers are genuinely language-agnostic and can be promoted to shared BUCLE infrastructure.
* Design a clearer long-term runtime ABI naming and ownership strategy.

---

## Notes

* PASCALLI remains the active proving ground; work done here should prepare reusable infrastructure for BUCHAR.
* Final fixes must remain in canonical sources, not only in generated outputs.
* The `run_sem.py` harness (28 tests) is the gating validation path for any lowering change.
* Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
* Correct sem harness: `python tests/harness/python/run_sem.py`
