<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-5 - a heap-balance golden channel

**Commit:** `f66f6a37` (2026-08-25)

A compile case was stdout-or-error, so a runtime leak was invisible to the
harness. `t670`'s own comment records the gap - "the leak itself needs
`--heaptrc`" - and `BUCHAR/1-20` and `1-21` could not be regression-tested at
all. This phase turns `--heaptrc` into a harness channel.

## The marker

An empty `expect_heap_balance` file beside `main.<ext>` opts one case into a
second compilation and a second execution under `--heaptrc`. The program must
reach exit having freed every heap block it allocated; a `HEAPTRC: memory leak:`
line fails the case and is quoted into the failure detail, counts and all.

It is opt-in for two reasons. It costs a build and a run per mode, and the
balance is a claim about the program that the case author has to mean - 46 of
the 546 runnable BUCHAR cases do not hold it today, which is what `1-20` and
`1-21` exist to fix.

Balance only, never a trace. `allocs == frees` is a property of the program;
a backtrace is a property of the machine and the optimizer, and could not be a
golden. There is therefore no `expected.heap*` file: the marker *is* the
expectation.

Observed in both compilation modes and under both `--execution exe` and
`--execution jit`, because a leak visible under only one of those is exactly the
divergence the channel exists to catch. It runs in `update` too, so a golden is
not accepted for a marked case that leaks.

## Silence had to be made distinguishable from balance

The exit report prints nothing when the program is balanced, and it is emitted
before every `return` in `main`. A case that never returns from `main` therefore
produces the same empty output as a clean one, and a naive check would pass it.

Two guards close that. The probe demands exit status 0 from a program whose
`main` ends in `ret`, so a clean exit is evidence the report ran. And the marker
is recorded on the mode result before any probe happens, so a marked case that
was never observed - `compile_only`, `expect_runtime_error`, a timeout, a failed
`--heaptrc` build - fails with the reason instead of passing silently.

One hole stays open and is not closable from the harness: a marked case that
allocates nothing passes vacuously, because a balanced program and a program
that never touched the heap print the same nothing. Mark cases that exercise the
lifetime in question; the six marked here were each confirmed to carry
allocating call sites in their own emitted IR.

## `bucle run` gained `--heaptrc`

JIT coverage was not free. `compile_engine.cpp` already installs the tracking
regime on the in-memory path, including the shared program runtime module, but
`bucle run` exposed no flag to ask for it, so half the requirement was
unreachable. `RunOptions` carries `heaptrc`, `run_program` forwards it, and the
fused CLI parses it.

Tier B tracing stays off `run`: its backtraces need the native
`bucle_heaptrc_rt` object on a link line, and an in-memory program has none. The
cut CLIs expose neither flag, as before - the diagnostic lives on the fused CLI.

Verified equal on both paths: `print(str(42))` reports `2 block(s) still
allocated (allocs=2, frees=0)` as an executable and the identical figures under
`bucle run`.

## What the channel found on its first pass

A one-off survey compiled every runnable case with `--heaptrc` and ran it. This
is the inventory `1-20` and `1-21` need, and the reason those two phases are now
first in the queue rather than blocked.

**BUCHAR: 46 of 546 leak.** `t148_dot_specifier_strings`,
`t149_dot_specifier_mag_view`, `t223_fixed_string_operations`,
`t227_fixed_string_return`, `t238_fixed_string_mixed_builtins_symmetry`,
`t24_cast_builtins`, `t283_list_string_element`,
`t286_aggregate_local_arc_field`, `t287_list_dynarray_tuple_string_element`,
`t288_collection_leaf_aggregate_element`, `t293_record_arc_reassign`,
`t325_module_arc_record_global`, `t342_dynarray_runtime_arc_shrink`,
`t346_string_num_concat`, `t347_fixed_string_num_concat`,
`t408_own_record_string_field`, `t410_own_array_string`,
`t415_own_string_independent`, `t423_loop_arc_string`, `t424_while_arc_string`,
`t425_with_scope_arc`, `t426_with_in_loop_arc`, `t427_continue_arc`,
`t428_break_unwind_with`, `t429_return_in_loop_arc`, `t430_if_branch_arc`,
`t431_match_arm_arc`, `t475_symbolic_scoped_declarations`,
`t585_arc_static_array_return`, `t594_expr_zero_formal_value`,
`t655_param_collection_value_copy`, `t656_stdlib_linalg`, `t657_stdlib_solvers`,
`t658_stdlib_gmres`, `t666_outer_precedence`, `t713_linalg_residual`,
`t792_module_arc_type_order_a`, `t793_module_arc_type_order_b`,
`t796_solve_pcg`, `t797_solve_minres`, `t798_solve_tfqmr`,
`t817_sparse_expression_chain`, `t818_sparse_result_handover`,
`t838_stdlib_fused_solvers`, `t839_math_runtime_arguments`, `t85_fn_call_pos`.

The largest are the sparse ones - `t817_sparse_expression_chain` holds 1624
blocks of 3258 and `t818_sparse_result_handover` 2412 of 3050, which is `1-20`'s
unregistered linear-algebra result at scale. The smallest, `t85_fn_call_pos` and
`t24_cast_builtins`, are `1-21`'s unbound call result in two lines of source.

**PASCALLI: 24 of 96 leak**, every one of them a dynamic-string case -
`string_functions` (24 blocks), `string_insert_basic`, `string_mutation_chain`,
`uses_shared_string`, `write_and_writeln_sequence` and the rest. No balanced
PASCALLI case allocates at all: a scan of every one of the 72 balanced cases
found no allocating call site outside the runtime helper definitions themselves.
PASCALLI's string lifetime is therefore uncovered by construction, not by
omission.

**BUBAS: 7 of 16 leak**, again every string-using case - `t09_string_ops` (42
blocks), `t12_string_var` (32), `t06_if_then`, `t10_expressions`,
`t03_gosub_return`, `t01_let_print`, `t16_input`. Its balanced cases are numeric
and allocate nothing.

Neither PASCALLI's nor BUBAS's leak is filed as a phase here; both are a
language's ARC discipline, not the harness's.

## Marked cases

Six, chosen to span the ARC kinds rather than to freeze the suite:
`t670_arc_temp_in_control_flow_test` (control-flow temporaries, the case whose
comment named the gap), `t11_string_concat` (string operator temporaries, the
balanced half of `1-21`'s story), `t239_record_string_field` (an ARC field in a
record), `t247_dynarray_arc`, `t253_list_insert_remove`, and PASCALLI's
`uses_record`.

The PASCALLI one is deliberate and currently vacuous: it keeps the shared
`behavior.py` probe path - the one PASCALLI and BUBAS use - exercised on every
parity run, and it is a multi-module case, so it also proves the probe over a
build whose unit modules and shared runtime module each get the redirect. Its
non-vacuous successor arrives when PASCALLI's strings stop leaking.

**Files changed.** `include/bucle/cli/cmd/run_engine.hpp`,
`src/cli/cmd/run_engine.cpp`, `src/tools/bucle/commands/run_command.cpp`,
`tests/harness/bucle_harness/heap.py` (new),
`tests/harness/bucle_harness/languages/behavior.py`,
`tests/harness/bucle_harness/languages/buchar.py`,
`tests/harness/selftest/test_heap.py` (new), `tests/harness/README.md`,
six `expect_heap_balance` markers, `docs/todo.md`, `docs/cli/run.md`,
`docs/references/architecture/parity_and_validation.md`,
`docs/references/development/live_repository_inventory.md`,
`docs/languages/buchar/tests/golden_harness_reference.md`,
`docs/languages/bubas/tests/golden_harness_reference.md`,
`docs/references/phases/buchar-7-2.md`.

**Generated files regenerated.** `docs/references/development/phase_index.md`.
Nothing under `languages/` or `src/gen/` was touched, so no language product was
regenerated.

**Validated** on `llvm-mingw-release-stable`. Compile parity: BUCHAR 832/832,
PASCALLI 101/101, BUBAS 17/17. Frontend parity: PASCALLI 36/36, BUBAS 15/15,
BUCHAR 2/2. The six marked cases pass parity under `--execution exe` and again
under `--execution jit`. Harness selftests 20/20, including seven new ones for
the probe. `validate_agent_docs.py` OK.

The channel was proved against a leak, not only against silence: a two-line
program leaking a `str(42)` result was run through the harness as a temporary
case and failed with `HEAPTRC: memory leak: 2 block(s) still allocated at exit
(allocs=2, frees=0)` under `exe` and under `jit`; marked `compile_only`, it
failed instead with the marker-contract message; and `test.py update` refused to
write its stdout golden while it leaked. The temporary case was then removed.

**Remaining risk.** The vacuous-pass hole above is the real one: the channel
proves "did not leak", never "allocated and freed". Closing it needs the exit
report to state its counters unconditionally, which would change what a
`--heaptrc` program prints - a decision about a shipped diagnostic, not a
harness change, and not taken here.

`--heaptrc` is a second full build per marked case per mode. Six cases cost
about half a second each; a suite-wide marking would not be affordable at that
price, and nothing in the harness prevents someone from trying it.

Only the stable preset is built in this worktree, so nothing was validated
against a Dev build; the changed sources are core CLI and harness Python, which
neither source selector varies.

The `7-2B` entry in `docs/todo.md` and `docs/references/phases/buchar-7-2.md`
both said the allocation-failure paths stay unexecuted "until `BUCLE/HARN-5`".
That was always `BUCLE/HARN-7`'s work - HARN-5 observes a balance and cannot
make an allocation fail - and both now name HARN-7. A reader who took the old
sentence literally would have expected this phase to discharge that gap.
