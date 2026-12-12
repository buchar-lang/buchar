<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/STR-PLUS - `+` concatenates strings, `s[i]` is a checked char, and Read stores into every variable

**Commit:** `9c402355` (2026-11-04)

The entry asked for Pascal's string `+`. Probing its `char` operands showed
that `s[i]` of a string compiled and lowered to a constant 0, and that
`Read(c)` stored nothing, so the maintainer widened the phase twice: to lower
string indexing, and to make `Read` and `ReadLn` store into every variable.
Each widening found the defect wider than its first instance, and four gates
settled where the shared parts live and what they mean.

## String `+`

The entry's suggestion, a typing row naming `"string"`, would not have reached
`string[N]`: a row matches a type's name, and every capacity is its own
`string[N]` type. The rule therefore sits in PASCALLI's operator hook beside
string `=` and `<>`: `+` of any two of `string`, `string[N]` and `char` is a
`string`. Every other operand pair still falls to the table and its located
`operator '+' is not defined for ...`. `char + char` was integer arithmetic
before and is a two-character string now.

Lowering needed `stringConcatFn` in `pascalli_lower.json`, a core arm for
`char + char` (the existing arms covered a char beside a string only), and
`arcOwnedStrings`. The dynamic interpreter had always read that argument and
the generated engine had never been passed it, so a language setting it would
have leaked every `+` result in hardcoded mode only (P3). The emitter now
forwards it. `s := s + t` already reached the in-place append from
`BUCLE/STR-APPEND-1`; its case covers a shared payload and a default string.

## String indexing (DG-STR-PLUS-A, -B, -C)

Semantics typed `s[i]` `error` without a diagnostic, and lowering stored a
constant 0: reads gave `Chr(0)` and `s[1] := c` was dropped, in both modes and
both builds. Now `s[i]` is a `char`, read and written through a bounds check,
1-based, with a write copying a shared payload first.

- **A, the kernel.** BUCHAR's checked `buchar_string_index` moved to BUCLE's
  string fragment as `bucle_string_view_index`, with a `base` argument for the
  first position, beside a new `bucle_string_view_set_index`. BUCHAR calls it
  with base 0 and its message is unchanged; PASCALLI names base 1 as
  `stringIndexBase`. Recorded in `docs/visions.md`.
- **B, the meaning.** Positions `1..Length(s)` for both string kinds; `s[0]`
  is out of range; a write past a `string[N]`'s length does not lengthen it.
- **C, the check.** No subscript was checked at all: `a[1.5]`, `a[true]`,
  `n[1]` of an integer and `p[1]` of a pointer compiled, the last two to a
  silent 0. `resolve_array_access_type` takes an optional `indexField` and
  refuses a non-integer index and an unindexable base for every subscript.

A write needs the right side before the byte can be stored, and a byte has no
address the generic store could take, so the subscript records a
`StringIndexTarget` on the lowering context and the assignment stores through
the kernel.

## Read and ReadLn (DG-STR-PLUS-D)

`Read` stored only into a plain variable whose type name was `integer`,
`real`, `string` or `string[N]`. Every other argument - a `byte`, a subrange,
a `char`, an element, a field, `p^`, a string byte - was skipped without
consuming input, and nothing checked the arguments, so `Read(5)` compiled.
`ReadLn` never discarded the rest of a line after a number.

`Read` now stores through any variable reference, dispatching on the type's
kind, and semantics refuses a non-variable, a `const` parameter or an
unreadable kind with a located error. `ReadLn` discards the rest of its line
unless its last target was a string, whose reader already consumed it. A
dereference now publishes its address in every role, as an element and a field
did, so `Read(p^)` has somewhere to store.

The two readers this needed were first placed in the string fragment, and
`readln_scalar`'s optimised module grew from 362 to 596 lines because a
program reading numbers then linked the string runtime. They are a fragment of
their own, `bucle_console_rt`, and the module is 378 lines.

## Files changed

- `src/compiler/sem/ops/sem_ops.cpp`, `include/bucle/compiler/sem/ops/sem_ops.hpp`,
  `src/compiler/sem/interpreter.cpp`, `src/gen/emit_sem_passes.cpp`: a string
  base's element is `char`, and the optional `indexField` check.
- `src/compiler/lowering/ops/lower_ops.cpp`, `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `include/bucle/compiler/lowering/context.hpp`, `src/compiler/dyn-lower/interpreter.cpp`,
  `src/gen/emit_lower_package.cpp`: the `char + char` arm, `arcOwnedStrings`
  forwarded, the string arm of `impl_lower_array_access` with
  `stringIndexBase`, `store_string_index`, the `Read` and `ReadLn` rewrite, and
  a dereference's address in every role.
- `src/compiler/backend/runtime/fragments/bucle_string_rt.c`,
  `bucle_console_rt.c` (new), `bucle_rt_platform.h`, `runtime_fragment.cpp`,
  `bucle_abi.json`, `CMakeLists.txt`: the index kernels, the console fragment
  and its two doors.
- `languages/buchar/runtime/buchar_string_rt.c`, `buchar_abi.json`,
  `languages/buchar/lowering/src/buchar_runtime.cpp`, `lower_ops.cpp`: BUCHAR's
  copy of the kernel removed and its one call moved to BUCLE's.
- `languages/pascalli/sem/pascalli_sem.json`, `sem/src/json_hooks.cpp`,
  `json_hooks.hpp`, `lowering/pascalli_lower.json`: string `+`, `indexField`,
  the `Read` argument check, `stringConcatFn`, `arcOwnedStrings`,
  `stringIndexBase`; with the submitted Stable products `sem/src/package.cpp`,
  `passes.cpp`, `lowering/src/package.cpp`, `lowering_engine.cpp`.
- `tests/runtime/runtime_abi_baseline.json`: four `bucle_*` rows added and
  `buchar_string_index` removed.
- 19 new PASCALLI compile cases: `string_plus_concat_balanced`,
  `string_plus_append_in_place`, `string_index_read_write_balanced`,
  `read_every_target_balanced` and `readln_discards_line_end`, each
  heap-balanced; `string_index_zero_runtime_error` and
  `fixed_string_index_past_length_runtime_error`; nine located compile errors
  (`operator_string_plus_integer_error`,
  `operator_fixed_string_plus_real_error`,
  `operator_char_plus_char_to_char_error`, `index_real_on_array_error`,
  `index_boolean_on_fixed_string_error`, `index_on_integer_error`,
  `read_non_variable_error`, `read_boolean_error`,
  `read_const_parameter_error`); and the guide's `ai054_string_plus_type_error`
  and `ai055_string_index_out_of_range`. `ai036`, `ai038` and `ai039` gained
  lines.
- Existing goldens: `readln_scalar`'s BIR and LLVM, for the line skip after
  each `ReadLn`; the LLVM of eight string cases, whose embedded string fragment
  renumbered its private constants and nothing else.
- `docs/languages/pascalli/authoring/pascalli_ai_guide_master.md` and the
  generated guide; `docs/languages/pascalli/design_visions_and_plans.md` (B,
  C, string `+`, reading input); `docs/visions.md` (A, D); `docs/todo.md`.

## Generated files regenerated

- `bucle gen` for all three languages with the Stable generator before any
  diagnosis, and again after each generator or JSON change with the Dev one.
- `bucle submit --language pascalli --what all`, which moved only the four
  Stable products above.
- `docs/languages/pascalli/overview/pascalli_ai_guide.md` with
  `python tests/docs/render_snippet_docs.py`.
- `tests/runtime/runtime_abi_baseline.json` with
  `python tests/runtime/harvest_runtime_abi.py --write-baseline`.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Both compilers predated the integration merge, so Stable was built, all
  three languages generated with it, and Dev built before anything was
  diagnosed. Every defect above reproduced on that Stable compiler.
- Dev and Stable builds after the change: passed, warning-free.
- `test.py idempotence --build dev` for PASCALLI, BUCHAR and BUBAS: OK.
- Complete `--strategy parity --build dev`: PASCALLI compile (`--deep`) 294
  passed; PASCALLI frontend 83; BUBAS frontend 32; BUBAS compile 147; BUCHAR
  frontend 203; BUCHAR compile 1813. No failure.
- PASCALLI compile `--strategy parity --build stable`: 294 passed.
- `check_runtime_fragments.py`, `check_vocabulary_agreement.py`,
  `check_runtime_abi.py`, `check_runtime_ownership.py` and
  `bucle run --check-runtime-fragments`: all hold.
- Before any existing golden was accepted it was backed up, rewritten, and
  compared: the moved set was the predicted one, and every LLVM change but
  `readln_scalar`'s was a renaming of private string constants.
- Each new program by hand under `bucle run --heaptrc`, hardcoded and dynamic,
  at `-O 0` and `-O 2`: identical output in all four, balanced.
- `python tests/docs/validate_agent_docs.py`: OK.

## Remaining risk

- **Open work recorded.** `PASCALLI/ARRAY-BOUNDS`: an array subscript is still
  unchecked at run time. `PASCALLI/FIELD-INDEX`: no chain mixing a field and a
  subscript parses, so `r.name[1]` cannot be written. `PASCALLI/CHAR-LITERAL`:
  `'q'` is a `string`, so `s[1] := 'x'` is refused and a char is spelled
  `Chr(113)`; `char + integer` is still integer arithmetic.
  `PASCALLI/CODE-UNASSIGNED` now also names `F[i]` of a string result outside
  F's body, which reads `Chr(0)` as it did before.
- **`Read(s)` consumes its newline**, unlike Pascal's, which leaves it for the
  next read. Recorded in the design document and left as it was.
- **`Read(s[i])` reads the byte before it overwrites it**, because the argument
  is lowered in value position; a position out of range traps before input is
  consumed rather than after.
- **A one-byte char view is not hoisted.** `char + char` and the existing
  `string + char` arms take a stack buffer at the use, so a long loop at `-O 0`
  grows the stack, where the append path hoists its buffer.
- **The phase is no longer PASCALLI-only.** It changes core semantics,
  lowering, the generator and two runtime fragments, and BUCHAR's runtime; the
  code was kept as the branch named it.
