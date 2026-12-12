<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-40 - `+=` carries no conversion rule of its own

**Commit:** `4f816ca3` (2026-09-27)

DG-1-40-A is resolved as option (A). `a op= b` means `a = a op b`: it is legal
exactly where that spelling is legal, refused exactly where it is refused, and
carries no conversion of its own. The reasoning is in
`docs/languages/buchar/design_visions_and_plans.md` under DG-1-40-A; this log
records what was built and what it cost.

The phase also closed a defect its own survey turned up, on the maintainer's
call: a compound assignment to an element or a field stored nothing at all.

## What the survey found

The queue entry's premise held, but understated it in four ways and overstated it
in one. Everything below was measured on the branch baseline, `49f9d11c`, with
the Dev tree regenerated and rebuilt - and the "Before" column was measured
again after the change was written, by reverting the four source files to HEAD
and rebuilding, so it is evidence rather than recollection.

| Spelling | Before | After |
| --- | --- | --- |
| `var i: int = 3; i += 2.5;` | **5**, truncated silently | refused, *cannot initialize 'int' from 'float'* |
| `var i: int8 = 120; i += 10;` | **-126**, silently | -126, as an `int8` add that wraps |
| `i = int8(int(i) + 10);` | runtime range error | unchanged |
| `var i: int = 3; i += 1.0e300;` | **1755283128320** (`fptosi` poison) | refused |
| `var i: int = 7; i /= 2.0;` | **IR verification failed** | refused |
| `var a: int8 = 5; a = a + b;` (`b: int8`) | refused, *from 'int'* | 7 |
| `var u: uint8 = 5; u += 1;` | *no operator '+' between 'uint8' and 'int'* | 6 |
| `var u: uint8 = 5; print(u == u);` | *no operator '=='* | true |
| `var a: array[int, 3] = [1,2,3]; a[0] += 5;` | **1** - stored nothing | 6 |
| `p.x += 2`, `p.y *= 2.`, `p.label += "cd"` | **stored nothing** | 5, 3, `abcd` |

Three of those rows are worse than a refusal because they produced an answer, and
one is worse still: an element or member target produced *no* answer and no
diagnostic.

**The conversion was never the checked narrowing it was taken for.** The queue
entry offered "state `+=` as the checked-narrowing spelling" as the one-line
option. `120 += 10` leaving -126 while `int8(130)` traps is the measurement that
removed it: the behaviour being named was unchecked truncation.

**It was not even a rule.** `+ - *` survived only because two *core* coercions
written for PASCALLI's int-to-real widening cast a mixed operand pair silently -
`harmonizeForAddSubMul` at `src/compiler/lowering/bir_to_llvm.cpp:127` and the
`Op::Store` arm at `:881`. Division reaches the divisor guard first and had
nothing to hide behind, which is why `/=` was the one arm that failed outright.
SG1 names raw LLVM in a type error's output as a semantic-pass defect; it was.

**The unsigned family had no arithmetic at all**, which the entry read as a
missing `+=`. `uint8` … `uint64` map to `TypeKind::Longword`, `Byte` and `Word`,
and core's `type_matches_name` names none of the three in `scalar`, `numeric` or
`integer`, so `+`, `==`, `<` and unary `-` were all refused between two operands
of one unsigned type. The single door was `u += 1`, open only because the
augmented form consulted no table, and BUCHAR/5-34 closed it. That reaches real
code: `dynarray[uint8, n]` is the byte-buffer vocabulary `readbytes`, the text
reader and the plot writers use, so nothing could be computed from a byte read
from a file.

**And it is seven narrow types, not six.** `uint64` is narrow here because
`int64` is the canonical width and `uint64` is not.

## What changed

**One hook supplies the integer arm of the operator table, for both spellings.**
`hook_buchar_integer_binary_op` reads its operands through 5-34's
`buchar_binary_operands`, so it is registered once in `binary_operator_type` and
once in `aug_assignment_target_validation` and cannot answer the two differently.
It does two separable things: narrow arithmetic keeps its width, and the unsigned
kinds mean in every row what `int` means in it.

The result type is the operand type both operands reach without loss -
`buchar_numeric_assignable` read as a join rather than as a check. A compile-time
constant first takes the other operand's narrow type when it fits, which is what
BUCHAR/1-13 already does at every expected-type position and what makes `i8 + 1`
an `int8` operation rather than a promotion. It never *reports*: a constant that
does not fit leaves the promotion standing, so `print(i8 + 300)` remains the
`int` expression it is and only the assignment refuses. Turning a legal
expression into a compile error for the sake of a better message would have been
a second rule.

The repair is in the language tree and not in `type_matches_name` deliberately.
That function is core, in class K, and widening its categories would hand
PASCALLI's `byte`, `word` and `longword` an arithmetic nobody specified for them -
which is what LA1 exists to prevent.

**The narrowing exception is gone**, which is the gate's answer in one deletion:
`hook_buchar_validate_aug_assignment_type` no longer excuses an
integer-or-real result landing in an integer-or-real target.

**One ordering defect had to be fixed for that deletion to bite.** The same hook
consulted `areTypesStructurallyEquivalent` *before* the language's own
compatibility rule, and core's `TypeKind::Integer` arm compares no width - so
`int8` and `int` were "equivalent" there and `i8 += n` was still accepted where
`i8 = i8 + n` is refused. It was invisible while the exception below it accepted
the pair anyway. `buchar_types_compatible` puts its numeric arm ahead of its own
kind comparison for exactly this reason (DG-INIT-C), and the plain assignment
consults nothing else; the augmented one now asks in that order too, with the
structural comparison left as the fallback for the kinds the numeric rule does
not name.

**The promotion warning is now asked of the result rather than guessed.** It ran
in a rule of its own, which the interpreter reaches *ahead* of
`binary_operator_type` for the same node, so it could only compare operand names
and had to assume `int` as the outcome. Both halves of that assumption are now
wrong: `int8 + int8` and `i8 + 1` do not promote, and `int8 + int16` promotes to
`int16`. It also never saw `i8 += n`, because it read `LHS`/`RHS` directly. It is
now a step of both binary rules, placed after the result is settled, and it tests
the widths rather than the names - which is what keeps `u += 2` silent, since its
result is `uint64`, the target's own type, and no 64-bit spelling narrows
anything for a literal to be retyped into.

**A compound assignment to an element or a field now stores.**
`impl_buchar_lower_aug_assign` began by resolving a symbol for its target and
returning when there was none; an element and a member have no symbol of their
own. It now reads the address the target expression already computes for the
left-hand side of a plain assignment, which `impl_buchar_lower_subscript` and the
member path both leave in `C.addr` - the whole of the repair, and the reason it
reaches every arm at once: the scalar read-modify-write, the 5-34 string
concatenation route, and 5-8b's element-wise lowerer. A target that yields no
address is still left alone rather than half-written, because refusing an
unsupported spelling is semantics' job under SG1. It lowers through
`lower_operand_once`, so the index is evaluated once however many arms below also
ask for the target: the emitted IR for `l[0] += 5` carries a single
`buchar_list_addr` call, and the one redundant *load* beside it is a pure load
from that address which the default `-O 2` removes.

No core file changed, and no lowering op signature changed.

## Files changed

- `languages/buchar/sem/src/json_hooks.cpp` - the new hook and its two helpers,
  the range helper the 1-13 literal check now shares, the corrected promotion
  warning, and the two changes to `hook_buchar_validate_aug_assignment_type`
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` - the new
  hook's declaration
- `languages/buchar/sem/buchar_sem.json` - the standalone `integer_promotion_warn`
  rule removed; both hooks added as steps of the two binary rules
- `languages/buchar/lowering/src/lower_ops.cpp` - the element/member target route
  in `impl_buchar_lower_aug_assign`
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md` - two now-false
  sentences
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-40-A
- `docs/todo.md`, this log, and the five cases below

## Generated files regenerated

`bucle gen --language buchar` followed by
`bucle submit --language buchar --what all`; 66 files promoted, of which
`languages/buchar/sem/src/package.cpp` and `.../passes.cpp` changed - the rule
chains. The guide was regenerated with `tests/docs/render_snippet_docs.py` and the
phase index with `tests/docs/generate_phase_index.py`.

## Validated

Dev and Stable both configure and build clean, with no warnings.

- `buchar compile`, `--strategy parity`, Dev: **1218 passed, 0 failed**
- `buchar compile`, `--strategy parity`, Stable: **1218 passed, 0 failed**
- `buchar frontend`, `--strategy parity`: 198 passed, 0 failed
- `pascalli compile`, `--strategy parity`: 259 passed, 0 failed
- `bubas compile`, `--strategy parity`: 142 passed, 0 failed
- `bubas frontend`, `--strategy parity`: 30 passed, 0 failed
- `tests/examples/check_examples.py`: all 55 examples passed
- `tests/runtime/check_buchar_socket.py`: all six properties hold, 1048576 bytes
  bulk-transferred - run because `dynarray[uint8]` is the heaviest user of the
  arithmetic this phase added
- `idempotence --language buchar`: idempotent over two cycles; 66 indexed files
  match the stable tree
- `tests/docs/check_license_headers.py`: 3738 files carry their header
- `tests/docs/check_stdlib_provenance.py`: 22 modules carry a derivation record
- `tests/docs/validate_agent_docs.py`: OK
- `git diff --check`: clean

One existing case changed and four were added.

| Case | Pins |
| --- | --- |
| `t1139_aug_assign_accepted_kinds` | **updated**: the `i += 2.5` assertion 5-34 wrote is removed, because the gate removed the rule. Its neighbour `n += 2` stays and now passes for a different reason - the width is settled at the operator, not excused at the assignment |
| `t1141_aug_assign_means_its_binary_spelling` | the gate's sentence as a program: 17 pairs spelled both ways and printed twice, so the two answers sit adjacent in the golden |
| `t1142_aug_assign_narrowing_refusals` | the ten refusals, each source-located, including the three unsound paths - silent truncation, `fptosi` poison, and the IR failure |
| `t1143_unsigned_integer_arithmetic` | the whole of what the unsigned family gained: arithmetic, ordering, equality, every width's `+=`, and byte-buffer element arithmetic |
| `t1144_aug_assign_element_and_member_targets` | the silent no-op: rank-1 and rank-2 subscripts over `array`/`dynarray`/`list`, four field kinds including a string, and the two composed |

## Remaining risk

**`int8 - int8` wraps at eight bits where it used to promote.** That is the rule
applied consistently rather than a feature, and it is what option (A) costs:
BUCHAR has no overflow checking on ordinary arithmetic at any width, and this
extends that to the narrow widths instead of keeping an exception for them.
`t1143` exercises `uint8` at 200 and 250 deliberately, so a wrap is pinned where
it is reachable, but no case asserts a *signed* narrow overflow.

**The width narrowing in `op=` is now refused, which is a source-compatibility
break.** `n += m` with a 64-bit `m` was accepted and truncating; it is now a type
mismatch. Nothing in the repository relied on it - the full suite, all 55
examples and the socket audit pass - but a program outside it may.

**The equal-width signed/unsigned tie-break is invisible today and may not stay
so.** `u8 + i8` takes the left operand's type. It is invisible at an assignment
because `buchar_numeric_assignable` already treats equal widths as assignable in
both directions, and `t1141` pins only the `+=` direction, where the target IS the
left operand. A `print(u8 + i8)` of a value above 127 would expose the choice, and
no case covers it. Tightening the equal-width signedness rule is the separate
question `buchar_numeric_assignable` already said it was.

**The promotion warning is still a bare `std::cerr` write, not a positioned
diagnostic.** This phase corrected what it says and when; it did not give it a
source location, so it cannot be suppressed, counted, or pointed at a line. That
predates the phase.

**`//` and `^` have no narrow form.** `i8 = a ^ b` is still refused. The line is
the gate's own - the narrow result exists so the five operators with an augmented
spelling can mean their binary spelling, and those two have none - but it does
mean two integer operators answer a different way from the other five.

**`var pow: int = 2 ^ 3;` segfaults the compiler**, on this tree and on
`49f9d11c` alike: a local named after a math builtin and initialised with `^`.
Found while writing `t1143`, which is why its locals are called `raised` and
`divided`. It has nothing to do with this phase's subject, so it is queued as
`1-42` rather than absorbed - the pattern 5-33 set when it opened 5-34.
