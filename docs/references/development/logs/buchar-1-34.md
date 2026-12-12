<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-34 - a field reached through a `ref` record is the caller's field

**Commit:** `bee6e3c0` (2026-09-09)

A `ref r: T` slot holds the CALLER's address - the §1-1.6 prologue convention -
so reaching the aggregate costs one load. The member-expression record path took
`C.slots[objSym]` as the struct with no unwrap, which aliased field 0 with the
held pointer: a read answered with the address and a write overwrote it.
`def peek(ref c: p) -> int: return c.n;` on a record of one `int` returned a
garbage integer, and a `dynarray`, `list`, `set` or `sparsematrix` field
segfaulted or aborted on a bogus header. No case in the suite passed a record by
`ref`, which is why nothing caught it.

The fix is one unwrap, applied at the two sites that consume a slot as an
aggregate base pointer and lacked it. Every other such site in the file already
answers correctly, and the survey establishes why rather than assuming it:
`load_dynarray_ptr` and `buchar_view_addr` state the unwrap explicitly; a
static-array `ref` needs none because 5-12B binds its slot directly to the
caller's element-zero pointer; and six sites read `C.addr` BEFORE the slot -
`buchar_aggregate_lvalue_address`, which is the whole-record path and the reason
passing a `ref` record on by value already worked, plus the `.bud` value operand,
the text `writeraw` base, `buchar_variant_source_address`, and the variant and
static-array assignment fallbacks. What their order buys is that `C.addr` is
already unwrapped: `impl_buchar_lower_identifier` publishes the referent address
for a `ref[T]` identifier. That C.addr-first order was the alternative fix and
was rejected: it would have cost an unconditional lower of the object at every
ordinary `r.field` in the language, moving goldens for a defect in none of them.
The new `buchar_record_slot_address` states the unwrap instead, so the
non-reference path emits exactly what it did before and no existing golden moved.

Two findings widened the reported subject, and the maintainer chose to fold both
in rather than gate them, because each is the same missing unwrap reached by a
different spelling and neither adds a write set:

- **The defect is the `ref` binding, not the parameter.** The unwrap is keyed on
  the symbol's `ref[T]` declared type, so a local `var h: ref[point]` reached the
  same broken path - `h.x` read garbage and `h.y = 60` wrote into the binding
  itself. `t1050` separates the two spellings so neither can regress alone.
- **`ref a == b` answered `true` for two records that differ.** 5-6's field-wise
  compare acquires each record operand's address through
  `buchar_record_operand_addr`, the same way and with the same omission, so the
  comparison walked the held pointer's bytes. This half needed a DISCRIMINATING
  case rather than a passing one, because the defect's wrong answer was `true`;
  `t1051` asserts the unequal pair and the `!=` spelling.

The write half was worse than a wrong answer. `r.s = "second"` on a `string`
field stored an ARC pointer into the ref slot instead of the field, so the
caller's string never changed and the callee's held address was destroyed -
memory corruption of the callee frame, not merely a lost update. `t1048` carries
`expect_heap_balance` for that reason.

**Files changed** - `languages/buchar/lowering/src/lower_ops.cpp`; five compile
cases t1047-t1051; `docs/todo.md`; `docs/done.md`;
`docs/references/development/phase_index.md`.

**Generated files regenerated** - `bucle gen` was run for buchar, pascalli and
bubas before the first Dev build per the stale-`out/generated` rule. The edited
file is handwritten canonical source and appears in no `generated_files.json`
record, so nothing was derived from it and no `bucle submit` was required. No
grammar, language JSON, template, emitter, runtime C or `abi.json` changed, so
the runtime ABI baseline was not re-harvested and no tracked language product
moved. `phase_index.md` was regenerated.

**Validated** - both release presets build clean, with no error or warning in
either. BUCHAR compile parity 1029/1029 on Dev with the fix and the corpus
unchanged, which is the zero-regression measurement, then 1034/1034 with the five
new cases; BUCHAR compile hardcoded `--deep` 1034/1034; BUCHAR frontend parity
2/2; BUCHAR compile hardcoded 1034/1034 on Stable, which is the tree these
handwritten sources live in. The gate is `--strategy parity` plus
`--strategy hardcoded --deep` rather than `--strategy parity --deep`, per the
uncoded deep-parity finding in `todo.md`. No existing golden moved - `git status`
over `tests/` shows the five new case directories and nothing else - which is the
observable form of the claim that the non-reference path emits what it did before.

PASCALLI compile parity 104/104, BUBAS compile parity 18/18 and BUBAS frontend
parity 16/16 were run as insurance rather than obligation: the change is confined
to the BUCHAR lowering file, enters class L and not class K, and touches no core
or shared file. The four runtime audits - ABI, fragments, ownership, vocabulary -
pass unchanged, as they must, nothing runtime having been touched. Generation is
idempotent for all three languages. Documentation validation,
`sync_done_metadata.py --check` (0 repairs outstanding) and `git diff --check`
pass.

Twenty playground reductions under `local/playground/buchar/1-34/` were the
survey instrument and are the reason the case set is shaped as it is. They cover
every scalar field kind, `string`, `string[n]`, a nested record, a tuple, an
inline `array`, all four ARC-pointer collections, both sparse kinds, `complex`,
the folded subscript in each of its three arms, a local `ref` binding, two-frame
`ref` forwarding, `ref` to a field of a `ref` record, whole-record read and
write through a `ref`, `ref array[record, n]` element field access, and record
equality. Each was compiled to an executable and run from the shell under
`--heaptrc` - not through `subprocess`, which cannot see a teardown crash - each
`allocs == frees`, `live=0`, exit 0.

Sixteen of the twenty answered wrongly, segfaulted or aborted before the change
and correctly after. Three answered correctly both before and after - the variant
`ref`, a whole-record WRITE through a `ref`, and a `ref array[record, n]`
element's field - and they are the reason the fix is two sites rather than more:
each already reaches its base through the C.addr-first order. The twentieth, a
whole-record READ through a `ref`, was measured only after the change, its
pre-fix run having been lost to a reserved-word collision in the probe itself; it
takes the same C.addr-first path as the write, so it is grouped with those three
by argument rather than by measurement, which is the one place this report
reasons where it could not measure.

**Remaining risk** - the two member-expression defects recorded under
*Constraints class L carries* were met by the survey, as the queue entry said
they would be, and both reproduce unchanged: an `assoc` field subscript still
fails IR verification on the read and crashes on the write, and an `array` or
`dynarray` module export subscripted through an alias still aborts the compiler
with exit 127 and no diagnostic. Neither is this change's, and the evidence is
per-defect rather than asserted in bulk: the alias abort and the assoc field
WRITE were each run against the pre-fix Stable binary and behave identically
there, while the assoc field READ was run on both trees after the fix and still
fails IR verification in the same instruction - the shape `t1029` and `t1042`
already record as predating them. Both stay open where they are recorded. `t1048` therefore omits
`assoc`, stating why, exactly as `t1042` and `t1029` already do.

`buchar_record_slot_address`'s static-array exclusion is defensive rather than
load-bearing. Neither current caller can reach it - both require a record-typed
object, so a `ref[array]` symbol never arrives - and `ref a: array[pt, 2]` with
`a[1].x` was probed and answers correctly for a different reason: the subscript
carries no symbol, so the address path claims it. The guard is stated because the
helper is named for aggregates generally and the 5-12B invariant it encodes is
the kind a third caller would not think to check.

One measurement trap this survey walked into and is worth not repeating: a
single-field record hides the defect at field 0, because the address of the
record and the address of its first field are the same. `r.ages.len` on a
one-field record answered `0` both before and after the fix. Every case here
either reads a field past the first or carries more than one, which is what makes
the corpus discriminating rather than merely passing.
