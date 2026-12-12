<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-81 - three contracts the book found unstated

**Commit:** `391de4e1` (2026-10-15)

*BUCHAR by Example* reached three rules that no document stated, and two of
them disagreed with the documents that did. The phase opened on its three
gates. All three were resolved as recommended, and their option analysis is in
`docs/languages/buchar/design_visions_and_plans.md`, *Three contracts the book
found unstated*. Probes were under `local/playground/buchar/p181/`.

## The decisions and what implements them

- **DG-1-81-A: `int(s)` and `float(s)` read the whole string as one number,
  or stop the program.** `buchar_cast_to_i64` and `buchar_cast_to_f64` in
  `buchar_string_rt.c` (class S) skip surrounding ASCII whitespace and stop
  with `runtime error: "<text>" is not an integer` / `is not a number`. `int`
  is a hand-written base-ten digit loop, because `strtoll` reports overflow
  only through errno. Overflow is `is outside the integer range`, and
  `INT64_MIN` still reads. `float` takes `bucle_rt_scan_f64` in full. That
  admits the `inf` and `nan` that `str(x)` writes, and the hexadecimal prefix
  is refused. The lenient `bucle_rt_parse_*` doors are untouched: BUBAS's
  `VAL` keeps them. The narrow casts `int8(s)` … `uint64(s)` read through the
  same entry and keep their existing range guard.
- **DG-1-81-B: `insert` and `delete` require `ref` on the string they
  change.** `hook_buchar_validate_fixed_string_call_arguments` reports
  `'insert' writes its target and requires 'ref'` and checks the referent's
  type. Its own `string mutation requires a mutable target` check is gone,
  because the `ref` expression's hook already judges the operand writable and
  addressable and says why when it is not. A record field and a `for ref`
  element are therefore targets as well as a variable.
- **Core lowering gained one arm for B (class K).** The `insert` and `delete`
  lowering in `src/compiler/lowering/ops/lower_ops.cpp` read the target's
  node directly. A `ref` argument is typed `ref[string]` and evaluates to an
  address, so without the arm the call silently lowered to nothing.
  `resolve_string_mutator_target` handles a target whose semantic type is a
  `Reference` to a string: the address is where a replaced handle is
  published, and the handle is loaded through it, or for `string[N]` is the
  address itself. It is language-neutral: it names a core type kind, never a
  BUCHAR node, and PASCALLI never produces such a target. The maintainer
  approved this layer choice at a second gate, over restating core's string
  logic in BUCHAR's call lowering.
- **DG-1-81-C: a dropped `numerical_status` is a compile error.**
  `hook_buchar_check_unused_status` adds `buchar_is_numerical_status`. It
  matches only the exact type `math.sparse`'s unit scope declares, found through
  the parallel `unitInitNames` and `unitScopes` that module resolution records.
  A program's own enum called `numerical_status` stays exempt, and a module
  that re-exports the status, such as `pde.fdm`, is still checked.

## Migration

Every free-function `insert`/`delete` call in the tree gained `ref`: ten cases
(`ai011`, `ai123`, `ai278`, `rbe_07`, `rbe_08`, `t223`, `t224`, `t225`, `t361`,
`t1225`). No standard-library module, example or benchmark called either.
Every output, heap balance and runtime error was unchanged. `t225`'s expected
diagnostic moved to the `ref` rule's wording, `cannot create a writable 'ref'
to immutable storage 'target'`.

## Coverage

Each case was parity-gated before its golden was written:

- `t1303_string_cast_reads_whole_number` - whitespace, signs, both `int`
  limits, `str` round trips, narrow casts, and lines from `stdin.txt`
  including CRLF.
- `t1304_int_cast_trailing_text_traps` - `int("12abc")`.
- `t1305_float_cast_past_end_of_input_traps` - `float(input())` after the
  last line.
- `t1306_int_cast_overflow_traps` - one past `INT64_MAX`.
- `t1307_string_mutator_requires_ref` - `insert` and `delete` without `ref`,
  and `ref` to a `let`.
- `t1308_string_mutator_ref_targets` - a variable, `string[N]`, `ref` and
  `own` parameters, a `for ref` element, a record field and self-insertion,
  with a shared payload still copied first; heap-balanced.
- `t1309_numerical_status_must_be_used` - the dropped status, beside the
  `let ignored` discard.
- `t1310_own_numerical_status_enum_exempt` - a user enum of that name.

`t1303`, `t1304`, `t1307` and `t1309` carry the guide's new snippets.

## Documentation

The guide master gained the cast rule (Conversions), the missing-`ref` mistake
(String operations) and the must-use rule (Sparse iterative solvers). The
three book masters for `ref`/`own`, building strings and standard input follow
the code. `builtins.md`, `linear_algebra.md`, `language_contract.md` and
`current_limits.md` state the three rules. The last records that no
status-returning parse exists. The style contract already required `ref` on
every mutating call and needed no edit.

## Files changed

- **Core:** `src/compiler/lowering/ops/lower_ops.cpp`.
- **Language:** `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/runtime/buchar_string_rt.c`,
  `languages/buchar/runtime/buchar_abi.json` (two `doc` strings).
- **Tests:** `t1303` to `t1310`; the ten migrated cases; `t225`'s golden.
- **Documentation:** the guide master and three book masters with their
  rendered pages; `builtins.md`, `linear_algebra.md`, `language_contract.md`,
  `current_limits.md`, `design_visions_and_plans.md`; `docs/todo.md`; this
  log.

## Generated files regenerated

`bucle gen` for all three languages before the first Dev build. No canonical
grammar, JSON or generator changed, so nothing was submitted.
`render_snippet_docs.py` rewrote the guide and the three book pages.

## Validated

The core arm put the phase in class K, so all three languages' full suites
ran.

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`: BUCHAR compile 1468/1468, BUCHAR frontend
  201/201, PASCALLI compile 272/272, PASCALLI frontend 79/79, BUBAS compile
  146/146, BUBAS frontend 30/30.
- Stable, `--strategy hardcoded`, BUCHAR compile: 1468/1468.
- `check_examples.py --build dev --filter buchar`: 46/46.
- `check_runtime_fragments.py`, `check_runtime_abi.py` (560 symbols against
  the 556-symbol baseline), `check_runtime_ownership.py` and
  `check_program_target.py` on Dev: all hold.
- `check_direct_providers.py --build dev`: every lane passed except the two
  SuperLU lanes, which skip with no SuperLU pack installed.
- `render_snippet_docs.py --check` and `git diff --check`: clean.
- `validate_agent_docs.py` reported one error, and it predates this phase:
  `buchar-1-80.md` still says `pending` though `7a63b630` carries it. That is
  the maintainer's `sync_log_metadata.py` step after a commit, so this phase
  left it alone.

## Remaining risk

- The phase was scheduled as class H, and S if A moved the parse. A did, and
  B's lowering added class K, so it should not have shared a wave with
  `PASCALLI/APPEND-1` if that phase's arm is core.
- `insert`/`delete` without `ref` is now a compile error. Code outside this
  tree written to the old spelling breaks, with a diagnostic that names the
  fix.
- A program that must survive text that is not a number has no recovery path,
  only a check before converting. A status-returning parse would be new
  surface and has no queue entry.
- `buchar_is_numerical_status` relies on `unitInitNames` and `unitScopes`
  being pushed together, which is true of their single producer in
  `module_resolution_pass.cpp` today.
