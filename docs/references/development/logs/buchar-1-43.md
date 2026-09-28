<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-43 - the child-process surface

**Commit:** `eeabc8c6` (2026-09-28)

`BUCLE/SYSTEM` shipped seven runtime symbols no language could call. This is
their caller, and it is three callers rather than one: BUCHAR writes `run` and
`run_process`, PASCALLI writes `ExecuteProcess` and `CaptureProcess`, and BUBAS
writes `SHELL`. A program can now start an executable with its own console and
learn the exit code, and in the two languages that have a record type, be handed
everything the child wrote.

DG-1-43-A through DG-1-43-E are resolved in
`docs/references/development/logs/buchar-1-43.spec.md`. What follows is what
implementing them found.

**The phase was extended from BUCHAR to all three languages before it began, and
that decision moved the whole implementation.** `buchar-1-43.md` was written for
BUCHAR alone and its DG-1-43-D recommends `BUCHAR/1-39`'s model - a `list[string]`
walked into a `const char* const*` by a new `languages/buchar/runtime/buchar_proc_rt.c`.
Three languages cannot take that road together. A BUCHAR `list[string]`, a
PASCALLI `array of string` and BUBAS's string arrays are three different shapes,
the third is parser-only and cannot be executed at all, and walking each would
mean a C fragment, an ABI domain, a CMake declaration and a registration per
language - class B three times over, for one mechanism.

**So the surface is variadic and the argument vector is materialised at the call
site, which is `BUCLE/RUNTIME-10`'s model rather than `1-39`'s.** The operands of
`run(path, arg, arg, ...)` are already language strings, and
`bucle_string_arc_data` - one of the five shared adapters every language's string
runtime implements - reaches their bytes without core learning any layout. Core's
Tier-B arm allocates an `i8*` array on the stack, stores each operand's payload
pointer into it, and calls the fragment. **The whole surface therefore costs zero
language runtime fragments, zero new ABI domains and zero lines of build wiring**,
and this phase did not enter class B at all - which its queue entry expected it
to. What a `list[string]` bought was the ability to compute an argument vector in
a loop; what it cost was three C files. The gate took the trade.

**The two `BuiltinKind` enumerators are the whole of what core learns.**
`ProcessRun` and `ProcessCapture` are named for what they do, as the clocks and
the argument readers are, so `run`, `ExecuteProcess` and `SHELL` all reach them
through their own tables and core learns no process word (LA1). Neither the
record type name nor the status type name reaches core either: `process_results`
and `proc_status` are interned by BUCHAR, `TProcessResult` and `TProcStatus` by
PASCALLI, and `builtin_type_kind` still knows no process name (W3).

**The record is assembled in core and its fields are read POSITIONALLY, which is
the one hand-sync obligation this phase adds.** Core must not learn a BUCHAR or
PASCALLI member name, so it writes status, code, output and error by index. That
is checkable rather than trusted: the arm verifies the four field KINDS - an
enum, an integer, a string and a string - before it writes anything, so a
language that interns them in another order lowers to nothing and fails at its
first golden instead of swapping two fields silently.

**A predeclared enumerator lowered to no value at all in any language but
BUCHAR, and PASCALLI's first `proc_status` comparison is what found it.** A
surface that interns its own closed vocabulary declares each value as a Constant
symbol with a NULL declNode - there is no source line that declared it - and
core's generic identifier loader has only two paths, the use site's `constValue`
and the declaring node's. Neither can reach such a symbol. BUCHAR has carried an
arm for exactly this since `1-18A`, in its own loader, which runs first; PASCALLI
has no such loader, so `r.status = ProcOk` produced a missing SSA name and IR
verification reported a call-argument type mismatch somewhere else entirely. The
fix is the general one BUCHAR's own comment says its arm should have been: core
folds a Constant whose declared type is an Enum to its ordinal by name, from the
type's own value list, so no second table exists to keep in sync and any language
that predeclares a vocabulary gets the folding rather than a silent drop.

**PASCALLI needs the call typed TWICE, and that is a property of its pass graph
rather than of this surface.** `set_type_from_callee_return_type` writes `error`
for any call whose callee is not a resolved Function symbol - which every builtin
call is - and the op that repairs it, `set_type_from_builtin_call_table`, can only
name a type core's builtin table knows. A RECORD is not such a type, so
`CaptureProcess`'s result has to be reinstated by hand in both passes that run
those ops. Reporting from both would double every diagnostic, so the hook has two
registered spellings over one body: the typing one in `resolve_types` and the
validating one in `validate_contracts`. Without the second, `r := CaptureProcess(...)`
compiled, linked, ran, and left `r` holding the zeros it was initialised with -
the assignment's aggregate copy needs the RHS to be a Record and it was an
`error`.

**`run` was free in the builtin table and not in the corpus.** `bucle-system.md`
records the name as available on the evidence of `buchar_sem.json`, and that was
true of the table and false of the 1225 BUCHAR compile cases: `t138_fn_var_void_as_param`
and `t436_forin_body_arc` each define a `def run(...)`, which is now
`'run' is a reserved builtin function and cannot be redeclared`. Both were
renamed - to `invoke` and `drive` - because the identifier is incidental to what
either case asserts. The cost is worth stating as a language consequence rather
than as a test edit: **BUCHAR now reserves `run`**, which is a common name, and
any program that used it needs one rename. The surface keeps the spelling the
specification asked for.

**BUBAS gets the console-inheriting form and nothing else, and that is the
language rather than the surface.** `SHELL(path$, arg$, ...)` answers the exit
code as a BUBAS number. There is no capturing form because there is no record
type to carry four values and no way to add one here; splitting the answer across
several calls would start several children. Its `-1` for a child that never ran
is BUBAS's own policy, stated in its guide: the runtime keeps DG-SYS-C's
distinction in the category and this surface has nowhere to put it, so a child
that exited `-1` is indistinguishable from one that never started. BUCHAR and
PASCALLI can tell them apart because their capturing form carries the status.

**Adding one BUBAS keyword renumbered its terminals and moved twenty goldens.**
`SHELL` is a new terminal, the lexer spec is generated from the grammar, and
twenty BUBAS expected-error goldens print the raw token id in
`got token: id=2046, lexeme='LET'`. Every one of the twenty differs from its new
output in the id and in nothing else - verified by normalising `id=\d+` out of
both sides before rewriting any of them - and they were refreshed through the
harness, which re-checks parity as it writes. This is the terminal-id
renumbering the exclusion-class table warns about, met in BUBAS rather than in
BUCHAR.

**The compile harness cannot start a child, for a sharper reason than the socket
surface had.** `BUCHAR/1-39` needed a peer; this needs an executable that exists
at one path on every machine, and there is none - `cmd.exe` is under whatever
`%SystemRoot%` is. A program cannot start ITSELF either, and the reason is worth
keeping: `argv(0)` is the executable under `--emit exe` and the SOURCE FILE under
`bucle run`, so a self-starting case would pass one harness lane and fail the
other by construction. The split is therefore by what needs a real child.
Everything lane-stable is a golden - the failure vocabulary, the empty streams, the
record's copy behaviour, and every refusal - and `tests/runtime/check_language_process.py`
is the rest, building its own C child and driving one compiled program per
language against it.

**The audit's argument list is shorter than `check_child_process.py`'s, and the
difference is a language fact.** That audit composes its twelve adversarial
arguments in C. This one composes them as BUCHAR, PASCALLI and BUBAS literals,
and BUCHAR performs no escape processing in a literal - so a tab, a newline or an
embedded quote cannot be WRITTEN in one. What survives that filter is the two
that matter most: an argument ending in backslashes, which a quoter that forgot
to double the run closes with `\"` and then swallows every later argument into,
and an ordinary Windows path, which a quoter that escaped token 0 like a later
argument hands the child with every separator doubled.

## Files changed

Core: `include/bucle/compiler/sem/builtin.hpp` (`ProcessRun`, `ProcessCapture`),
`src/compiler/sem/helpers.cpp`, `src/compiler/sem/ops/sem_ops.cpp`,
`src/compiler/lowering/ops/lower_ops.cpp` (the Tier-B arm, the request builder,
and the predeclared-enumerator folding), `src/gen/emit_lower_package.cpp` (BUBAS's
Tier-C op).

BUCHAR: `buchar_sem.json`, `buchar_lower.json`, `json_hooks.cpp` and
`json_hooks.hpp` - the `proc_status` vocabulary, the `process_results` record,
the declaration hook, the call hook, and the predeclared-type lookup.

PASCALLI: `pascalli_sem.json`, `pascalli_lower.json`, `json_hooks.cpp` and
`json_hooks.hpp` - `TProcStatus`, `TProcessResult`, a program/unit-root
declaration rule, and the two spellings of the call hook.

BUBAS: `bubas_arithmetics.bgsyn` (the `SHELL` rule over the existing
`<fn_argument_list>`), `bubas_ast.json` (`ShellCallASTNode`), `bubas_fmt.json`,
`bubas_lower.json`, `bubas_lower_ops.cpp` and `.hpp`, `dynamic_lowerer.cpp`,
`bubas_string_rt.c` (`bucle_string_arc_data`, the second shared adapter BUBAS
implements) and `bubas_runtime.cpp`'s `provides`.

Tests: `tests/runtime/check_language_process.py` (new; six properties against a
real child in three languages), `tests/runtime/check_vocabulary_agreement.py`
(two new agreements, and an agreement may now name the file its table lives in),
`tests/buchar/cases/compile/t1150_child_process_absent`,
`t1151_child_process_errors`, `tests/pascalli/cases/compile/child_process_absent`,
`child_process_errors`, `tests/bubas/cases/compile/t122_shell_absent`, six guide
cases, twenty refreshed BUBAS token-id goldens, and two renamed `run` functions.

Docs: the three language AI guide masters and their rendered guides.

## Generated files regenerated

`bucle gen --language <lang>` and `bucle submit --language <lang> --what all` for
all three: 66 BUCHAR files, 76 PASCALLI, 51 BUBAS. BUBAS's are the largest share
of the change - the grammar addition reaches its lexer spec, token header,
parser rules, AST batch, formatter and lowering registry. The three language AI
guides were re-rendered by `render_snippet_docs.py`.

## Validated

* `cmake --build --preset build-llvm-mingw-release-dev` and
  `--preset build-llvm-mingw-release-stable`: clean, no warnings.
* Dev parity: BUCHAR compile **1225/0**, BUCHAR frontend 201/0, PASCALLI compile
  264/0, PASCALLI frontend 79/0, BUBAS compile 145/0, BUBAS frontend 30/0.
* Stable, hardcoded: the same six suites, same counts, 0 failed.
* `test.py idempotence` for all three: idempotent, and 66 / 76 / 51 indexed files
  match the stable tree.
* `check_language_process.py` on Dev and Stable: all six properties.
  **Negative-tested twice.** Reading both capture streams from stream 0 - which
  is DG-SYS-B's option B3 implemented by accident - failed four properties by
  name in two languages, including the one that exists to catch exactly that.
  Passing 0 as the argument count failed properties 1, 2 and 3 and reported which
  argument the child saw empty. Both reverted and the audit re-run after each.
* `check_vocabulary_agreement.py --build dev`: 6 agreements, 517 provided symbols
  across 31 fragments. **Negative-tested** by transposing `proc_not_found` and
  `proc_not_executable` in `kBucharProcStatusNames`: failed by name, printed both
  orders, and left the PASCALLI agreement passing - which is the point of
  checking the two separately. Reverted.
* `check_child_process.py`, `check_runtime_fragments.py`, `check_runtime_abi.py`
  (537 described symbols against the 500-symbol baseline),
  `check_runtime_ownership.py`, `check_dynamic_loader.py`,
  `check_loopback_socket.py`, `check_buchar_socket.py`,
  `check_license_notices.py` (89/89): all hold.
* `check_examples.py --build dev`: 55/55.
* `check_program_target.py` (dev, 1642 cases, 1145 programs): the import table,
  both link-recipe assertions and the EVEX gate hold. Its pinned-mnemonic gate
  FAILS; see `Remaining risk`.
* `validate_agent_docs.py`, `git diff --check`.

## Remaining risk

* *The pinned-mnemonic gate fails, and one mnemonic of the fourteen is this
  phase's.* `vcvtsi2sdl` is BUBAS widening a 32-bit exit code into its one
  numeric type; it is SSE2 and inside x86-64-v3. Attribution was measured rather
  than assumed: the audit filtered to this phase's BUCHAR and PASCALLI cases
  reports 59 mnemonics, **all pinned**, and filtered to the BUBAS ones reports
  `vcvtsi2sdl` alone. The other thirteen - `divb`, `fldl`, `fstp`, `fstpl`,
  `fxch`, `movbeq`, `notb`, `orw`, `rolw`, `sarb`, `shrxl`, `vpcmpeqb`, `xorw` -
  are not reachable from this phase's cases and eight of them are recorded at
  identical counts in `bucle-system.md` and `buchar-1-39.md`. **The baseline is
  deliberately not re-recorded**, for the reason both of those logs give:
  `--write-baseline` would absorb three phases' attributions under this commit.
  The maintainer should re-record once, deliberately.
* *DG-1-43-D's NUL rule is not implemented, and it is unreachable rather than
  skipped.* The gate recommends refusing an argument containing a NUL byte with a
  located diagnostic. BUCHAR performs no escape processing in a string literal,
  so a literal cannot carry one, and a computed string's bytes are not knowable
  at compile time - a check over literals alone would be a diagnostic no program
  could trigger. The fragment receives a C string and a NUL ends it, which all
  three guides state.
* *BUCHAR now reserves `run`.* Two corpus cases had to be renamed and any program
  outside this repository using `def run(...)` needs the same. `run_process`,
  `ExecuteProcess`, `CaptureProcess` and `SHELL` were free everywhere.
* *An argument vector cannot be computed.* The variadic shape is what makes one
  implementation serve three languages, and its cost is that a caller which
  builds its arguments in a loop has no way to pass them. A `list[string]`
  overload for BUCHAR alone remains available and would cost the language
  fragment DG-1-43-D originally specified.
* *A capture is held whole in memory*, which DG-SYS-B chose and this surface
  inherits. A child that prints a gigabyte costs a gigabyte in the parent, and no
  language spelling can decline it.
* *BUBAS cannot distinguish a failed spawn from an exit code of -1*, by decision
  rather than by defect. See above.
* *`proc_status` is now the third closed status vocabulary a BUCHAR program may
  hold at once*, beside `io_status` and `net_status`. They are distinct interned
  enums, so comparing two is a type error, but the names are close enough
  (`proc_not_found` / `io_not_found`) that a reader may misattribute one in a
  diagnostic. `1-39` recorded the same risk for the first pair and nothing yet
  asserts anything about it.
* *Windows only, as the whole runtime is.* A POSIX port replaces
  `bucle_rt_platform.h`'s `child processes` block; this surface follows
  unchanged, and `bucle_proc_rt.c` with it.
* *`examples/buchar/pde/11_fdm_evolution_served` still has no `--launch-browser`.*
  The surface this phase adds is what `BUCHAR/7-17C` was waiting for and wiring it
  up was left out deliberately: it is an example change, not a surface one.
