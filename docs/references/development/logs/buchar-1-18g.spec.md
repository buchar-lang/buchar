<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-18G - strings through the text writer and reader

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open. Five gates, DG-1-18G-A through DG-1-18G-E, none resolved.**
Successor to BUCHAR/1-18D, which shipped `savetxt`, `loadtxt`, `textwriter` and
`textreader` for numbers and declined everything else by name.

`textwriter` and `textreader` carry numbers only. A program that computes a
label, a material name or a case identifier has nowhere to put it in a text
file, which is why `pde/fdm.bu` documents "BUCHAR has no door from a `string` to
a file" and why the `examples/buchar/pde` results carry their column names on
standard output instead of in the file they describe.

## What is refused today, and by what

One predicate, `buchar_text_elem_ok` in
`languages/buchar/sem/src/json_hooks.cpp`, decides what may cross the text
substrate. It admits `Integer`, `Real`, `Byte`, `Shortint`, `Word` and
`Longword`, and refuses the rest with a reason. For `Char`, `String` and
`FixedString` that reason is not an oversight, and it is the whole phase:

    text transfer carries numbers only; a character or string element
    needs a quoting rule this format does not define

The runtime side matches. `bucle_text_rt.c` offers `bucle_text_writer_cell_i64`
and `bucle_text_writer_cell_f64` and no third cell kind, and
`bucle_text_reader_next` fills a caller-owned rank-1 buffer of one `elemClass`
with a fixed `elemSize`. Neither shape has a place for a value whose length is
not known until it is read.

## Gates

**DG-1-18G-A - the quoting rule.** The refusal names this and nothing can be
built before it is decided. It has to answer three things at once: what happens
to a delimiter inside a field, to a quote inside a field, and to a newline
inside a field.

1. **RFC 4180 for every delimiter.** A field is quoted with `"` when it contains
   the delimiter, a quote or a newline; an embedded quote doubles. Universally
   understood, and a `csv` file this writes opens in anything.
2. Backslash escaping, as `\t`, `\n`, `\`. Simpler to write, simpler to read,
   and understood by nothing else.
3. **Refuse rather than quote**: a field carrying the delimiter, a quote or a
   newline is an `io_invalid` row and nothing of it is written. No format
   question at all, and a program that writes a free-form string sometimes
   fails at run time instead of at compile time.

Option 1 and option 3 compose: quote when the format defines quoting, refuse
when it does not. `whitespace` is the case that decides how much this matters,
because a quoting rule over a run of spaces is its own design.

**DG-1-18G-B - what a mixed row lands in on the way back.** This is the harder
gate and it is a language question rather than a format one. `textreader.next`
fills ONE rank-1 value of ONE element type - `dynarray[float, n]` resized, or an
`array` matched exactly. A row of `3.5, "copper", 7` has no such home.

1. A row destination that is a `record`, with the reader matching field types
   left to right. Reuses a shape the language already has and names the columns.
2. Two destinations, one numeric and one `dynarray[string, 1]`, with a column
   map saying which column goes where. No new type rules; an index to get wrong.
3. Per-column reads: `r.next()` advances, then `r.number(i)` and `r.text(i)`
   pull. A larger surface, and the only one that admits a column whose type
   varies by row.
4. Strings only, homogeneously: `dynarray[string, n]` as a row, mixed rows out
   of scope. Smallest phase; leaves the case the corpus actually wants - a label
   beside its numbers - unserved.

**DG-1-18G-C - how far the writer's variadic goes.** `w.append(...)` takes one
integer or `float` per column and the first row fixes the width. Admitting a
`string` argument is a semantic-hook change; admitting a mixed row is also a
statement that the file has a per-column type, which the reader in DG-1-18G-B
must then agree with. The two gates are one decision seen from each end and
should be resolved together.

**DG-1-18G-D - which of the three character types travel.** The refusal names
`Char`, `String` and `FixedString` in one arm. They are not one question: a
`char` is a number in most text formats and could travel as one; a
`FixedString` has a capacity the file does not record; a `String` is the case
actually asked for. Decide each, and say so in the diagnostic for the ones that
stay refused.

**DG-1-18G-E - does `savetxt` / `loadtxt` follow.** A `vector[string, n]` as a
whole-value transfer is the obvious neighbour and the same quoting rule serves
it. It is separable: the streaming pair is where a program builds a row at a
time, and the dense pair could stay numeric without making the streaming pair
incoherent. Deciding it late is cheap; deciding it twice is not.

## Implementation surface, once the gates are closed

* `languages/buchar/sem/src/json_hooks.cpp` - `buchar_text_elem_ok` admits what
  DG-1-18G-D decides, and the refusal text for what stays out is rewritten to
  say why that one in particular is still refused. `buchar_text_transferable`
  takes the row-shape decision from DG-1-18G-B.
* `src/compiler/backend/runtime/fragments/bucle_text_rt.c` - a third cell kind
  beside `bucle_text_writer_cell_i64` and `_cell_f64`, and a reader path that
  returns a length the caller did not know in advance. A string the reader
  produces is an owned ARC value and goes through
  `bucle_string_arc_from_bytes`, the door `bucle_rt_string.h` already declares
  and `bucle_args_rt` already uses.
* The five hand-synchronised sites a runtime fragment carries: `bucle_abi.json`,
  the fragment's `provides` list, the committed ABI baseline, `ALLOWED_CRT`, and
  the `bucle_rt_platform.h` door if any new CRT call is needed. An omitted
  `provides` entry links cleanly and fails only at call time.
* `languages/buchar/lowering/src/lower_ops.cpp` - the call sites for the new
  cell kind and row read.
* `docs/languages/buchar/overview/language_ai_guide.md` - the `textwriter` and
  `textreader` sections, and the line "Only numbers travel as text; `savebin`
  carries every other type exactly", which stops being true.

## Validation

* Round-trip every admitted type: write, read back, compare. A `string`
  containing the delimiter, a quote, a newline and non-ASCII UTF-8 is the row
  that decides whether DG-1-18G-A was implemented or merely chosen.
* An empty field and a field that is only whitespace, in both directions: these
  are where a quoting rule and a splitter disagree.
* Heap balance under `--heaptrc`. The reader hands out owned strings and a row
  loop is where a missing release compounds; a leak here is one per row.
* `--fault-alloc` over the reader, since a row read allocates and the failure
  path must latch `io_status` rather than trap.
* The refusals that remain must keep their goldens, and the ones that change
  must say something a reader can act on.

## Not in this phase

`1-32` holds the interchange formats `1-18` declined by name - self-describing
rank-N text, COO sparse text, Matrix Market, NPY, HDF5 - and one of its items,
*`print` and `input` rebased onto the text substrate*, becomes reachable only
once strings travel. That item stays in `1-32`: it is admissible only with
byte-identical goldens across the whole corpus, which is a campaign of its own
and not a consequence of this phase.

A schema-mismatch message channel is also `1-32`'s: `io_status` is a category
with no text, and this phase does not change that.
