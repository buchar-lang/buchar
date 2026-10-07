<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-1 - cross-language Chudnovsky pi benchmark

**Commit:** `f00a1158` (2026-10-07)

The first benchmark of a second kind. `benchmarks/buchar/` asks how fast BUCHAR
does something; `benchmarks/cross_language/` asks how fast BUCHAR runs a program
that another language also runs. Its first member computes pi to 100 000 digits
by the Chudnovsky series with binary splitting, written as one program in
BUCHAR, C++ and Python, with Python's built-in `int` as a reference row.

No compiler source, no canonical language input, no generated product. Four
programs, one driver, one README, and seven defect entries in `docs/todo.md`.

## The gate

`DG-BENCHMARK-1-A`, resolved by the maintainer before implementation: every
lane runs the same algorithm over the same hand-written bignum, and a tuned
library appears only as a labelled reference row. The reasoning is in
`docs/languages/buchar/design_visions_and_plans.md`, *Cross-language
benchmarks*; the specification sits beside this log as
`buchar-benchmark-1.spec.md`.

## The program

Base-10^9 limbs in 64-bit signed integers, because BUCHAR has no shift, no
bitwise operator and no 128-bit product, and a limb product below 10^18 needs
none. Schoolbook below 32 limbs, Karatsuba above. The final step evaluates
`426880 sqrt(10005) Q / T` in fixed point with Newton iterations for
`1/sqrt(10005)` and `1/T`, so no lane writes a long division.

`pi.py` was written and verified first, then ported line for line. The first
version of both it and the reference computed pi/2 to thirteen digits and
agreed with each other - the denominator had counted the `13591409` term twice,
once in `T` and once explicitly. It was caught by reading the digits, which is
why the driver now compares the reference with a written-out constant before
trusting it as the oracle.

## What the benchmark found

At 100 000 digits BUCHAR takes 3.15 s, C++ 0.44 s, Python's `int` 0.22 s; the
pure-Python lane takes 0.78 s at 10 000 digits, 71 times C++. A bare
4000 x 4000-limb schoolbook loop runs at parity with C++ (29.3 against
29.0 ms), so the backend is not the gap. Removing causes one by one from a copy
of `pi.bu`:

- skipping a no-op `resize` in `trim`: 3.09 s -> 2.55 s (`6-4`);
- writing `BASE` as a literal instead of a top-level `let`: 2.55 s -> 1.13 s
  (`6-2`);
- the remainder, about 2.5x, first read from the IR and then profiled below: per-element
  header reloads and in-loop bounds checks (`6-3`), and array creation at three
  allocations to C++'s one, 312 748 against 44 180 at 10 000 digits.

Defects met while writing it, each recorded as its own `docs/todo.md` entry:

- `1-47` - a `dynarray` returned inside a tuple is released before the caller
  reads it: a use-after-free that an `--emit exe` build shows and the JIT hides.
- `1-48` - unpacking a tuple returned by a function defined later in the file is
  rejected, which includes a function's own recursive call.
- `1-49` - `print` of a tuple or a `dynarray` reaches LLVM and fails IR
  verification, an SG1 violation.
- `6-2`, `6-3`, `6-4` - the three performance defects above.

Two things that looked like defects were not. `a > 1 and b == 0` does not parse
because comparison is BUCHAR's lowest-precedence operator and `and` binds
tighter, by the grammar's design; the guide uses the parenthesised form in one
snippet but never states the rule. And `e` and `pi` are reserved constants.

## Profiling the gap

At the maintainer's request the gap was then profiled rather than inferred. No
profiler is installed on the machine, so a small one was written for the
purpose: it suspends the program's thread about every half millisecond, reads
the instruction pointer, walks the stack with `dbghelp`'s `StackWalk64`, and
names exe frames from `llvm-nm` and DLL frames from each DLL's export table.
The maintainer then asked to keep it, and it is now
`src/scripts/windows/profiling/sample_profile.py`, with `--annotate` for the
per-instruction view used below and `--json` for the counts. Both lanes were
profiled with it at 100 000 digits.

Two of its rules came out of reading its own output. A stack walk that passes a
function with no unwind entry yields addresses no module owns until it finds a
real frame again; each such run is reported as one `<caller lost>`, so an edge
never joins two frames that were not adjacent while the frames recovered above
it still count. And the program runs about twice as long under sampling,
because its thread is stopped while the stack is walked - so the tool prints
shares, and the seconds in the table below come from the shares applied to an
unprofiled run.

Per trial, BUCHAR against C++:

| Where | BUCHAR | C++ |
| --- | ---: | ---: |
| schoolbook inner loop | ~1.75 s | ~0.23 s |
| heap allocator | ~0.65 s | ~0.15 s |
| `resize_nd` and its `memmove` | ~0.45 s | - |
| `subtract`, `add`, `part`, `add_into` | ~0.27 s | ~0.03 s |

An instruction-level profile of `schoolbook` put 85% of its samples on two
`idivq`. `BASE` is a writable global, so the divisions cannot become multiplies,
and every element store may alias it, so it is reloaded and `%` and `//` cannot
share one division. With `BASE` written as a literal the same loop runs at
C++'s speed. `subtract`'s borrow is a branch in BUCHAR and a `cmovns` in C++:
each arm's store carries its own bounds check and header reload, which blocks
if-conversion. That moves `6-3` from inferred to measured, and adds
`BUCLE/UNWIND-1`: the profiler lost every caller above 14 of the 21 BUCHAR
functions, because BUCLE emits no `uwtable`, LLVM infers `nounwind`, and such
a function gets no `.pdata` entry.

## Files changed

- `benchmarks/cross_language/chudnovsky/pi.bu`, `pi.cpp`, `pi.py`,
  `pi_reference.py`, `run.py`, `README.md` - new.
- `docs/todo.md` - defect entries `1-47`, `1-48`, `1-49`, `6-2`, `6-3`, `6-4`,
  `BUCLE/UNWIND-1` under a new *BUCLE infrastructure* section, the deferred
  `5-36`, class R, and the two-run defect plan in *Sequencing*;
  the phase's own entry added and removed.
- `docs/languages/buchar/design_visions_and_plans.md` - *Cross-language
  benchmarks*, the resolved gate.
- `docs/references/development/python_tooling_reference.md` - rows for the
  driver and the profiler.
- `src/scripts/windows/profiling/sample_profile.py` - new: the profiler.
- `docs/references/phases/buchar-5-36.md` - new: the deferred `bigint` phase.
- `docs/references/development/logs/buchar-benchmark-1.md` and
  `buchar-benchmark-1.spec.md` - this log and its specification.

## Generated files regenerated

`out/docs/phase_index.md` only. No language product: nothing under
`languages/`, `src/` or `include/` changed.

## Validated

- Every lane's complete digit string equal to the reference at 1, 9, 10, 100,
  1 000 and 10 000 digits, and BUCHAR and C++ also at 100 000; the reference's
  leading digits equal to the constant.
- `run.py --build dev` at the default sizes and `--build stable` at 1 000 and
  10 000: no lane wrong or failed.
- The C++ lane builds without a warning under `-Wall -Wextra`.
- The profiler on both lanes at 100 000 digits, with `--annotate` and `--json`;
  a missing program and a missing `--` refused with a message.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: clean.
- The Dev tree predates `BUCHAR/INSTALL-7` by twelve minutes. That commit adds
  icon resources and packaging scripts only, so it was not rebuilt; the Stable
  tree reproduces the Dev figures and every defect.

No harness run is owed: no compiler, generator or language input changed.

## Remaining risk

- The figures are one machine's. The README says so, and they will move as
  `6-2`, `6-3` and `6-4` are fixed.
- The profile's shares come from about 5 000 samples per lane and nearest-
  export names in system DLLs; the heap figures aggregate ntdll internals that
  no export names exactly.
- The fixed-point final step relies on three guard limbs, and the precision
  schedule on Newton's quadratic convergence; neither is proven, both are
  checked by the full-string comparison at every size the driver runs.
- The defect reproductions under `local/playground/buchar/defects/` are
  untracked and will not survive a clean worktree; each entry states its
  reproduction in words as well.
