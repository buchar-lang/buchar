<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-29 - a `sparsematrix` record field cannot be indexed

**Commit:** `021b5381` (2026-09-08)

A finalised `sparsematrix` now reads at a coordinate identically through all
three ways of reaching one - a bare variable, a record field, and an
alias-qualified module export. The phase was specified as one position on the
record-field path; probing found the same refusal on the module-export path,
reached through the same resolver and the same helper, so it is fixed with it
rather than left as a second spelling of a closed defect.

The diagnosis in the specification was right and narrower than it looked.
Nothing about sparse layout, construction, ARC, or the runtime was at fault: a
`sparsematrix` field already constructed, copied, passed to a kernel, and freed
correctly. What was missing was that `buchar_subscript_elem_type` - the helper
the member resolver asks "which param is the element" - answers only for kinds
whose subscript yields an *addressable* element. A CSR read yields no address by
design, so it was never in that helper, and all three of its callers refused the
form. Lowering needed one new arm for the field reach and nothing at all for the
export reach, which already routed through the shared subscript path.

Two smaller divergences in the same helper closed with it. A `sparsearray` and a
`tuple` field got the generic "is not indexable" where a bare variable explains
*why* - a COO buffer has no addressable element order until finalisation, a
tuple is unpacked - and one `buchar_report_unindexable_kind` now gives all three
reaches the same sentence. `sparsearray` indexing stays refused; DG-INIT-D is
policy, not a gap.

DG-5-AB's write rejection needed the same treatment for the opposite reason.
`r.m[i, j] = v` and `sp.m[i, j] = v` never become a `SubscriptASTNode` - the
parser folds the subscript into the member expression - so the gate's existing
check could not see either, and only the read's own refusal had been standing in
for it. Teaching the read without teaching the write would have turned a refused
form into an accepted one.

One position was deliberately corrected beyond the specification, on SG1. A
sparse read was an LValue in the bare-variable path, which is a claim lowering
does not honour: it publishes `C.val` and never `C.addr`, precisely so a read
cannot silently become a structural insert. The claim let `ref a[i, j]` past the
`ref` addressability check and fail as `BIR verification failed: call to 'bump'
passes 0 argument(s)`. It is now an RValue in every reach, so the answer is a
located diagnostic. Repeating the LValue on the two new arms would have added
two more instances of that hole rather than closing it.

**Files changed** - `languages/buchar/sem/src/json_hooks.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`; compile cases t1034-t1036 (t1034
and both refusal cases carry a `spx.bu` module for the export reach); phase
tracking in `docs/todo.md`.

**Generated files regenerated** - none. No grammar, language JSON, template, or
emitter changed, so no tracked or Dev generated product moved and no `submit`
was required. `git status` shows only the two handwritten sources, the three
case directories, and the tracking documents. The phase index was regenerated.

**Validated** - BUCHAR compile parity 1019/1019 on the Dev tree and 1019/1019
hardcoded on the Stable tree - 1022 case directories less the three carrying a
pre-existing `harness.skip` (t59, t72, t73), all three new cases included;
PASCALLI compile parity 104/104; BUBAS compile
parity 18/18 and frontend parity 16/16. All three new cases passed the
parity-gated golden updater. Both release presets configure and build with no
warnings. Every new read position was heap-checked with `--heaptrc` and is
balanced - 60/60 for t1034's three reaches, 12/12 for the export reach alone -
and each was run from the shell rather than through the harness, because a
subprocess-launched teardown crash reports success. The functional case was
additionally verified through `bucle run` (JIT). BUCHAR regeneration is
idempotent and its 66 indexed products still match the submitted stable tree,
confirming no generated output drifted. Documentation validation and
`git diff --check` passed.

**Remaining risk** - None known for the phase itself. Three pre-existing defects
were found while probing and deliberately not fixed here; two are now scheduled.

Field access through a `ref <record>` parameter is broken generally, and is not
sparse-specific: on the Stable tree, `def peek(ref c: P) -> int: return c.n;` on
a record of one `int` returns a garbage integer, and a `dynarray` or
`sparsematrix` field segfaults. The member-expression record path takes its
struct pointer straight from the parameter slot with no reference unwrap, while
`load_dynarray_ptr` and `buchar_lower_subscript_impl` each have one for the same
shape. No case in the suite passes a record by `ref`, which is why nothing
caught it; t1034 was rewritten to avoid the form rather than depend on it.
Scheduled as `1-34`.

The member-expression bracket path does not check index arity for its element
kinds: `c.a[0, 1]` on an `array[int, 3]` field and `c.d[0, 1, 2]` on a
`dynarray[int, 4]` field both compile silently, the first dropping the extra
index and the second calling `buchar_dynarray_addr3` on a rank-1 array. This
phase added `buchar_check_bracket_indices` and called it only from the arms that
declare a fixed arity, rather than widen a diagnostic across kinds it does not
own. Scheduled as `1-35`.

Indexing a bare `set`, `string`, or scalar variable is silently accepted and
emits nothing, where the *field* spelling of each is correctly refused - the
bare subscript resolver falls off the end with no terminal message. It is the
mirror image of this phase's defect, with the field path the stricter of the
two, and belongs to the `1-19` silent-member-access class rather than here.
