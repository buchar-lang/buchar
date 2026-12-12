<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-18G - strings through the text writer and reader

**Commit:** `cc33d16c` (2026-09-19)

`1-18D` shipped the text substrate for numbers and refused `char`, `string` and
`FixedString` in one arm whose reason named its own condition: such an element
"needs a quoting rule this format does not define". This phase supplies the
rule and everything that follows from it, so a program that computes a label
now has somewhere to put it.

The five gates DG-1-18G-A through DG-1-18G-E were all open at the start and all
resolved before any edit; the option analysis is in
`docs/languages/buchar/design_visions_and_plans.md`. The outcomes: RFC 4180
under `csv` and `tsv` composed with a refusal under `whitespace`; a `record` as
the mixed row, with `append` going exactly as far as the element predicate; all
three character types travelling; and the dense pair following by construction.

**The refusal under `whitespace` is not a failure of nerve, and the reason is in
the reader.** Under `whitespace` a RUN of blanks is one separator - that is what
makes an aligned column file readable - so a field holding a space cannot be
recovered whatever the writer does with it. A quoting rule that cannot be read
back is not a quoting rule. So the two halves compose: quote where the format
defines quoting, refuse where it does not. The refusal reuses machinery that was
already there: a cell the delimiter cannot spell marks the row, and `endrow`
drops it on the ragged row's own path, which is what keeps the sticky status
honest - it says the CALL was wrong, and a half-written row in the file would
make that a lie.

**Three additions to RFC 4180's own list, each forced by this reader rather than
chosen.** They are the difference between implementing the rule and merely
choosing it, and each was found by asking what the existing reader does to a
field the writer had just emitted.

* *Padding at either end is quoted.* This reader has always trimmed blanks
  around a `csv` separator - that is what makes `1, 2` two fields and not one
  with a leading space - so a field that is deliberately `" ab "` survives only
  if the quotes say so.
* *An empty field is written `""`, never as nothing.* A one-column row of the
  empty string would otherwise be an empty LINE, which this reader skips: the
  row would be written, read back, and silently not be there.
* *A first field beginning with `#` is quoted.* A `#` line is a comment the
  reader passes over, so the same disappearance would happen to a row whose
  first column is a label starting with `#`. Under `whitespace` that field is
  refused instead, which is the same composition the gate made for the delimiter
  itself.

**A newline inside a quoted field made a logical row wider than a physical
line**, and that is the one place the change reached code neither the writer nor
the element predicate owns. Both readers had to learn to keep going while the
line so far ends inside an open quote - `text_reader_line` by joining, and
`text_next_line` by extending the region it reports - and they had to AGREE
about the bytes of an embedded terminator. `loadtxt` parses the field where it
lies and cannot normalise a `CRLF` inside it, so the streaming reader does not
either: both strip only the final terminator's CR. A file this writer produced
carries LF alone, so a round trip through either is exact; the two differing
over one byte of a foreign CRLF file would have been worse than either choice.

**The record row carries addresses rather than offsets, and that is a boundary
decision.** `bucle_text_reader_row` takes a `{class, width}` pair per column and
a pointer per column. An offset table would have made the fragment, or the
lowering filling it, a second authority on how a record is laid out; `gep_struct`
asks the backend instead, so exactly one thing knows the layout and it is the
thing that chose it. The runtime learns a row shape and never a record, which is
the same neutral vocabulary the rank-1 path already took - one entry per column
instead of one for all of them (LA1).

**The mixed row validates before it fills, and it matters more here than on the
rank-1 path.** A string column RELEASES the reference it overwrites, so a fill
that failed half way would leave the record holding some of this row and some of
the last one, with no way back. Two passes over the same driver - the discipline
BUCHAR/1-28 established for the numeric driver - make the destination untouched
on any refusal, which a case asserts directly.

**The homogeneous numeric driver was left alone on purpose.** Its accepted set
is what every existing text golden asserts, and a driver shared with the new
shapes would have put that set at risk to save a loop. The new driver shares the
SCANNERS with it and not the loop, and `t979`, `t980` and `t1023` moving only
where the phase intended is the evidence that this was the right cut.

**One latent defect was found and fixed rather than left.** `text_out_bytes`
flushed the output block and then copied, which is correct only while every cell
is a number under fifty bytes; a `string` cell is as long as the string, so a
single field could exceed the whole block and write past its end. It now chunks,
exactly as `text_writer_bytes` beside it already did - the same fix BUCHAR/1-28
made on the writer's side, arriving on the one-shot side for the reason that
made it reachable.

**The non-ASCII field is compared rather than printed, and the harness is why.**
The validation obligation asks for a `string` carrying non-ASCII UTF-8 through
the round trip, and printing it would have made this the corpus's first golden
with a non-ASCII byte in it. It was, briefly: the harness captured `café`
through a code page that re-encoded the two UTF-8 bytes as four - `c4 82 c2 a9`
for `c3 a9` - and stored the mangled form. Parity passed, because the capture
mangles identically every run, so the golden would have been a stable record of
the wrong bytes. The case now asserts the field's length and its equality with
the literal it was written from, which proves the bytes survived exactly and
proves it more strictly than a glyph does, and the file on disk still carries
real UTF-8 - `63 61 66 c3 a9`. No other compile golden contains a non-ASCII
byte, so nothing established was being followed.

**Files changed**

* `src/compiler/backend/runtime/fragments/bucle_text_rt.c` - the quoting rule
  and its read half, the three character element codes, the mixed-row driver and
  `bucle_text_reader_row`, the two writer cell entry points, logical-line joining
  in both readers, and the `text_out_bytes` chunking fix.
* `src/compiler/backend/runtime/bucle_abi.json` - three new function records.
* `src/compiler/backend/runtime/runtime_fragment.cpp` - the fragment's
  `provides` list.
* `tests/runtime/runtime_abi_baseline.json` - the three new symbols.
* `languages/buchar/sem/src/json_hooks.cpp` - `buchar_text_elem_ok` admits the
  three character types; `buchar_text_transferable` admits a `record` as a
  streamed row and refuses it as a whole-value transfer, and refuses a tuple by
  name; three stale refusal texts rewritten.
* `languages/buchar/lowering/src/lower_ops.cpp` - the element-code table
  extracted to `buchar_bud_scalar_code` so the row shape and the whole-value
  shapes share one authority; `char`/`string`/`string[N]` cells on `append`;
  `buchar_text_row_columns` and the record arm of `next`.
* `tests/buchar/cases/compile/t1099_text_strings/` (new),
  `tests/buchar/cases/compile/t1100_text_record_row/` (new),
  `tests/buchar/cases/compile/t980_text_surface_errors/`,
  `tests/buchar/cases/compile/guide_ai_187/`,
  `tests/buchar/cases/frontend/guide/guide_ai_187_positive/`,
  `tests/buchar/cases/frontend/guide/ai_194|ai_195|ai_196/` (new).
* `docs/languages/buchar/authoring/language_ai_guide_master.md` and its
  generated `overview/language_ai_guide.md`.
* `docs/languages/buchar/design_visions_and_plans.md` - the five resolved gates.
* `examples/buchar/pde/01|02|03/main.bu` and
  `examples/buchar/data/04_text_rows/main.bu` - four comments that asserted
  "BUCHAR has no door from a `string` to a file", which this phase made false.

**Generated files regenerated**

* `bucle gen --language buchar|pascalli|bubas` and
  `bucle submit --language buchar --what all` (66 records promoted, all
  byte-identical - no canonical generator input changed).
* `python tests/docs/render_snippet_docs.py` - the four BUCHAR user documents.
* `python tests/runtime/harvest_runtime_abi.py --write-baseline`.
* `python tests/docs/generate_phase_index.py`.

**Validated**

* Dev build and Stable build, both clean, no warnings.
* BUCHAR compile parity on Dev: 1171 passed, 0 failed.
* BUCHAR compile hardcoded on Stable: 1171 passed, 0 failed.
* BUCHAR frontend parity: 190 passed, 0 failed.
* PASCALLI compile 109, PASCALLI frontend 36, BUBAS compile 19, BUBAS frontend
  16 - all parity, all passed, 0 failed.
* Generation idempotence for all three languages: buchar 66, pascalli 76,
  bubas 47 indexed files match the stable tree.
* `tests/runtime/check_runtime_fragments.py`, `check_runtime_abi.py`,
  `check_runtime_ownership.py`, `check_vocabulary_agreement.py`,
  `check_clean_machine.py` - all pass. `check_program_target.py` FAILS, and it
  was already failing before this phase; see *Remaining risk*.
* BUCHAR examples: `tests/examples/check_examples.py`, 51 of 51.
* Heap balance under `--heaptrc` on `t1099` and `t1100`, both of which hand out
  owned strings in a row loop, which is where a missing release compounds.
* `--fault-alloc` swept over every injection point of both new cases: each point
  either completes or terminates with a named diagnostic, and none produces an
  access violation.
* A standalone C harness over the fragment with the ARC and string adapters
  stubbed, covering the quoting rule's bytes on disk, both readers over a
  multi-line quoted field, the unterminated-quote refusal, the record row's
  untouched-destination promise, and string-leak balance. It is scaffolding and
  is not committed; the cases above assert the same behaviour through the
  language.
* `python tests/docs/validate_agent_docs.py`, `test.py idempotence`, and
  `git diff --check`.

**Remaining risk**

* **`--fault-alloc` terminates rather than latching `io_status`, and the phase
  specification asked for the opposite.** The bullet predates RUNTIME-8's stated
  convention - "an allocation result is never stored unchecked: everything takes
  a checked door, which traps with a diagnostic naming the operation" - which the
  reader's own line and window buffers have followed since `1-18D`. A reader that
  latched instead would need a fallible door for `bucle_string_arc_from_bytes`,
  which is a language adapter and not this phase's to change. The swept
  behaviour is a named diagnostic at every point, never an access violation, so
  the deviation is from the bullet and not from the error model.
* **A `CRLF` inside a quoted field survives as `CR` `LF` in the value.** Both
  readers agree, and a file this writer produced cannot contain one, but a
  foreign CRLF file with an embedded newline yields a field two bytes longer than
  a reader expecting normalisation would predict.
* **The element-code table is now restated in three places rather than two.**
  `bucle_bud_rt.c`, `bucle_text_rt.c` and the format reference pin the numbers;
  `1-18D` already listed this and the addition of three codes widens it without
  changing its shape. The compiler side improved rather than worsened - one
  authority now serves the row shape and the whole-value shapes.
* **`read_sparse` is harvested as a runtime symbol and is not one.** The ABI
  harvester attributes any `read_`/`write_` prefixed symbol to BUCLE, and
  `t1051`'s user function of that name collides with the heuristic. It predates
  this phase - `t1051` shipped in `BUCHAR/1-34` and the committed baseline never
  carried the entry - and the regenerated baseline here excludes it so the audit
  reports exactly the three genuine additions. The heuristic itself is untouched
  and still mis-attributes.
* **`check_program_target.py` fails; two of its six mnemonics are this phase's
  and four are not.** It reports `fldl`, `fstp`, `fstpl`, `movbeq`, `shrxl` and
  `vpcmpeqb` as outside the committed instruction baseline. All six are inside
  the pinned `x86-64-v3` level, so the check's first clause passes trivially -
  x87 sits in the psABI v1 baseline and `MOVBE`, `BMI2` and `AVX2` are v3 - and
  the question the re-record prompt actually asks is its second clause, whether
  the codegen is intended. Each was traced to a symbol:

  * `vpcmpeqb` and `shrxl` **are this phase's**: they are the byte-scanning
    loops of `text_out_cell`, `bucle_text_writer_cell_str` and
    `bucle_text_load`, vectorised. Note for anyone re-checking this by case
    selection: they also appear in programs with no text I/O in their own
    source, because `languages/buchar/stdlib/pde/fdm.bu` itself calls `savetxt`
    and `loadtxt`, so every program importing `pde.fdm` links the text
    fragment. Source-level absence of text I/O does not mean the fragment is
    absent.
  * `movbeq` is **not** this phase's: it is LLVM's `memcmp` expansion for
    BUCHAR string comparison - two big-endian 8-byte loads and one compare,
    which is how a 64-bit compare yields lexicographic order. It appears in
    `main.obj` of `t1091_fdm_settings_from_command_line`, in generated program
    code, and `movbel` is already in the baseline.
  * `fldl`, `fstp` and `fstpl` are **not** this phase's, and they have a root
    cause worth a decision of its own - see the next bullet.

  Not re-recorded, deliberately: `--write-baseline` rewrites the whole
  vocabulary, so running it here would fold two unrelated pre-existing codegen
  facts into this phase's diff, and the baseline records only the mnemonic, not
  the reason.
* **BUCHAR returns a record by value in LLVM IR, and a third floating-point
  field spills into the x87 stack.** This is the root cause of `fldl`, `fstp`
  and `fstpl`, it predates this phase, and it is a codegen question rather than
  a baseline one.

  A BUCHAR function returning a `record` lowers to a direct aggregate return
  with no `sret` - `define { double, double, double } @make(double)`. LLVM's
  x86-64 return convention assigns floating-point returns to `XMM0` and `XMM1`
  and overflows the rest onto the x87 stack, so the third field leaves the
  callee as `fldl <slot>` before `retq` and the caller either pops it with
  `fstp %st(0)` or stores it with `fstpl`. Reproduced minimally: a record of two
  floats emits no x87, a record of three emits it, deterministically. In
  `t1081_fdm_boundary_conditions` the x87 is in `fdm.obj` and `main.obj` -
  generated module and program code - and never in the runtime module.

  **Arithmetic precision is not at risk in this pattern**, which is worth
  stating because it is the first thing x87 suggests. The value is transported,
  never computed on: `fldl` widens a 64-bit double to the 80-bit register
  exactly, and `fstpl` rounds it back to the same 64-bit value. There is no
  double-rounding because no operation happens in between.

  What is worth deciding is the aggregate return itself. A 24-byte return is not
  the Win64 ABI's by-value case - it belongs in a hidden `sret` pointer - so the
  x87 traffic is a symptom of the lowering choice rather than of a numerical
  one. Nothing external can observe the mismatch today, because these are
  internal module functions and both sides are generated by the same compiler;
  it would matter if such a type ever crossed the public provider ABI
  BUCHAR/7-2D froze. The costs meanwhile are a slower return path and an x87
  stack that every caller must remember to pop.
* **A record row is a FLAT row of scalars.** A nested record, an array field or a
  variant field is refused by the column predicate rather than walked. That is
  the same boundary the rank-1 path has, but a program whose natural row has a
  nested field must flatten it by hand.
* **`print` and `input` are still not rebased onto the text substrate.** That
  item becomes reachable now that strings travel, and it stays with `1-32` as
  that phase said it would: it is admissible only with byte-identical goldens
  across the whole corpus, which is a campaign of its own.
