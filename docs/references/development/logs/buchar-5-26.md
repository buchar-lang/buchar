<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-26 - ARC-pointer collections as aggregate members

**Commit:** `74e94ce6` (2026-08-18)

`dynarray`, `list`, and `set` now compose as a record field and as a
static-array element, and a nested bracket literal builds a collection-element
aggregate. Spec, corrected failure table, and gate rationale:
`docs/references/phases/buchar-5-26.md` and BUCHAR's
`design_visions_and_plans.md`.

The recorded diagnosis was partly wrong and the corrected one is smaller. Layout
was never at fault: both sem-to-BIR mappings already agreed that a collection
member is an inline ARC pointer, and the ARC witness already deep-cloned on copy
and released on destroy. What was missing was *construction* — only a declaration
ever built a collection, so a member held the null its zero-init wrote and the
first runtime call dereferenced it. The reported `list has no member 'add'` was
not type loss at all: `list` spells the method `.append`, and that diagnostic is
reachable only from inside the resolver's `List` arm, so it proved the element
type had survived the subscript.

Construction is language-side, emitted at the record-construct and static-array
declaration sites from the same `emit_class1_default_value` a local declaration
uses, and by a runtime loop over the allocated length for a `dynarray` element so
a runtime extent needs no separate path. Core learns no collection-construction
protocol, whose arguments — a dynarray's extents, a set's key witness — are
language-shaped.

Slice 2 replaced DG-INIT-A's rank-based depth rule. A literal's nesting is
partitioned by the element type (`rank(T) + depth(elem(T))`), which is what
separates `dynarray[int, 2, 2]` from `dynarray[dynarray[int, 2], 2]` — the same
literal text, different types. All four propagate helpers now hand nested
sub-literals to one dispatcher, which is what makes DG-INIT-F's "one validator
owns every value position" true for nested positions and for the record
field-default position, which had never been wired to it at all.

Ownership turned out to be one question asked at several sites. An owned
aggregate rvalue is moved rather than cloned, so a construct temp must own every
ARC field it stores, and the temp must be withdrawn at every move site. Because
it is registered, an unbound record rvalue releases its fields at the statement
boundary through the aggregate half of the temp registry. The borrowed/owned
classifier has exactly one definition in core, because two that must agree is the
shape that leaks on one side and double-frees on the other.

**Files changed** — core `src/compiler/lowering/ops/lower_ops.cpp` and its
header, `include/bucle/compiler/lowering/context.hpp`; BUCHAR
`languages/buchar/lowering/src/lower_ops.cpp` and
`languages/buchar/sem/src/json_hooks.cpp`; 23 compile cases t719-t741; the phase
spec, BUCHAR's design document, and phase tracking.

**Generated files regenerated** — none. No grammar, language JSON, template, or
emitter changed, so no tracked or Dev generated product moved. The phase index
was regenerated.

**Validated** — BUCHAR compile parity 722/722; PASCALLI compile 99/99; BUBAS
compile 15/15 and frontend 15/15. Every new position was heap-checked with
`--heaptrc` and is leak-free, including the assignment, loop, and branch forms.
Both release presets configure and build, and cases verified against the Stable
binary match their goldens. Documentation validation and `git diff --check`
passed.

**Remaining risk** — An `array` element may not itself be an `array`; it is a
located rejection (t737), not silent breakage. Carrying the inline element layout
through the two sem-to-BIR mappings, the declaration alloca, and subscript
lowering is separate work, scheduled as BUCHAR/5-27, and nothing in the suite
used the form.

Three pre-existing defects were found and deliberately not fixed here, two of
them now scheduled. A record CONSTRUCTOR used directly as a call argument is
dropped and fails BIR verification — narrower than first reported, since a record
variable, a call result, and a constructor in a record-field argument all work,
and it reproduces with a record of one `int`, so it is unrelated to ARC:
BUCHAR/5-28. A member access on a type with no member surface is silently
accepted and emits nothing — general, not string-specific, since `i.foo` and
`f.bar` behave the same way, because the member resolver falls off the end and a
null resolved type reads as compatible: BUCHAR/1-19. And `sparsearray` /
`sparsematrix` members remain unconstructed, which this phase scoped out.

The runtime element-construction loop is emitted per dynarray declaration rather
than shared, which is correct but not compact.
