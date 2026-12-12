<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/CALLBIND-1 - a call to a later-declared subprogram is silently dropped

**Commit:** `18d42984` (2026-09-12)

A subprogram calling one declared further down the same file compiled clean,
linked, exited 0, and computed nothing. The call was not mis-lowered - it was
absent, and at `-O0` the caller returned an uninitialised `alloca`:
`print(caller(4))` printed `1581710039639` where `41` was written. Reproduced on
Stable in BUCHAR and PASCALLI; BUBAS has no subprogram form to break.

**DG-CALLBIND-A = A1, forward references are legal.** Every top-level subprogram
of a file is visible throughout it, and PASCALLI's `forward` becomes optional
rather than required. Rationale is in `docs/visions.md` under *A subprogram is
visible throughout the file that declares it*.

**Two of the specification's premises did not survive the measurement, and both
narrowed the question.** Semantics *does* bind the callee: `--print-sem` on both
repros shows the callee identifier resolved to the later subprogram's symbol
(BUCHAR `n12 -> y29 kind=Function name=later`, PASCALLI `n20 -> y2`), because
`func_callee` is excluded only from the unknown-identifier check and
`check_forward_refs_walk` reports `SymbolKind::Variable` alone. And the site the
specification named - `if (!sym) return;` in `impl_emit_call` - is not the one
that fires; `sym` is found and the drop is `C.symToFn.find(sym) == end()` one
function later. So both languages already accepted the shape and only lowering
failed to honour it, which is what made A2 the expensive answer rather than the
cheap one: it would have added a refusal to two languages that admit the program
today.

**The pre-pass derives no signature of its own.** `impl_predeclare_routines`
walks one declaration list and hands each subprogram declaration back to the
language's own routine-declaration op with `LoweringContext::declareRoutinesOnly`
set; the op builds exactly the signature it builds for the definition, records
`symToFn`, and returns before the body. One place decides what a subprogram's BIR
signature is. A second derivation from `sem::Type` was declined because
`predeclare_external_function_stubs` already records what that costs - a
hand-built signature there once truncated an aggregate return to its first eight
bytes. The node types that declare a subprogram are the only language-specific
input, so they are a Tier-B parameter `routineDeclNodeTypes` read from
`languages/<lang>/lowering/<lang>_lower.json` (LA2); BUCHAR passes its own from
its Tier-C program and module ops. The pre-pass runs *after* `main` is created,
which keeps the module's function order as close to what it was as the change
allows.

**The silent miss was four sites, not one**, and the survey the specification
asked for found three more. All seven now report through `C.lowerError`: a call
with an unresolved callee and a resolved callee with no BIR function
(`impl_emit_call`, `impl_emit_resolved_call`), both of the same pair for
procedure calls (`impl_emit_procedure_call`), the zero-argument function-value
idiom and a procedure address taken as a value (`impl_load_symbol_value`), a
subprogram passed as an argument (`collect_call_args`, which pushed no argument
at all and emitted the call one short of its signature), a proc-var assigned a
function's address (`impl_lower_assign`), and a BUCHAR `def` used as a value
(`impl_buchar_lower_identifier`). Under A1 each is an internal-consistency check
a well-formed compile never reaches.

**Ordering churn, and what it is not.** Declaring every subprogram before any
body moves the on-demand runtime and ARC-witness stubs that bodies create: they
now follow the user's subprograms instead of interleaving with them. Seven
goldens changed - five PASCALLI (`fixed_string_routine_abi`,
`func_noarg_chained`, `proc_noarg_bare_call`, `proc_var_param`,
`proc_var_reassign`) and two BUCHAR (`t585_arc_static_array_return`,
`t951_variant_contract`). Every one was verified to be a reordering of whole
definition blocks and nothing else: the multiset of lines in each old and new
file is identical, so no instruction, SSA number, type or attribute changed.

**`languages/pascalli/lowering/src/bir_lowerer.cpp` carries the same two silent
returns and was left alone.** `BirLowererVisitor` is constructed nowhere -
`lower_ast_to_bir_entrypoint` routes the hardcoded path through the generated
`lowering_engine.cpp` - so it is a scaffold artifact that is compiled and never
entered. Repairing a dead path would have been an unrelated change; removing it
is a decision this phase was not asked to take.

**Bootstrap.** The two generated PASCALLI lowering files were hand-edited to the
new call shape so that Stable could build a `bucle.exe` carrying the new
generator at all - the old five-argument call does not compile against the
widened signature. Regeneration and `bucle submit` then reproduced that text byte
for byte, which is the check that the hand edit was the generator's own output.

**Files changed.** `include/bucle/compiler/lowering/context.hpp`,
`include/bucle/compiler/lowering/ops/lower_ops.hpp`,
`src/compiler/lowering/ops/lower_ops.cpp`,
`src/compiler/dyn-lower/interpreter.cpp`, `src/gen/emit_lower_package.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`,
`languages/pascalli/lowering/pascalli_lower.json`,
`examples/buchar/basic/08_modules/stats.bu` (its header note told a reader to
declare a helper before its callers *because a later one does not run*; that
sentence stopped being true here), `docs/todo.md`, `docs/done.md`,
`docs/visions.md`, `docs/references/development/phase_index.md`. Deleted:
`docs/references/phases/bucle-callbind-1.md`. New cases: BUCHAR
`t1059_call_subprogram_declared_below`, `t1060_mutually_recursive_defs`,
`t1061_module_call_subprogram_declared_below`; PASCALLI `call_declared_below`,
`mutual_recursion_no_forward`, `forward_now_optional`.

**Generated files regenerated.** `bucle gen` for all three languages;
`bucle submit --language pascalli --what all` promoted
`languages/pascalli/lowering/src/lowering_engine.cpp` and
`languages/pascalli/lowering/src/package.cpp`. BUCHAR and BUBAS regenerated with
no diff.

**Validated.** Dev: BUCHAR compile parity 1044/1044 and hardcoded `--deep`
1044/1044, BUCHAR frontend parity 2/2; PASCALLI compile parity 107/107 and
hardcoded `--deep` 107/107; BUBAS compile parity 18/18 and frontend parity
16/16; `tests/examples/check_examples.py` 18/18; generation idempotence
Dev/Stable-equivalent for BUCHAR (66 indexed files), PASCALLI (76) and BUBAS
(47). Stable: rebuilt without warnings, BUCHAR hardcoded 1044/1044, PASCALLI
107/107, BUBAS 18/18. The defect itself was checked as *presence*, not as exit
status, which is what it produced for as long as it existed: the `-O0` IR of the
BUCHAR and PASCALLI reproductions now contains `call i64 @later(i64 %3)` and the
`add ... 1` that consumes it, where before the whole body was a load of a
never-stored slot.

**Remaining risk.** Function order in an emitted module is now
subprograms-before-stubs rather than interleaved. Nothing depends on it - the
seven golden updates were verified line-multiset-identical - but a reader
diffing an old `.ll` by hand will see blocks move.

Nested subprograms are not pre-declared. The pre-pass covers the declaration
list it is given - the program's, or the unit implementation section's - and
A1 was chosen for the top level, so a forward reference between two routines
nested inside a third is outside it. PASCALLI's grammar admits that shape
(`<routine_implementation>` repeats `<declaration>`) and the corpus contains no
case of it; checked by hand, it now stops with
`error: internal: no BIR function was declared for subprogram 'B' before a use
of it was lowered`, positioned at the use. That is the guard working - the same
program silently computed garbage before - but the message says `internal:`,
which points at the compiler rather than at the ordering rule the author broke.
Closing the gap is a pre-pass over the nested list; until then the refusal is
the honest answer.

`bir_lowerer.cpp`'s two silent returns remain, in a path nothing enters.
