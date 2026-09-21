<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-18D - buffered numerical text, and a format that states nothing

**Commit:** `60df7589` (2026-09-01)

The campaign's last slice, and the one whose subject matter is a file format
rather than a mechanism: `savetxt`, `loadtxt`, `textwriter` and `textreader`
over dense rank-1 and rank-2 numeric values, with whitespace, CSV and TSV. It is
the interoperable half of `1-18` - a `.bud` file is exact and is read by nothing
else, while a two-column text file is read by every tool a physicist already
has.

**The bitcode question the roadmap flagged had already been answered.** The
slice's own specification said a `strtod`-class scanner "is not maintainable as
hand-built IR", which was true when the alternatives were IRBuilder and a
hand-rolled bitcode pipeline. `BUCLE/RUNTIME` removed the choice: the scanner is
ordinary C in `bucle_text_rt.c`, `bucle_add_runtime_fragment` performs every
step, and the only decision left was where the fragment boundary falls. W4 had
already named that cut before any of the three files existed - the handle knows
no format, the container knows framing, the text substrate knows scanning - so a
program that writes only a `.bud` snapshot links no scanner and one that writes
only a log links no CRC table.

**DG-1-18-K settled four things the roadmap left open.** The slice is dense
rank-1/2 plus the two handles, with self-describing rank-N and COO text deferred
to a successor and refused here by name. A float is written at seventeen
significant digits, which is what round-trips an IEEE double, so
`savetxt`/`loadtxt` is a round trip a golden asserts with `==` rather than with a
tolerance - the existing `%g` door is six digits and would silently have lost
eleven. The delimiter is a validated literal word rather than a character, and
that was forced rather than preferred: BUCHAR performs no escape processing on a
string literal, so `"\t"` is two characters and a tab cannot be spelled at all.

**The shape contract is the one thing a text file cannot carry, and BUCHAR
already had the rule.** A `.bud` file states its schema and is refused on
mismatch; a text file states nothing, so the contract has to come from the
destination. An `array` guarantees its extents for the life of the value, so
they bind and a file that disagrees is `io_format`; a `dynarray` - and therefore
`vector` and `matrix`, which DG-5-C made spellings of one - has an initial size
rather than a guarantee, so it is resized to what the file holds. That is the
same asymmetry `1-18B` encodes as `kBudSArray` against `kBudDArray`, applied to
a second format rather than invented for one, and it is why the two formats
share `buchar_bud_describe_value` unchanged: the storage code, the element code,
the width and the two extent vectors exist once and are read by both.

**Reading is deliberately more permissive than writing.** The writer emits LF,
no header, no trailing delimiter, and one row per line. The reader accepts CRLF,
blank lines, `#` comment lines and runs of padding, because the file may have
been written by numpy - and `t978` proves it on committed fixtures that this
compiler did not produce. The refusal set is not an implementation gap but a set
of format designs deferred: `complex` would have to choose between `1+2i` and
two columns, `bool` between `true` and `1`, a string a quoting rule. Each is
refused with a located diagnostic naming what it would take, and `savebin` is
exact today.

**Two defects found by probing rather than by reading, both silent.** The line
cutter originally replaced each terminator with a NUL in place, which is correct
for one pass and wrong for two: `loadtxt` walks its buffer twice, and the second
walk found every line after the first already terminated, so only the first row
of every file was filled. Every scanner now takes a limit and writes nothing.
Separately, `tsv` read as one run-on field, because the pad-skipper treated a tab
as ignorable whitespace and consumed the separator before the separator test
could see it; padding is now delimiter-dependent, and under `tsv` it is a space
and not a tab.

**A third was found by a test asserting the wrong thing, which is the one worth
recording.** `t979` asserted that a ragged row leaves the file intact, and it did
not: cells were formatted straight into the output block, so a rejected row's
cells were already buffered - and, for a large enough row, already on disk -
when `endrow` discovered the width was wrong. `BUCLE_IO_INVALID` says the call
was wrong and the file is intact, and it was a lie. Cells now accumulate in a
per-handle row staging buffer and `endrow` either appends the whole row or drops
it, which also makes a mid-row `flush` well defined: it writes complete rows
only.

**Files changed**

* `src/compiler/backend/runtime/fragments/bucle_text_rt.c` - new; the fragment.
* `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` - three doors:
  `bucle_rt_format_f64_prec` for `%.*g`, and `bucle_rt_scan_f64`/`_i64`, which
  are the existing `parse` pair with the end pointer KEPT. That is the whole
  difference and it is why they are four doors: `parse` answers what a string
  means, which is what `VAL` and `float(string)` ask; `scan` answers where the
  next value starts, which is what a loader asks, and a loader built on `parse`
  would copy every field into a NUL-terminated scratch.
* `src/compiler/backend/runtime/bucle_abi.json` - the `text` domain and 22
  symbols. `src/compiler/backend/runtime/runtime_fragment.cpp` - the
  registration and its `provides` list. `CMakeLists.txt` - the declaration and
  the dependency.
* `include/bucle/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp` -
  `SaveTxt`, `LoadTxt`, `TextWriter`, `TextReader`. The last four of
  DG-1-18-A's nine, and the whole of what the slice cost core. That gate's
  arithmetic closes exactly: five handle types and about forty operations cost
  core nine enumerators, because only a constructor and a one-shot convenience
  can be a free function.
* `languages/buchar/sem/buchar_sem.json`, `languages/buchar/sem/src/json_hooks.cpp`
  - the four builtins, the two interned handle types, the delimiter vocabulary,
  the refusal set, two member tables, and the campaign's first VARIADIC method:
  `append` is spelled with an arity of `-1` because a row is however many cells
  the program has.
* `languages/buchar/lowering/src/lower_ops.cpp` - four builtin arms and two
  member families. `append` lowers to one cell call per column plus a row
  terminator rather than to a call taking a buffer, so a mixed integer/float row
  costs nothing and no array is materialized to describe it.
* `tests/runtime/check_runtime_fragments.py` - `strtod` returns to
  `ALLOWED_CRT`. It left with `RUNTIME-5` when its only emitter moved to the
  `atof` door; this is the first caller that needs the end pointer, and there is
  no way to span-parse without one. It is the slice's only new demand on the C
  runtime.
* `tests/buchar/cases/compile/t976`-`t980`, with committed fixtures for `t978`.
* `.gitattributes` - a text-I/O fixture is exempted from `text=auto`. One of
  them carries CRLF on purpose, which is the whole of what it proves, and
  normalizing it would have left the case passing while testing nothing. The
  `.bud` fixtures already needed this and took `binary`; these take `-text`, so
  they stay readable in a diff.
* `docs/languages/buchar/overview/language_ai_guide.md` - the surface, written
  to the guide's snippet-first form.

**Generated files regenerated**

`bucle gen --language buchar|pascalli|bubas`, then
`bucle submit --language buchar --what all` (66 promoted; only
`languages/buchar/sem/src/package.cpp` changed, which embeds the sem JSON
verbatim). `tests/runtime/runtime_abi_baseline.json` re-harvested.
`docs/references/development/phase_index.md` regenerated.

**Validated**

* BUCHAR compile, `--strategy parity`, dev - full suite.
* The runtime fragment mechanism holds; `bucle run --check-runtime-fragments`
  resolves every external, the text fragment's included.
* Every behavioural case carries `expect_heap_balance`, and each executable was
  additionally run from a shell, because `bucle run` returns 0 from a subprocess
  for a teardown crash and the harness cannot see one.

**Remaining risk**

* **No performance case for the dense fast path, and now none for the text
  scanner either.** `1-18E` left this obligation and this slice does not
  discharge it. The text path has no fast path to lose - every element is
  formatted and scanned individually by construction - so the exposure is the
  `.bud` one, unchanged.
* **`loadtxt` holds the whole file in memory.** Stated in the fragment rather
  than hidden: a text file of N numbers is roughly 20N bytes against 8N parsed,
  so the buffer is the larger of the two and a file that will not fit will not
  load. `textreader` is the entry point for a file that large and streams; the
  guide should carry that sentence.
* **A resized destination is not restored on a failed load.** A fixed one is -
  nothing is written until the whole file is scanned and every field proved a
  number - but a heap destination is resized before the fill, and the resize is
  the language's and cannot be undone from the container. That is the contract
  `bucle_bud_load`'s thunked arm already carries, so it is consistent rather
  than new, but it is a real asymmetry a program can observe.
* **The delimiter vocabulary is a third hand-synchronised ordinal table**, after
  the file modes and the stream modes. The words live only in `json_hooks.cpp`
  and the ordinals only in `bucle_text_rt.c`, and nothing generates one from the
  other.
* **A row wider than the 64 KiB output block takes an untested path.** It is
  written straight through to the stream rather than staged, and the branch is
  correct by inspection only: reaching it needs an `append` of some four
  thousand columns, which cannot be spelled in a source file. `savetxt` does not
  share the path - it emits at most one cell per call into the block and flushes
  when full, so a long line is chunked - so the exposure is `textwriter` alone.
* The nine scalar element codes are restated in `bucle_text_rt.c` from
  `bucle_bud_rt.c`'s copy. They are pinned by the format reference and cannot be
  renumbered, but the restatement is a fourth place that would have to change if
  they ever were.
