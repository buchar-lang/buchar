<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-34 - the reference-binding conventions BUCHAR/5-33 left standing

**Commit:** `a270c2a2` (2026-09-26)

All three findings BUCHAR/5-33's survey turned up are closed. S2 made the
augmented assignment mean its binary spelling, which is the rule that decides
it; S1 and S3 were resolved together by DG-5-34-A, which normalised the one
reference slot that was not an address.

The phase took all three. It did not take the `assoc` and `dynarray`
member-expression pair, which still needs re-homing deliberately - the fourth
decline for the reason the three before it gave.

## S2 - `a op= b` means `a = a op b`

### What the defect was

The augmented assignment consulted no operator rule at all. Its semantic rule
ran one hook, `hook_buchar_validate_assignment_target`, which asks only whether
the target is writable. Nothing typed the node, nothing looked at the operator,
and nothing compared the operands - so lowering selected `add_i64` or `add_f64`
from an `fp` flag and handed the instruction whatever it was given.

The survey the specification asked for, run by target kind on the Stable tree
before any change:

| Target of `+=` | Before | Binary spelling before |
| --- | --- | --- |
| `int`, `float` | correct | correct |
| `int` += `float` | 3 (truncates) | refused |
| `complex` | correct (1-3C) | correct |
| `float` += `complex` | IR verification failed | refused |
| `bool` | **printed `false`** | refused |
| `quantity`, same dimension | correct | correct |
| `quantity`, **mismatched dimension** | **printed `7 [newton]`** | refused, dimensions |
| `string` | `add ptr`, IR verification failed | `Qab` |
| `string` += numeric | IR verification failed | `Q3` |
| `string` with `-=`, `*=`, `/=`, `%=` | IR verification failed | refused |
| `string[N]` | IR verification failed | `Qab` |
| `list`, `set`, `array`, record | IR verification failed | refused |
| `list` += bracket literal | **silent no-op** | refused |
| `dynarray`, `vector[D, n]` | IR verification failed | element-wise, correct |

Three of those rows are worse than the IR failures around them, because they
produced an answer. `b += true` added 1 to 1 and truncated the 2 back to `i1`.
`l += [3]` emitted nothing at all. And `f += m` added a `meter` to a `newton` in
the language whose subject is dimensional analysis, while `f = f + m` had always
refused it - not through a hole in the dimension algebra, but because nothing
invoked that algebra.

### The decision

The specification offered two readings and asked the phase to choose one and
state it. **`s += t` means `s = s + t`.** The evidence made it close to forced:
every row of the right-hand column above is already correct, so the binary
operator table and the hooks below it *are* the rule, and the augmented form
simply was not asking them. Refusing `+=` on a string would have invented a
second rule to contradict the first.

`AGENTS.md` SG1 names raw LLVM in a type error's output as the signature of a
semantic-pass defect. It was the right diagnosis: the defect was a missing pass,
not a missing lowering arm.

### What changed

One accessor - `buchar_binary_operands` and `buchar_binary_operator` - returns a
node's operand pair and operator in either spelling: `LHS`/`RHS` with `+`, or
`TARGET`/`VALUE` with the `=` stripped from `+=`. The eight hooks that decide
what an operator means between two types now read through it, so they serve both
spellings unchanged. A comparison is never stripped: only an `AugAssignASTNode`
reaches that branch, because only it lacks `LHS`.

`aug_assignment_target_validation` then gained the same chain
`binary_operator_type` has. `hook_buchar_aug_assign_binary_typing` runs the
operator table with the stripped operator - running the table from a hook rather
than reusing the declarative `apply_binary_operator_typing` step is what allows
that, since the step reads the node's `op` field verbatim and this node spells
`+=`. The seven language hooks then refine the result as they do for any binary
node, `hook_buchar_operand_type_error` reports an error result, and
`hook_buchar_validate_aug_assignment_type` checks the result lands back in the
target.

One conversion is allowed that an ordinary assignment does not allow, because
BUCHAR already had it: within the integer and real types the result converts
back to the target, so `i += 2.5` leaves 3 and `i8 += 2` stays an `int8`. The
exception stops at the domain boundary, which is why `f += complex(1., 2.)` is
refused - a `complex` fits a `float` in neither spelling.

In lowering, `buchar_lower_aug_assign_as_binary` takes the targets the scalar
read-modify-write cannot express. A linear-algebra collection goes to the same
5-8b lowerer the binary operator uses, reading the result type the node now
carries. A string-like target concatenates through `bucle_string_view_concat`,
which is representation-neutral - an ARC `string` and an inline `string[N]` both
present as (data, length) - and stringifies a numeric operand first, as 5-16
does. Both then store through `impl_assign_value_at` rather than a bare store,
for the reason BUCHAR/5-33 recorded one function away: the result is an owned
+1 and the old value has to be released before it is overwritten.

The op carries the clone table the plain assignment carries, which is why its
signature, `buchar_lower.json`, the dynamic dispatcher and
`emit_lower_package.cpp` all moved together. No core lowering op changed.

## S1 and S3 - DG-5-34-A

### What the gate turned on

The specification expected S1 to be ungated: make the local declaration follow
the parameter convention, where a `ref[array[T, n]]` slot IS the caller's
element-zero pointer rather than holding it. Measurement changed that premise.

The local's rebind **worked already**. `h = ref b` stores the new address into
the slot, because the local path allocates one. Adopting the parameter
convention would have taken that away - and not by refusing it, but by writing
the new address into `a[0]`, which is what the parameter form already did:

```buchar
var g: array[int, 3] = [11, 12, 13];
def repoint(ref v: array[int, 3]) -> void:
    v = ref g;                  # stored g's address into the CALLER's a[0]
::
```

That is a silent memory corruption in the convention S1 proposed adopting, and a
`ref v: int` parameter rebinds correctly, so rebinding a `ref` parameter is a
live feature rather than an accident. Making the two agree therefore had no free
answer, and the choice went to the gate with the three options the specification
sketched.

### The decision

**Option (c): normalise.** Every `ref[T]` slot holds an address, this referent
kind included. The parameter prologue allocates a slot and stores the incoming
element-zero pointer; `buchar_record_slot_address` drops its exemption and
answers the same way for every referent kind; the subscript path, which was the
fourth consumer the per-site convention never reached, asks it rather than
reading `C.slots[sym]` raw.

The calling convention is untouched - the caller still passes an element-zero
pointer - so BUCHAR/5-12B's ABI stands and `t1134`'s parameter forms are
unchanged. Only the callee's own slot takes the shape every other referent kind
already had. The cost is one load at the element paths, from an alloca the
optimiser promotes.

This resolves S3 by construction rather than by documentation or by an accessor
pair: there is no exemption left for a fifth consumer to not know, and a new
referent kind needs no arm here.

## Validated

Dev and Stable both configure and build clean, with no warnings.

- `buchar compile`, `--strategy parity`: **1214 passed, 0 failed**
- `buchar frontend`, `--strategy parity`: 198 passed, 0 failed
- `pascalli compile`, `--strategy parity`: 259 passed, 0 failed
- `bubas compile`, `--strategy parity`: 142 passed, 0 failed
- `bubas frontend`, `--strategy parity`: 30 passed, 0 failed
- `idempotence --language buchar`: idempotent over two cycles; 66 indexed files
  match the stable tree
- `tests/docs/validate_agent_docs.py`: OK
- `git diff --check`: clean

Five cases were added, each reproducing on the tree before the fix - the
"Before" column above is that evidence, measured on Stable:

| Case | Pins |
| --- | --- |
| `t1136_aug_assign_string_concat` | `+=` on `string` and `string[N]`, with a numeric operand and in a loop; heap-balanced |
| `t1137_aug_assign_operator_refusals` | the eight refusals, each source-located |
| `t1138_aug_assign_dimension_refusals` | the dimension hole and the domain boundary |
| `t1139_aug_assign_accepted_kinds` | what still means something, including the numeric narrowing |
| `t1140_ref_static_array_local` | S1: local aliasing, subscript read and write, whole-array write-through, rebind, `ref` pass-through, and the parameter rebind that corrupted the caller |

## Remaining risk

**The numeric narrowing is now stated, not merely present.** `i += 2.5` leaving
3 while `i = i + 2.5` is refused is a real asymmetry. It predates the phase and
`t1139` pins it, but it was previously an accident of an unvalidated path and is
now a rule with a written justification. If it is unwanted, removing it is a
one-line change to `hook_buchar_validate_aug_assignment_type` plus the cases
that would then refuse.

**`+=` on a `dynarray` and a `vector[D, n]` now lowers element-wise** because
its binary spelling does. That is the rule applied consistently rather than a
feature the phase set out to add, and `t1139` covers only the rank-1 integer and
quantity forms. Higher-rank and mixed-extent compound assignment reaches the
same 5-8b lowerer the binary operator uses, so it is as correct as that lowerer
is, and no more.

**One load was added to every element access through a `ref` array parameter.**
BUCHAR/6-1 owns performance recovery and is deferred; the alloca is a
straightforward `mem2reg` candidate, but this was not measured.

**The `assoc` and `dynarray` member-expression pair is still unowned.** Four
phases in class L have now declined it. It needs its own slice, or the next L
phase whose subject IS member expressions.
