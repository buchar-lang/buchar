<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-103 - a named argument outside record construction is refused

**Commit:** `f716c677` (2026-11-26)

**Kind:** fix

On 0.1.202, `print("a", end="")` printed `a`, a space and a line end, and
exited 0. `f(b=1, a=10)` against `def f(a: int, b: int)` passed 1 as `a`.
The grammar reads `name = value` as a named argument in every argument list,
because only the callee can say whether a name means anything. Only the
record-construction hook read the name. Every other carrier used the value
by position and dropped the name.

BUCHAR has no keyword arguments (DG-5-D is open), so a named argument is now
refused at its name, with the new code B0111, in every argument list that is
not a record construction.

## Change

- **One hook on every carrier.** `hook_buchar_reject_named_argument`
  (`languages/buchar/sem/src/json_hooks.cpp`) runs on each node that keeps an
  argument list in `ARGS`. There are nine: a call, a method call, and the
  seven collection constructors (`array`, `dynarray`, `list`, `set`,
  `assoc`, `sparsematrix`, `view`). A new `resolve_types` rule,
  `reject_named_argument` in `buchar_sem.json`, matches them with `any`,
  right after `validate_typed_call`.
- **What counts as a record construction.** A call whose callee resolves to
  a type name whose declared type is a record. The test is the one
  `hook_buchar_resolve_record_construct` applies, which goes on checking the
  field names (B0065). Nothing else is exempt. That includes a call whose
  argument names match declared variables.
- **The grammar is unchanged (class G not entered).** The parser cannot tell
  a record from a function, so the rule is semantic, and it is reported
  before lowering (SG1). The symbolic pass already refused named arguments
  inside symbolic expressions and `derive` calls, and it still does.
- **B0111**, "an argument is named in a call that is not a record
  construction", was taken as the registry's next code in sequence, with
  the maintainer's confirmation. Its error page
  (`authoring/errors/B0111_master.md`) uses the `err_b0111_bad`/`_good`
  pair. The page joined `shipped_docs.py` and the image baseline (two
  paths), and the error index gained its row.
- No feature-catalogue entry changed. *Keyword arguments* stays `planned`
  under DG-5-D, and `reference/plotting.md` already says BUCHAR has none.

## Tests

- `t1496_named_argument_refused` has eight refusals, each located at its
  name:
  - `print("a", end="")`;
  - `sqrt(v=4.0)`, and `max(a, b=2)` after a positional argument;
  - a statement call;
  - a function called with its own parameter names, swapped, while
    variables `a` and `b` are declared;
  - a `list[int]` constructor and a `.append` method call.

  Two record constructions in the same program, one named and one mixed,
  are accepted.
- `err_b0111_bad` and `err_b0111_good` are the error page's pair. The good
  program calls by position, and it passes a value by name through a record.

## Files changed

- **BUCHAR semantics:** `languages/buchar/sem/buchar_sem.json`,
  `languages/buchar/sem/src/json_hooks.cpp` (the hook and its dynamic
  registration), `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`.
- **Submitted products:** `languages/buchar/sem/src/passes.cpp` and
  `package.cpp`, which carry only the new rule.
- **Diagnostics:** `languages/buchar/diagnostics/buchar_diagnostics.json`.
- **Documentation:** `docs/languages/buchar/authoring/errors/B0111_master.md`,
  its rendered `docs/languages/buchar/errors/B0111.md`, the index in
  `docs/languages/buchar/user/diagnostics_and_pitfalls.md`, and
  `docs/todo.md`, which loses this phase.
- **Tests and shipping:** the three cases, `tests/docs/shipped_docs.py`, and
  `tests/packaging/image_baseline_buchar.txt`.

## Generated files regenerated

- `bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build.
  `bucle submit --language buchar --what all` wrote two products,
  `passes.cpp` and `package.cpp`, and left 64 unchanged.
- `render_snippet_docs.py`: the B0111 page and the index row. The HTML render
  (`render_html_docs.py --product buchar`) and the phase index were also
  regenerated.

## Validated

- Dev and Stable builds have no warnings, at 0.1.202.
- BUCHAR compile, complete, under `parity`: 1933 passed on Dev, before the
  three new cases existed, and 1936 passed on Stable with them. BUCHAR
  frontend under `parity` on Dev: 210 passed.
- The three new cases pass under `parity --deep` on Dev. Their goldens were
  written by `update --write-missing`, which is parity-gated, and then
  converted to LF. `--filter record` under `parity`: 83 passed.
- `test.py idempotence --build dev` passed for BUCHAR, PASCALLI and BUBAS.
- `check_diagnostic_codes.py` passes with 111 codes. `render_snippet_docs.py
  --check`, `validate_agent_docs.py`, `decision_routes.py --check`,
  `check_doc_closure.py`, `check_shipped_commands.py` and `git diff --check`
  pass. `render_html_docs.py --self-test` and `check_rendered_image.py
  --preview --product buchar` pass, the latter over 254 pages.
- `check_license_headers.py` reports only the existing `run_serial` marker
  of `OTHER/HARN-15`.
- The PASCALLI and BUBAS suites were not run. Their regenerated products are
  idempotent, and the change touches no core source.

## Remaining risk

- **Before this phase, a stray named argument compiled.** Any downstream
  program that relied on that now fails with B0111. Every named argument in
  the tree's tests, examples and standard library names a record field.
  That was found by a scan of all `.bu` sources and confirmed by the
  complete suite.
- **The AI language file has 308 bytes of headroom** (499,692 of 500,000).
  The index row cost 77 bytes.
- **The image baseline was edited by hand** beside B0110. No install image
  was built.
- **A message for each name.** `f(b=1, a=10)` reports two errors, one per
  name, rather than one per call.
