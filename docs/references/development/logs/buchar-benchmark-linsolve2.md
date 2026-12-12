<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-LINSOLVE2 - the benchmark reads its own clock

**Commit:** `b20a1d2e` (2026-09-04)

`BUCLE/RUNTIME-10` closed with one sentence about its successor: "nothing yet
consumes the clocks". This is that phase. `benchmarks/buchar/linear_solve/` now
brackets its own work with `now()` and prints the seconds it measured, and the
driver reads that number instead of constructing one from outside.

Four figures the suite could not previously carry are reported with it: degrees
of freedom, stored nonzeros, total time to a required accuracy, and the
iteration count that accuracy took.

No compiler source, no canonical language input, no generated product. Three
BUCHAR benchmark sources, one Python driver, one README.

## What the clock replaced, and why it was there

`BENCHMARK-LINSOLVE1` timed whole processes. It could do nothing else -
`buchar_sem.json` carried 114 builtins and not one of them read a time - so it
ran each lane at `repeats`, again at `2 * repeats`, and divided the difference
by `repeats`. That estimator was *correct*, and it stays worth remembering why:
a slope cancels every fixed cost without needing to know what the fixed cost
consists of, which a baseline lane cannot do, and that difference was not
academic - oneMKL's first figures read 66 ms per call against a true marginal
cost of 2.4 ms because a baseline lane never loads a provider.

What it cost was two calibrated process runs per figure and a resolution floor
set by the noise of a process launch. Both are now gone for the same reason:
the fixed cost is not cancelled, it is **outside the bracket**. One process
produces one figure, and the floor is the clock's own 100 ns step.

The wall time of the process is still recorded, as `seconds_process` in the
JSON. Not as a measurement - as the thing that makes the fixed cost visible
beside the measurement, which the old estimator removed without ever showing.

## Two independent clocks agree

The check that matters for a phase whose whole subject is a clock is whether
the new one can be believed, and the suite answers it without being asked to.
Python's `perf_counter` wraps each process; BUCHAR's `now()` wraps the lane
inside it. For every lane long enough for startup not to dominate, the
in-process total accounts for **96% to 99%** of the process wall time, with the
remainder tracking a 13-21 ms process start plus assembly at every size. Two
clocks with nothing in common but the machine.

The second corroboration is across modes rather than across clocks. Speed mode
divides a pinned bracket by its iteration count; accuracy mode times a whole
solve and recovers the count separately. On the Laplacian at n=1600, cg reads
**8.95 us/iteration** pinned and **1.000 ms / 112 iterations = 8.93 us** by the
other route - 0.2% apart, from two measurements that share no arithmetic. At
n=6400 the same pair reads 37.94 and 37.02 us.

## Three modes, because there were always three questions

`--mode speed` is the old pinned lane: a tolerance no residual reaches, a fixed
iteration count, time per iteration. It measures the implementation and not the
method's convergence, which is the separation the original phase argued for and
this one keeps.

`--mode accuracy` is new and is what the maintainer asked for: total seconds to
a required accuracy, beside the iteration count it took. `--tolerance` is
*relative* and each program scales it by `||b||` before calling, because every
convergence test in `sparse.bu` compares an **absolute** residual norm -
`sqrt(r.r) < tolerance`. Without that scaling one `--tolerance` would mean a
different accuracy at every size, which is the defect a size sweep exists to
expose.

`--mode quality` is unchanged in purpose and now prints no figure at all. One
trial of one repeat is a correctness check, and a time beside a speed table's
numbers invites being read as one of them.

## The iteration count is recovered, not reported

The stdlib returns a `numerical_status`. It does not return a count, and this
phase did not add one: changing the signature of every `linsolve_*` in
`sparse.bu` is a language-surface decision and a decision gate of its own, not
something a benchmark takes on the way past.

So the count is bisected. Every solver clears the solution on entry, so a solve
at `m` iterations is the same computation whatever `m` was tried before it, and
success is monotone in `m` - which is what makes the search well defined rather
than a heuristic. A probe at or above the answer converges and returns early,
so a probe costs `min(m, answer)` iterations and the search costs about
`log2(cap)` solves.

Ordering is the part that had to be right: the search runs **before** the timed
solve and outside it, so the last thing to touch the solution is the run being
timed, and the printed residual belongs to that run rather than to whichever
probe happened to finish last.

## What the new figures say

Reported at n=1600 on the Laplacian, tolerance 1e-8 relative:

| lane | us/iteration | iterations to 1e-8 | ms to the answer |
| --- | --- | --- | --- |
| cg | 8.95 | 112 | 1.00 |
| iccg | 46.5 | 42 | 2.15 |
| bicgstab | 23.3 | 79 | 1.79 |
| lsqr | 32.4 | 666 | 20.9 |
| native llt factor+solve | - | - | 2.27 |

**The two tables disagree, which is the argument for having both.** `cg` is by
far the cheapest iteration and `iccg` needs a third as many of them; per
iteration `cg` wins by 5x and to the answer it wins by 2x. `lsqr` is only 3.6x
a `cg` iteration and 21x slower to the answer, because it needs six times the
iterations. A speed table alone cannot say either of those, and neither can an
iteration count alone.

**Jacobi does not converge on the Laplacian** within 5000 iterations at either
size - 1.17e-8 at n=1600, 2.14e-4 at n=6400 - which is the textbook result and
is reported as `unconverged` with the residual it reached. It does not fail the
run: a method that needs more iterations than it was given is a finding about
the method, and a suite that exits nonzero for it would train its reader to
ignore the exit code.

**`lsqr` and `lsmr` test a normal-equation estimate**, not `||b - A x||`, so a
successful return can land just outside the relative tolerance - 1.30e-8
against a 1e-8 target on convdiff2d at n=1600. Documented rather than
tightened: the solver is not wrong, its convergence test measures something
else, and the residual column is printed beside every figure precisely so the
difference is visible.

## Details that only appear once the clock is inside

**`a.nnz` replaced a hand count.** The old files incremented a `stored` counter
at each `build.add`. That counts insertions; `a.nnz` counts what the finalized
operator holds after duplicates are summed and zeros dropped. The two agree for
these two operators, which is exactly why the substitution is safe and why
keeping the counter would have been a second definition waiting to disagree.

**Degrees of freedom are `b.dimensions(0)`**, read from the assembled
right-hand side rather than computed as `k*k` by the driver, so both figures
describe the operator that actually ran.

**Lane 0 became meaningful again.** It was the subtraction baseline and then,
after the slope estimator replaced it, information nothing consumed. It now
reports the assembly time of the operator and its right-hand side - the one
fixed cost every lane still pays before its bracket opens.

**A direct lane in accuracy mode ignores its phase.** Lanes 20-35 split into an
analyse phase and a factor-and-solve phase, which is the right split for a
per-call speed figure and the wrong one for a time-to-answer: half a
factorisation is not an answer. So accuracy mode runs analyse, factor and solve
inside one bracket whichever phase was asked for, and the driver skips the
analyse-only and factorisation-only lanes in that mode rather than printing a
number in a column that means something else.

**A preconditioner is inside the accuracy bracket and outside the speed one.**
Speed mode builds it once and reuses it, because lanes 10-14 report the cost of
a preconditioned iteration and lanes 15-16 report the cost of building the
factor, and neither should hide inside the other. Accuracy mode pays for it,
because a caller who needs one pays for it.

**Repeats now grow rather than being calibrated.** A speed lane doubles
`repeats` until its bracket clears `--min-seconds`, and the last run *is* the
reported one - nothing is measured and discarded. At n=1600 and above every
lane clears it at `repeats = 1`; the growth only fires on the small sizes,
where it reached 64 for cg at n=100.

## An operational route for the two external providers

`benchmarks/buchar/linear_solve/README.md` tells a reader how to *enable*
SuperLU and oneMKL in a sentence, because a benchmark README is not where a
deployment recipe belongs. It had nowhere to point: the two reference pages
under `docs/languages/buchar/runtime/` are packager documents that assume the
mechanism is already understood, and nothing in `docs/howto/` covered it at all.

`docs/howto/enable_external_direct_solvers.md` is that route, written for the
three people who need different halves of it - the operator on a target
machine, the author of BUCHAR simulations, and the BUCLE/BUCHAR developer - and
opening with the four rules everything else follows from: a compiled program
needs no provider, discovery inspects exactly two places, a vendor DLL resolves
from the adapter's own directory and never from `%PATH%`, and the program
chooses a policy rather than a vendor.

Two operational facts in it are not written down anywhere else, and both were
established from the sources rather than assumed:

**Stage SuperLU before oneMKL.** `stage_pack.py` *appends* its line to
`direct_v1.index`; `build_superlu_provider.ps1` *rewrites* the file with its
own. Staging SuperLU into an application directory that already carries a
oneMKL entry therefore silently removes it - the files stay on disk and the
library stops being a candidate, which is precisely the deliberate-loading
property the index exists to provide, working against a packager who staged in
the wrong order.

**`import sparse;` has no search path.** `resolve_module` looks beside the
source file and then at `<current working directory>/languages/buchar/stdlib/`,
and nowhere else. A simulation author who compiles from their own project
directory gets `module not found: sparse` with nothing to configure, so the
constraint is stated where they will meet it.

## Files changed

`benchmarks/buchar/linear_solve/bench.bu`, `laplacian2d.bu`, `convdiff2d.bu`,
`run.py`, `README.md`. New `docs/howto/enable_external_direct_solvers.md`, and
`docs/readme.md` linking it.
`docs/languages/buchar/overview/language_ai_guide.md`. `docs/todo.md` and
`docs/done.md`.

The two problem programs now read eight values from stdin - `k`, `solver_id`,
`repeats`, `iterations`, `restart`, `trials`, `tolerance`, `mode` - and print
six - `dofs`, `nnz`, `status`, `residual`, `seconds`, `iterations`. One
compiled executable still serves the whole sweep, which is what keeps the
driver from ever regenerating source.

## Generated files regenerated

None. This phase touches no canonical language input, so `bucle gen` and
`bucle submit` have nothing to do here.

## Validated

- Both benchmark programs compile at `-O 2` on the **Dev** tree and on the
  **Stable** tree, and produce identical figures on both: cg to 1e-8 at n=1600
  reads 0.998 ms / 112 iterations on Stable against 1.000 ms / 112 on Dev.
- Full speed sweep, `--sizes 40,80`, both problems, every lane: **68
  measurements, 0 failed**, in 43 s. The predecessor's comparable sweep was 50
  measurements and needed two calibrated process runs for each.
- Full accuracy sweep, `--sizes 40,80`, `--iterations 5000`: **54 measurements,
  0 failed**, in 26 s, with the two jacobi non-convergences reported as
  findings rather than failures.
- Full quality sweep at `--sizes 40`: 34 measurements, 0 failed.
- The two clock cross-checks above: process wall time against the in-process
  total, and speed mode against accuracy mode.
- Lane behaviour at the edges: a declined lane on convdiff2d reports `-2` with
  no figure; an external lane with no pack built reports a provider-unavailable
  status with no figure; `pgmres` and `fgmres` at n=100 still converge
  under the pinned denormal tolerance and are marked `short` rather than
  tabulated.
- No language harness was run and none is owed: no compiler source, no
  canonical input, and no generated product changed.
- The how-to's BUCHAR snippet was compiled and run rather than written: it
  solves its 2x2 system to the exact answer. Its links and section anchors
  resolve, and `validate_agent_docs.py` passes.

## The BUCHAR language AI guide, corrected against the compiler

Every `buchar` snippet in `language_ai_guide.md` was extracted and compiled.
Most sections are deliberate fragments that borrow an identifier from a
neighbouring one, and those are the guide's own convention rather than defects;
after separating them, five real divergences remained, each confirmed by
running the corrected form.

**The direct-solver call was one argument short.** The guide documented
`direct_analyze_into(a, dfc_llt, ref analysis)`; semantics requires four
arguments, the provider policy being the third, and the snippet was rejected
outright with `'direct_analyze_into' takes 4 argument(s), got 3`. The whole
provider vocabulary was missing with it, so the section now carries the four
`direct_provider_policy` values, the nine `numerical_status` ordinals, the
square-versus-tall rule for the factor classes, and `dfc_qr` reporting
`ns_provider_capability_missing` under `dfp_native`.

**`savebin` no longer refuses what the guide says it refuses.** The guide
stated that strings, records, tuples, lists and sets are refused and showed
`savebin("s.bud", "text")` and `savebin("s.bud", 42)` as errors. All five types
and both of those calls now return `io_success`, and a string, a list and a
scalar were each round-tripped through `loadbin` to confirm it. The accepted
vocabulary is now stated as `buchar_bud_transferable` implements it - every
scalar, strings, the collections over a carried element at any nesting,
records and tuples whose fields are carried - with the sparse classes narrower
and `view`, `ref`, `file`, `expr`, function values and `assoc` refused.

**Six snippets declared a variable named `e`.** That is the builtin constant,
so each was rejected with `'e' is a reserved builtin constant and cannot be
redeclared` - and four of the six were error demonstrations whose trailing
comment named a *different* diagnostic than the one the compiler actually
reported, which is the worse failure of the two. Renamed, and each now reports
the error its comment claims.

**`linsolve_jacobi`, `linsolve` and `jacobi_precondition` were undocumented.**
All three are public and all three run; the solver list now names them.

**`min` and `max` are documented at the arguments that work.** The guide showed
`min(2, 3)`, which reaches `IR verification failed` - integer and mixed
arguments emit `call double @bucle_math_fmin(i64 2, i64 3)` against a `double`
signature. The snippet now uses `min(2., 3.)` and names the integer form on one
line, under the guide's own rule for a surface that parses and does not work.

That last one is a codegen defect and not a documentation defect. It is left
where `int()` of a `bool` was left by the preceding phase: recorded, not
repaired, because a guide correction is not where a backend is fixed.

## Remaining risk

**A measured region with no observable effect can still be optimised away.**
`BUCLE/RUNTIME-10` recorded this and it now applies to a consumer: the clock
calls are barriers for memory, not for arithmetic on locals. Every lane here
writes a solution through a `ref` parameter that is read afterwards for the
residual, so nothing measured is dead - but that is a property of these lanes
and not something the suite checks.

**The iteration count assumes convergence is monotone in `max_iterations`.**
It is, for every solver in `sparse.bu`, because each clears the solution on
entry and runs the same recurrence. A future solver that warm-started from the
incoming solution would break the bisection silently, and nothing checks it.

**A GMRES iteration is a restart cycle.** Lanes 5, 13 and 14 count outer
cycles, each up to `restart` inner Arnoldi steps, so their counts and their
per-iteration figures are comparable with each other and not with lanes 1-4.
Documented in both the README and the sources rather than normalised, because
normalising would be a guess about what a caller meant.

**No external provider was measured in this worktree.** Neither
`BUCHAR_SUPERLU_ROOT` nor `BUCHAR_ONEMKL_ROOT` is set in either build tree
here, so the external lanes were exercised only for their unavailable path.
The refactor changed nothing provider-specific - the lanes differ from the
native ones by a policy value - but the figures in `BENCHMARK-LINSOLVE1`'s
provider table have not been re-measured under the new estimator.

**Every figure remains single-threaded and machine-local**, unchanged from the
predecessor: the provider ABI pins `thread_count` to 1, and no number here is a
portable claim about any other machine.
