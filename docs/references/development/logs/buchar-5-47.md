<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-47 - a rank-only `dynarray`, `vector` and `matrix`

**Commit:** `567fa994` (2026-11-15)

**Kind:** feature-implementation

**Features:** buchar:data-types.rank-only-array-types, buchar:data-types.vector-and-matrix

A collection type may state its rank and no extent. One whole-axis `..` per
axis does it for a `dynarray` - `ref f: dynarray[float, .., .., ..]` instead of
the placeholder extents `1, 1, 1` - and the bare `vector[T]` and `matrix[T]`
are `vector[T, ..]` and `matrix[T, .., ..]`. In a parameter, a return type and
a record field the type takes an array of that rank and any extents; in a
declaration it makes an empty array, every extent 0. Every existing spelling
keeps its meaning. Gate DG-5-47-A was resolved before the phase (options A and
D); DG-5-47-B was opened and resolved in it, on 2026-11-15, to its recommended
option. Both records are in `docs/languages/buchar/decisions.md`. The
specification is beside this log as `buchar-5-47.spec.md`.

## What changed

- **Grammar.** `<dynarray_size_opt>` reads each axis through a new
  `<dynarray_dim>`: an `<expr>`, or `'..'`, which builds the
  `SliceSpecASTNode` (is_range, neither bound) that a whole-axis slice builds.
  `'..'` is not in FIRST(`<expr>`), so the choice is LL(1). The constructor
  alternatives reuse the rule and parse the same forms.
- **No terminal is renumbered, and that took the rule's placement.** A
  terminal's id follows its first place in the grammar text. Defined beside
  its user in `buchar_types.bg`, the rule moved `'..'` from id 2046 to 2011
  and shifted every type keyword; reordering its alternatives changed nothing.
  It is defined beside `<slice_spec>` in `buchar_expressions.bg`, after the
  place `'..'` was already first met, and the submitted lexer products are
  byte-identical. The rule is recorded as a standing constraint.
- **Semantics.** A `..` axis is `kDynExtentUnstated` (-2) in `arrayDims`,
  beside `kDynExtentRuntime` (-1): negative, so every site that reads a
  negative extent as "not known while compiling" holds unchanged, and distinct,
  so the type speller writes it back as `..` and the interned name carries
  `..`. `hook_buchar_resolve_dynarray_type` fills a bare `vector`/`matrix`
  with its one or two unstated axes, refuses `..` beside an extent at the
  first `..` (B0034), and names the new spellings in the bare-`dynarray` and
  rank messages. `hook_buchar_resolve_dynarray_constructor` refuses the
  constructor form of such a type (B0034). The runtime-extent member refusal
  (B0041) now tests the runtime sentinel alone, so a `..` field of a record is
  admitted and constructed empty.
- **DG-5-47-B.** A non-empty array literal that builds a new array of a
  rank-only type - an initializer, an argument, a returned value, a record
  field - is refused at the literal (B0005); before the gate it compiled and
  stopped at run time with a length mismatch against the empty target. `[]`
  stays legal, and an assignment is still counted at run time, because it
  refills an array that has extents by then.
- **Modules.** `materialize_type_spec` reads `..` and the bare spellings as the
  in-file resolver does, so an exported signature, record field and global of
  such a type cross a module boundary.
- **Lowering (class L).** One site: `construct_dynarray_value` lowers the
  declaration's DIMS expressions only for a runtime extent, never for a `..`
  item, which is not an expression. Core then allocates extent 0 for the
  negative axis, as it already did for one it is given no value for. No core
  file changed.

## Coverage

- `t1436_rank_only_dynarray_param`: rank 1, 2 and 3 parameters, plain and
  `ref`, receiving arrays of different extents; a `ref` parameter resizing the
  caller's array; a `1, 1` placeholder signature beside a `..` one; a string
  element.
- `t1437_rank_only_dynarray_return`: return types of rank 1 to 3, initializing
  fixed-extent and rank-only declarations, and used in place.
- `t1438_rank_only_record_field`: fields of rank 1 to 3 and a string table,
  empty by default, resized, assigned, copied with the record, held in a list.
- `t1439_rank_only_declaration`: an empty declaration at the top level and in
  a function, resized and indexed, iterated, assigned from an array, refilled
  by a literal, and `[]`.
- `t1440_bare_vector_matrix`: `vector[T]` and `matrix[T]` as parameter, `ref`
  parameter, return type and field; the three spellings of one rank
  interchanged; the linear-algebra operators over them.
- `t1441_rank_only_module_export`: all of it across a module boundary.
- `t1442_rank_only_type_errors` (bare `dynarray[T]`, mixed axes,
  `vector[T, .., ..]`, `matrix[T, ..]`), `t1443_rank_only_constructor_error`,
  `t1444_rank_only_use_errors` (B0067 index counts, B0002 rank mismatches) and
  `t1445_rank_only_literal_error` (DG-5-47-B).
- `ai286_rank_only_array_types` and `ai287_rank_only_array_types`, the guide's
  two snippets, and the frontend case `smoke/rank_only_array_types`, which pins
  the AST of every form in both modes.

The six success cases and `ai286` carry `expect_heap_balance`, and each printed
the same lines with a balanced heap under `bucle run -O 0` and `-O 2`.

## Files changed

- **Language:** `languages/buchar/grammar/modules/buchar_types.bg` and
  `buchar_expressions.bg`; `languages/buchar/sem/src/json_hooks.cpp`,
  `module_resolution_pass.cpp` and
  `sem/include/bucle/langs/buchar/sem/json_hooks.hpp`;
  `languages/buchar/lowering/src/lower_ops.cpp`; the submitted parser products
  under `languages/buchar/parser/`.
- **Tests:** the thirteen new cases above; three moved goldens, each the
  reworded B0034 message and nothing else - `err_b0034_bad`,
  `t246_dynarray_bare_error` and `t625_sparse_type_errors`.
- **Documentation:** the guide master (a new *Rank-only array types* section,
  and the *Vector and matrix* sentence), the essentials master, the B0034
  master, the by-example masters `13_linear_systems/01_dense_solve` and
  `17_files_and_data/01_numbers_as_text`, the example master
  `data/01_text_table`, `language_contract.md`,
  `implementation_constraints.md` (a *Grammar* rule and a *Semantics* rule),
  `decisions.md` (DG-5-47-B), and the feature catalogue: the new entry
  `data-types.rank-only-array-types`, and `t1440` added to the evidence of
  `data-types.vector-and-matrix`. `docs/todo.md` loses this phase and gains
  `BUCHAR/1-99`.

## Generated files regenerated

Stable was built first and `bucle gen` ran for all three languages with it,
then Dev was built. After the grammar settled, BUCHAR was regenerated with the
Dev `bucle` and `bucle submit --language buchar --what all` promoted the parser
products; the lexer products were unchanged. `render_snippet_docs.py` rewrote
the generated guide, the essentials, `errors/B0034.md`, the three pages of the
revised masters and `overview/implementation_status.md`.
`out/docs/phase_index.md` and `out/docs/decision_index.md` were regenerated.

## Validated

- Dev and Stable builds: no warnings.
- BUCHAR compile suite under `parity` on Dev, complete: before the goldens
  moved, 1876 passed and three failed - `err_b0034_bad`,
  `t246_dynarray_bare_error` and `t625_sparse_type_errors`, each on the
  reworded B0034 message alone; on the final tree, 1881 passed, 0 failed.
- BUCHAR frontend suite under `parity` on Dev, complete: 209 passed.
- The thirteen new cases and the three moved ones on Stable under `parity`:
  16 passed.
- Every new golden was written by `test.py update ... --write-missing`, which
  is parity-gated; the three moved ones by `--force` for those cases only.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: passed.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`,
  `decision_routes.py --check`, `check_diagnostic_codes.py`,
  `check_license_headers.py`, `check_doc_closure.py`,
  `check_shipped_commands.py`, `git diff --check`, and the backspace scan of
  every `.bu` file: clean.
- Not run: the PASCALLI and BUBAS suites, the runtime-fragment checks and
  `check_program_target.py`. The phase changed no core file and no file of
  either language; the package run covers them.

## Remaining risk

- **`BUCHAR/1-99`, found here and not fixed.** A bracket literal assigned
  through a reference whose referent has no constant extent stops with a
  length mismatch against 0. It reproduces without this phase through
  `ref[dynarray[int, n]]`; a parameter `ref v: vector[int]` now reaches it too.
  Assigning an array, indexing and `.resize` through such a parameter work.
- **Three rules of the specification went beyond DG-5-47-A** and were
  implemented as written: `..` beside an extent is refused, the constructor
  form is refused, and a diagnostic writes the axis as `..`. Both refusals
  carry B0034, whose page now lists them; no new code was taken.
- **A diagnostic names a rank-1 or rank-2 type by `vector` or `matrix`**, as
  the speller did before, so `dynarray[int, ..]` is quoted as
  `vector[int, ..]`, and the bare `vector[int]` as `vector[int, ..]`.
- **The formatter writes the axis with its slice spacing**,
  `dynarray[float,  .. ,  .. ]`. The output parses and is stable under a
  second pass; the `SliceSpecASTNode` print rule is shared with slices and no
  formatter operation prints a bare `..`.
- **The phase entered classes L and M** (one lowering site, and the dynarray
  arm of `materialize_type_spec`), beyond the G and H it was scheduled in.
- The existing `1, 1, ...` placeholders in tests, examples, the standard
  library and the benchmarks are not rewritten, as the specification excludes.
- `scan_doc_constructs.py` fails on `docs/howto/learn_grammars_with_bglab.md`,
  which this phase does not touch.
