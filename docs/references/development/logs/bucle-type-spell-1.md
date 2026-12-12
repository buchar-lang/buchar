<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/TYPE-SPELL-1 - a core message spells a type as the language writes it

**Commit:** `ac02889a` (2026-10-15)

A message written by a core semantic op named a type by `Type::name`, the
core's key. BUCHAR's `describe(items)` against a `variant` parameter read
`argument 1 type mismatch: 'list<int>' cannot be passed as 'variant'`
(`t1324`), though every message BUCHAR writes itself has used its source
spelling since `BUCHAR/1-85`. Core now asks the compiling language how it
writes a type. Split from `BUCHAR/1-85`.

## Gate

The gate had two options in the queue; the maintainer chose the first. Its
record is in `docs/visions.md`, *A core message spells a type in the
language's words*.

- **Chosen: a language-registered speller that core consults.** The
  compatibility rule stays written once, in the core op, and `BUCHAR/8-2` can
  code that rule through its neutral key.
- Rejected: BUCHAR reporting such arguments before the core check, which
  copies core's compatibility rule into `json_hooks.cpp`.
- Rejected: spelling at print time, which needs the same registry and makes a
  `SemDiagnostic` carry `Type` pointers past the pass.

## What changed

| Piece | Where |
| --- | --- |
| `registerTypeSpeller(language, fn)`; `spellType(sem, type)` | new `include/bucle/compiler/sem/type_spelling.hpp` / `src/compiler/sem/type_spelling.cpp`, in `bucle_sem` |
| the argument mismatch spells both types | `src/compiler/sem/ops/sem_ops.cpp`, `impl_sem_validate_call_arguments` |
| BUCHAR registers `buchar_type_spelling` | `registerBucharSemExtensions`, `languages/buchar/sem/src/json_hooks.cpp` |

`spellType` looks the speller up by `sem.languageKey`, which the dynamic
interpreter and the generated passes both set, so the two modes print the same
text and the harness's parity check covers it. A language that registers no
speller reads the key, as before; a null type reads `?`, as BUCHAR's speller
already answers. No `sem::Context` field was added, so the interpreter reset
(P2) is untouched, and `type.hpp` is not touched, so the phase took no class K.

That template is the only core message that quotes a type by its key. The
other `sem_ops.cpp` messages quote symbol names, operators or values; the
hard-coded `'real' to 'integer'` wording is reached only by PASCALLI, whose
words they are.

## Coverage

One golden moved, `t1324`, and only in that line: `'list<int>'` now reads
`'list[int]'`. It was rewritten through `test.py update --force`, so it passed
dynamic/hardcoded parity first. `t93`, `t94` and `t95` reach the same message
with scalar types, whose spelling is their key, and are unchanged. PASCALLI and
BUBAS reach it in three cases and register no speller, so they read the key as
before. No case was added: the moved golden is the case.

## Files changed

- **Core:** `include/bucle/compiler/sem/type_spelling.hpp` (new),
  `src/compiler/sem/type_spelling.cpp` (new), `src/compiler/sem/ops/sem_ops.cpp`,
  `CMakeLists.txt` (`bucle_sem` source list).
- **Language:** `languages/buchar/sem/src/json_hooks.cpp` - the registration
  and the speller's comment.
- **Tests:** `tests/buchar/cases/compile/t1324_variant_parameter_rejections/expected.error.txt`.
- **Documentation:** `docs/visions.md` (the gate record);
  `docs/references/development/engineering_constraints.md` (a core message
  names a type through `spellType`);
  `docs/languages/buchar/implementation_constraints.md` (the core message now
  reaches BUCHAR's speller); `docs/todo.md` loses this phase and its gate row;
  this log.

## Generated files regenerated

`bucle gen` ran for all three languages before the first Dev build. No
canonical grammar or JSON changed, and `json_hooks.cpp` is compiled from the
language tree in both modes, so nothing was submitted.

## Validated

- Dev and Stable reconfigured and built with no warnings.
- Dev, `test.py run all all --strategy parity --jobs auto`: six suites, 2,220
  cases, 0 failures - PASCALLI frontend 80 and compile 272, BUBAS 30 and 147,
  BUCHAR 201 and 1,490. `t1324` failed before its golden was updated and
  differed in that one line only.
- Stable, the same command: the same six counts, 0 failures.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match
  the Stable tree.
- `check_diagnostic_codes.py`, `render_snippet_docs.py --check`,
  `check_license_headers.py`, `validate_agent_docs.py`, `git diff --check`:
  clean.

## Remaining risk

- A new core message that writes `->name` for a type still compiles. The rule
  is in `engineering_constraints.md`, and nothing enforces it.
- `spellType` reads `sem.languageKey`. A pipeline that ran the core op with
  that key empty would print the key, not an error. Both compile modes set it
  before any pass runs.
