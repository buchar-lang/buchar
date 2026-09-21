<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-23 - narrow collection elements are read at their declared width

**Commit:** `786a93aa` (2026-08-31)

Repaired the element-access half of BUCHAR/1-13's narrow-integer contract. A
narrow integer is STORED at its declared width and its VALUE travels 64 bits
wide; every collection already allocated and strided its buffer at the storage
width, but a run of element-access sites in BUCHAR lowering read that buffer
through the 64-bit value type. `bytes[0]` on `dynarray[uint8, 4] = [65, 66, 67,
68]` therefore answered 0x44434241, and `bytes[3]` answered 68 only because the
bytes past the buffer were zero - which is exactly what let the defect survive a
casual test.

The store direction needed no repair. `Op::Store` carries its slot type and
`bir_to_llvm` truncates a wider value into a narrower slot, which is why writes,
record construction, and static-array literal initialisation were already
correct. There is deliberately no matching widening backstop on a load - the
correct extension depends on a signedness the instruction does not carry - so
the widening belongs at the producer, where the element's semantic kind is still
in hand. One helper, `load_element_value`, now states that rule once and every
scalar element read routes through it.

The survey the phase asked for found the same disagreement in three shapes
rather than one, across every collection rather than `dynarray` alone. A wrong
LOAD WIDTH affected the dynarray, list, view, assoc-value and field-reached
(`obj.field[i]`) subscripts, `list.pop`, and collection-to-collection element
conversion. A wrong GEP STRIDE affected every view address helper (a view's
strides are in elements, so the element type is the stride), view construction,
and the static-array arms of both iteration substrates - `for x in a` over
`array[uint8, 3]` answered 65, 0, 0. A NARROW SSA VALUE escaping into flight
made the sparsematrix subscript fail IR verification outright. Separately, the
tuple literal stored its elements at the value type into fields laid out at the
storage type, so a tuple whose fields are all narrow was written past its own
end and read back as zero.

Narrow elements in the two sparse collections are now refused with a located
semantic diagnostic instead (DG-1-23-A). The sparse runtime has no
representation for them: `sparse_domain_elem_size` sizes every buffer from the
numeric domain alone and its numeric core copies one int64 or one double per
element, so the compiler sized a read temp at the declared width while the
runtime copied the domain width into it. Correcting the load width alone would
have turned a compile-time IR-verification failure into a runtime frame overrun,
which is strictly worse; the gate refuses the type where it is written, as the
set-key gate already does.

**Files changed** - `languages/buchar/lowering/src/lower_ops.cpp` (the
`load_element_value` helper and fourteen element-access sites),
`languages/buchar/sem/src/json_hooks.cpp` (the narrow sparse-element gate),
four new compile cases t967-t970, `docs/done.md`, `docs/todo.md`,
`docs/languages/buchar/design_visions_and_plans.md`, and the phase index.

**Generated files regenerated** - none required: both changed sources are
handwritten and appear in no `generated_files.json` record. All three languages
were nevertheless regenerated before the first Dev build of the phase, because
the Dev `bucle.exe` in this worktree predated the baseline and could not emit
`buchar_lower_assoc_construct`; Stable was built first to supply a current
generator. Scoped BUCHAR generation was idempotent across two cycles and all 66
indexed files matched the stable tree.

**Validated** - Dev and Stable release builds both clean, no warnings. BUCHAR
compile parity 949/949 (hardcoded and dynamic), BUCHAR frontend parity 2/2,
BUCHAR compile hardcoded on Stable 949/949, and focused Stable parity plus Dev
JIT for all four new cases. PASCALLI 36/36 frontend and 101/101 compile parity;
BUBAS 15/15 frontend and 17/17 compile parity. Runtime fragment audit 47/47
externals resolve under JIT; the runtime ABI baseline is unchanged, as the phase
adds no symbol. Every new case carries `expect_heap_balance` and passes it in
both execution lanes. The defect was reproduced against the untouched Stable
build before the fix and each repaired shape re-checked against it afterwards,
so none of the new coverage is vacuous.

The parallel JIT lane reports four failures - t904 through t907, the `direct_*`
solver cases - as `heap balance was not observed`. These are pre-existing and
unrelated: they pass when run focused with this change in place, and a control
run of the same parallel lane on the pristine baseline fails the same four plus
seven more.

**Remaining risk** - narrow elements in `sparsearray` and `sparsematrix` are
refused rather than supported; widening the sparse element model to (domain x
declared width x signedness) is unscheduled work. Two unrelated pre-existing
defects were found while validating and are recorded in `todo.md` as
`OTHER - a record's collection field is not default-constructed` and
`BUCLE/JIT-HEAP-PARALLEL`: the first drops `var b: B; b.items.append(7)`
silently whatever the element width, the second makes the parallel JIT lane
report a hard failure with no diagnostic. `set[T]` was not covered because
semantics already refuses every narrow key type.
