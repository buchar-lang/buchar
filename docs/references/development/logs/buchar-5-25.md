<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-25 - `><` infix outer product

**Commit:** `ad43117b` (2026-08-14)

`a >< b` is the outer product of two rank-1 vectors, giving a matrix. It is
sugar over the `outer(a, b)` builtin 5-8b already ships, which is the safest way
to introduce new syntax: the operator inherits a function that already had
tests, and `outer(a, b)` remains valid as the fallback if the token is ever
withdrawn.

`><` sits in `<mul_op>`, so it has multiplicative precedence and is left
associative — `a >< b * c` is `(a >< b) * c`. That is a language contract rather
than a shape the grammar happened to take, and it is recorded as one in
`language_contract.md`, because the expression has no obvious reading otherwise.
`><` rather than the also-free `<>` because PASCALLI spells not-equal `<>`, and
a false friend across two languages in one repository is worse than an
unfamiliar token.

Semantics and lowering each gained one arm reusing the builtin's own rule and
kernel: rank 1 with rank 1, nothing contracts, both lengths survive as the
result's extents, `dim(a >< b) = dim(a) * dim(b)`, and `buchar_linalg_outer_f64`
/ `_i64` emitted unchanged. Sparse operands are declined by name, matching
`outer`'s dense-only rule.

The phase's real cost was the token table. Terminal IDs are assigned in
first-seen grammar-traversal order, so `><` took `TK_GT_LT = 2050` next to
`TK_SLASH_SLASH = 2049` and shifted every later terminal by exactly one. All 12
`expected.error.txt` goldens embedding a literal `id=NNNN` were regenerated
through the parity-gated harness, never hand-edited.

Two additions beyond the phase specification, both agreed before implementation:

- **`1 >< 2` is now a positioned compile error.** `binaryOperatorTyping` has no
  `><` row, and a table miss sets the `error` type with no diagnostic, so a
  scalar pair would have been silently ill-typed. SG1 requires a source-located
  message before LLVM emission, so `hook_buchar_linalg_binary_op` reports one
  ahead of the collection gate that would otherwise return early. Covered by
  `t668_outer_scalar_operands`.
- **The linear-algebra paragraph of the language contract was stale.** It still
  described the pre-amendment DG-5-Y surface, claiming `v * w` is rejected; 5-8b
  made `*` uniform contraction and `v * w` the inner product. It now states the
  contraction rule for all four rank combinations, the `><` contract, and the
  status of `/`, `hadamard`, and `^`.

The VS Code package shipped in MSVSC/PACKAGES-UPDATE3 already scoped `><`
lexically and forward-looking; the grammar now accepts what the editor
highlights, closing that entry's remaining risk.

## Files changed

- `languages/buchar/grammar/modules/buchar_expressions.bgsyn`
- `languages/buchar/sem/src/json_hooks.cpp`
- `languages/buchar/lowering/src/lower_ops.cpp`
- `languages/buchar/fmt/buchar_fmt.json`
- `docs/languages/buchar/language_contract.md`
- `docs/languages/buchar/design_visions_and_plans.md` (DG-5-Y record)
- `docs/languages/buchar/overview/language_ai_guide.md`
- `tests/buchar/cases/compile/t665_outer_operator/` (new)
- `tests/buchar/cases/compile/t666_outer_precedence/` (new)
- `tests/buchar/cases/compile/t667_outer_dimension/` (new)
- `tests/buchar/cases/compile/t668_outer_scalar_operands/` (new)
- The 12 token-id goldens: `t175`, `t176`, `t177`, `t180`, `t181`, `t195`,
  `t196`, `t214`, `t219`, `t220`, `t221`, `t592`
- `docs/todo.md` and `docs/done.md`

## Generated files regenerated

- `bucle gen --language buchar` followed by
  `bucle submit --language buchar --what all` (66 indexed files promoted):
  lexer spec and token header, all seven parser rule units, the formatter
  package, and the semantic/lowering/tool packages
- `docs/references/development/phase_index.md`

## Validated

- Built both permitted release presets, `clang-cl-release (buchar/dev)` and
  `clang-cl-release (buchar/stable)`, cleanly.
- `python tests/harness/test.py run buchar compile --strategy parity --jobs auto`
  — 649 passed, 0 failed (645 before the phase, plus the four new cases).
- `python tests/harness/test.py run buchar frontend --strategy parity --jobs auto`
  — 2 passed, 0 failed.
- `python tests/harness/test.py idempotence --language buchar` — regeneration
  idempotent across two cycles, and all 66 indexed files match the stable tree.
- Backward consistency for the other languages: PASCALLI compile 99 passed,
  BUBAS compile 15 passed, BUBAS frontend 15 passed, all hardcoded, 0 failed.
- Hardcoded and dynamic pipelines produced identical output for the operator
  before goldens were written, checked directly on a playground program.
- `python tests/docs/validate_agent_docs.py`.

## Remaining risk

- Regenerating the 12 goldens also corrected a stale path in five of them
  (`tests/buchar/sem/...` to `tests/buchar/cases/compile/...`), left over from
  a test-tree move. The change is harness-written, not hand-edited, and the
  suite passes, but it is a diff beyond the `id=` delta the phase anticipated.
- The language AI guide had no linear-algebra operator section at all -- `*`
  contraction, `dot`, `outer` and `hadamard` were as absent as `><`. It now
  carries `Linear algebra` under `Operators` and `Vector and matrix functions`
  under `Built-ins`, covering contraction, scaling, elementwise arithmetic,
  `><` with its precedence, dimension propagation, the sparse arms, the six
  builtins, and the five rejected forms with the diagnostics the compiler
  emits. Every snippet was compiled and run, and each trailing-comment result
  is the observed output. Guide prose ratio 22.16% -> 21.87%, under the 23%
  ceiling.
