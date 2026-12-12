<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-28 - pass address-only aggregate rvalues as call arguments

**Commit:** `a6b3c32a` (2026-08-18)

Inline record and tuple value parameters now use a caller-address/callee-copy
ABI. A constructor or lvalue passes its existing storage directly; an operand
that already exists as an SSA value, such as a returned record or tuple literal,
is spilled by the caller. The callee bulk-copies into its own slot, preserving
parameter independence without materialising an address-only constructor as a
whole aggregate SSA value. `own` parameters retain their Model-B ARC copy-in,
while default parameters borrow ARC leaves only for the call's duration.

Imported function stubs use the same aggregate-parameter signature as their
owning unit, so same-file and separately compiled calls agree. DG-5-28-A records
why the caller-side adapter was selected over constructing directly into a
callee slot.

**Files changed** — the generic call collector and its opt-in API; BUCHAR
function/callable signature construction, callee parameter prologue, and import
stub declaration; the new t785 behavioral case; BUCHAR design rationale;
`docs/todo.md`, this completion record, and the generated phase index. The
closed phase specification was removed.

**Generated files regenerated** — the phase index was regenerated. The t785
stdout golden was added with the case. No compiler or language generated product
changed because both lowering paths call the same handwritten operations.

**Validated** — both BUCHAR Dev and Stable release presets configured and built
successfully. Focused hardcoded/dynamic parity passed t785 (constructor address,
large fixed-string record, named slot, returned-record spill, tuple-literal
spill, and ARC-bearing default and `own` parameters), t328 (imported record
parameter), t408, t409, t416, t266, and t302. Stable hardcoded execution passed
t785 and t328. The final complete
BUCHAR compile parity run passed 722 cases and failed 22 unrelated baseline
cases: parser diagnostics t195, t196, t214, t219, t220, t221, and t592, plus the
hardcoded/dynamic complex-number set t746 through t760. An earlier complete run
also exposed t328's imported-stub ABI mismatch; it was fixed before the final
run. Deep comparison for t785 found identical hardcoded/dynamic BIR and LLVM;
the harness's aggregate deep gate still failed on semantic type-ID ordering, as
confirmed independently on unchanged t408. PASCALLI compile parity passed 99/99
and BUBAS compile parity passed 15/15.

**Remaining risk** — no live BUCHAR case exercises an indirect function value
whose parameter is a record or tuple; the callable-type adapter covers that ABI,
but direct and imported calls provide the executable regression floor. The 22
unrelated complete-suite failures and the pre-existing deep semantic-dump parity
failure remain outside this phase.
