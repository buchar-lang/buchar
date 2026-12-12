<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-82 - diagnostics that send a reader the wrong way

**Commit:** `260e7d53` (2026-10-15)

Four messages pointed a reader at the wrong repair. Each now names the mistake
at the place it was made. All four changes are in
`languages/buchar/sem/src/json_hooks.cpp` (class H), and there was no gate.
Probes are under `local/playground/buchar/1-82/`.

## What changed

- **An unresolved name says why it is unresolved.**
  `buchar_unresolved_name_message` serves both the callee check
  (`hook_buchar_validate_call`) and the value-position check
  (`hook_buchar_check_unknown_identifier`), so `f(x)` and `f` get the same
  words. It reads the root's direct imports in this order:
  - a name exported by an aliased import gives `'count' is not in scope:
    module 'tally' is imported as 't', so write 't.count'`;
  - a leading-underscore name that a directly imported module declares gives
    `'_step' is private to module 'tally'; a name that starts with '_' is not
    exported`. A private name never enters the unit scope, so the module's
    retained AST is the evidence (`buchar_module_declares_name`);
  - after an import that loaded no module, the message is `unknown identifier
    'x'; module 'm' was not loaded, so none of its names are known here`;
  - otherwise `unknown identifier 'x'`.

  A callee with no symbol used to read `'x' is not callable`. That message now
  belongs only to a declared name that is not a routine: a typed value, a value
  builtin (`pi`, found through the `valueBuiltins` table), or a dimension, unit
  or prefix name.
- **`print` names a type as BUCHAR writes it.** `buchar_type_spelling` gives
  `vector[float, 3]`, `matrix[T, n, m]`, `array[int, 3]`, `view[int, 2]`,
  `list[int]`, `set[int]`, `assoc[int, string]`, `sparsearray[...]`,
  `sparsematrix[...]`, `ref[int]` and `tuple[int, int]`. A rank-1 or rank-2
  `dynarray` is spelled `vector` or `matrix`, because DG-5-C makes them one
  type and the type does not record which word the program used. Other ranks
  stay `dynarray[...]`. An extent known only at run time is `?`, and a function
  type keeps its core name.
- **A vector builtin's missing `ref` is reported at its destination.** One
  check, after the arity check in `hook_buchar_linalg_call_type`, covers every
  builtin that writes a destination: `axpy`, `axpby_into`, `scale_into`,
  `divide_into`, `hadamard_into`, `fill_into`, `copy_into`, `spmv_into`,
  `spmv_transpose_into`, the map-into family, the triangular solves, and the
  factor builds and applies. It reports `'axpy' writes its destination, argument
  3, and requires 'ref'` with the caret on that argument, using the words of
  `insert`, `loadtxt` and `read`. Each arm's own shape message still covers a
  wrong type passed with `ref`.
- **A `ref` parameter's missing `ref` names the missing word.** BUCHAR keeps a
  parameter's `ref` in its type (`ref[T]`, with mode `Value`), so the core
  argument check saw only a kind mismatch. The new hook
  `hook_buchar_ref_call_arguments` runs immediately before the core
  `validate_call_arguments` op in `buchar_sem.json`, and
  `buchar_validate_resolved_call_arguments` makes the same check for an
  alias-qualified call, which never reaches the core op. Both report
  `argument 1 to 'twice' requires 'ref': its parameter is declared 'ref'`, and
  mark the argument `error` so no later check repeats it. A `ref[int]`
  variable passed bare adds `; 'r' is a 'ref[int]' alias, and is passed on as
  'ref r'`. The parameter is not named, because an in-file routine's
  `declNode` is its name identifier, not its `def`.
- **The guide's name-hiding snippets quote the compiler.** The three trailing
  comments in `ai284_names_are_not_masked` now carry the full messages, as
  `rbe_03_name_hiding_bad` already did. `ai273`'s comment now says
  `'tuple[int, int]'` and `rbe_10`'s says the new `axpy` message.

## The unresolved import is reachable in one mode only

The third cause cannot be covered by a parity case.
`BUCLE/PASS-ABORT-PARITY` (deferred, class D) applies: hardcoded compilation
continues past a failed `resolve-uses` and reports the follow-on, and dynamic
compilation stops at the module error. A draft case
`t1319_failed_import_names_unknown` failed parity for exactly that reason and
was withdrawn. The cut CLI `buchar`, which `DOCS/WEB-9`'s evaluation ran, is
hardcoded, so the new wording reaches the reader who hit the defect. The
deferred entry's measured text was updated to the new wording, with the
one-line probe. Its recommended resolution, stopping both modes, would remove
this follow-on message altogether.

The phase was scheduled in class M as well, for the unresolved import. No line
of `module_resolution_pass.cpp` changed: the evidence it records already
included a missing unit scope.

## Coverage

Each new case passed parity before its golden was written:

- `t1317_private_name_not_in_scope`: a private `def` called and a private
  `let` read through a bare import.
- `t1318_alias_only_name_not_in_scope`: a `def` and a `let` of an aliased
  import used bare.
- `t1320_unknown_callee_name`: an undeclared callee, and `pi(2)`, which stays
  not callable.
- `t1321_linalg_destination_requires_ref`: `axpy`, `scale_into`, `copy_into`,
  `fill_into`, `axpby_into` and `sqrt_into` without `ref`.
- `t1322_ref_parameter_requires_ref`: a plain variable, a `ref[int]` alias,
  both with `ref`, and an alias-qualified call into a module.

Thirteen existing goldens moved to the new words, with no other change:
`ai273`, `ai284`, `guide_diag_ref_bad`, `rbe_10`, `t378`, `t607` (`'Grad'` is
now an unknown identifier), `t799`, `t829`, `t851`, `t862` (now names the
alias `selected`), `t879`, `t930`, and `t1180`, where thirteen `print`
refusals of collection and tuple values now spell their types.

## Files changed

- **Language:** `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`,
  `languages/buchar/sem/buchar_sem.json`; submitted
  `languages/buchar/sem/src/package.cpp` and `passes.cpp`.
- **Tests:** `t1317`, `t1318`, `t1320`, `t1321`, `t1322`; the thirteen
  goldens above; the source comments of `ai273`, `ai284` and `rbe_10`.
- **Documentation:** the rendered guide and
  `by_example/10_vectors_and_matrices/03_in_place.md`; `linear_algebra.md`
  quotes the missing-`ref` message; `semantic_overview.md` and
  `semantic_hooks_reference.md` describe the no-symbol branch;
  `deferred-until-first-release.md` (PASS-ABORT-PARITY's measurement);
  `docs/todo.md`; this log.

## Generated files regenerated

`bucle gen` for all three languages before the first Dev build, then for
BUCHAR after the JSON change. `bucle submit --language buchar --what all`
promoted 66 indexed files, of which only `package.cpp` and `passes.cpp`
differed. `render_snippet_docs.py` rewrote the guide and one book page.

## Validated

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`: BUCHAR compile 1479/1479, BUCHAR frontend
  201/201.
- Stable, `--strategy parity`, BUCHAR compile: 1479/1479.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match
  the Stable tree.
- `render_snippet_docs.py --check`, `validate_agent_docs.py` and
  `git diff --check`: clean.

PASCALLI and BUBAS were not run: nothing outside `languages/buchar/` changed.

## Remaining risk

- The failed-import message has no harness case (above). A regression in it
  fails nothing until `BUCLE/PASS-ABORT-PARITY` decides what both modes do.
- Every other diagnostic still names types by the core's key. That is queued
  as `BUCHAR/1-85`.
- A rank-1 `dynarray[int, 2]` now prints as `vector[int, 2]`. That is the same
  type, but it is not the word the program wrote.
- The private-name rule fires only for a module this root imports directly. A
  private name of a transitive import stays `unknown identifier`, which is
  true, since no import of this file reaches it.
