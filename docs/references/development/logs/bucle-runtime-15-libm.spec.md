<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-15-LIBM - a program carries its own elementary functions

Specification of the phase, kept beside its log:
[bucle-runtime-15-libm.md](bucle-runtime-15-libm.md).
Authoring rules: `docs/references/development/work_tracking_contract.md`.
Decisions: DG-7-23-A and DG-7-23-B in `docs/visions.md`.

## Objective

Every `bucle_rt_*` door in
`src/compiler/backend/runtime/fragments/bucle_rt_platform.h` that today calls
the C runtime for a transcendental function calls code compiled into the
program instead, and the compiler evaluates the same functions at compile time
with the same code. A program then computes the same bits on every machine,
whatever `ucrtbase.dll` it finds, and `bucle run` and `--emit exe` compute with
one implementation rather than with whatever each binds to.

The phase inherits the remaining task of `BUCHAR/7-23`. The tracked results of
`pde/02` and `pde/09` follow the machine that records them, because their
residuals call UCRT `pow` with the exponents 3 and 4, and `ucrtbase` 10.0.26100
and 10.0.19041 round it differently. On the new runtime the phase re-records
both examples once, and proves them byte-identical on both recording machines
by running the executables built on one machine unchanged on the other.

## The function set

The doors that call the CRT today: `pow`, `sin`, `cos`, `tan`, `asin`, `acos`,
`atan`, `atan2`, `hypot`, `sinh`, `cosh`, `exp`, `log`, `log2`, `log10`,
`expm1` and `log1p`. Every run-time math call in every language already passes
through them; `bucle_math_rt.c`, `pascalli_math_rt.c` and BUBAS's `bubas_pow`
reach them through the doors, and no lowering emits an LLVM math intrinsic.

Out of scope, because they are already exact IEEE operations or bit
manipulations and so already the same everywhere: `sqrt`, `fabs`, `copysign`,
`floor`, `ceil`, `round`, `fmin`, `fmax`. Formatting and parsing (`printf`
`%g`, `strtod`) stay with the CRT; both are correctly rounded there.

## Source

LLVM libc at `llvmorg-22.1.8`, the tag the configured toolchain reports, vendored
under `third_party/` with its licence file beside it and a row in
`PROVENANCE.md`'s table. Only the files the function set needs are copied; the
pinned tag is recorded where the copy is, and moving it is a deliberate act,
not a side effect of a toolchain upgrade.

At that tag the double `sin`, `cos`, `tan`, `asin`, `acos`, `exp`, `expm1`,
`log`, `log2`, `log10`, `log1p` and `hypot` are correctly rounded and `pow`,
`atan`, `atan2` are within one ulp. `sinh` and `cosh` have no double
implementation there and are written in this repository over its `exp` and
`expm1`. `libc/shared/math.h` exposes only part of the set (no `pow`, `tan`,
`log2`, `log10`, `log1p` or `hypot`), so the copy takes the implementations
from `src/math/generic/` and their `src/__support/` dependencies.

## The C++ fragment

`bucle_add_runtime_fragment` compiles C17 only. This phase admits a fragment
written in C++ - freestanding, no exceptions, no RTTI, `-ffp-contract=off`,
the program baseline `x86-64-v3` - whose entry points are `extern "C"` and
described by an ABI JSON exactly as a C fragment's are. It changes, together:

- the fragment build in `CMakeLists.txt`, so a `.cpp` source compiles to the
  same embedded bitcode;
- `tests/runtime/check_runtime_fragments.py`, so the audit holds a C++
  fragment to the same rules: no CRT symbol restated, no external beyond the
  stated CRT surface, no BUCLE-owned type redefined;
- LA4 in `AGENTS.md`, `CLAUDE.md` and `GEMINI.md`, and *Runtime fragments and
  the runtime ABI* in `engineering_constraints.md`, which today say a runtime
  authored as C is a fragment.

LLVM libc selects its FMA paths at compile time from the target features, so
the pinned baseline fixes which path a program takes; nothing in the fragment
may dispatch on the running CPU.

## Compile-time folding

The compiler evaluates these functions itself with the host's `std::` math, so
a compiler running on another Windows build can fold a different constant. The
sites known now: `languages/buchar/sem/src/symbolic_term.cpp` (the numeric
evaluator, `sin`/`cos`/`exp`/`log`/`pow` among others),
`symbolic_pass.cpp` and `symbolic_poly.cpp` (`^`), `json_hooks.cpp` (a unit
scale raised to a power) and `languages/buchar/lowering/src/lower_ops.cpp`
(unit-conversion factors). Each calls the vendored functions instead. A site
the phase finds beyond these is in scope.

## Acceptance

- The cross-machine method of
  [`BUCHAR/7-23`](../development/logs/buchar-7-23.md) - executables built on
  one machine, run unchanged on the other, outputs compared byte for byte -
  shows every example result identical on both recording machines, `pde/02`,
  `pde/07` and `pde/09` included.
- Full parity of all three languages passes. A golden that moves does so
  because a printed value now comes from the vendored function, and the phase
  log names each one.
- `check_examples.py` re-records whatever the change moves, once, and a second
  run on either machine changes nothing.
- `NOTICE-COMPILED-PROGRAM.txt` and `docs/legal/compiler-output.md` name the
  vendored code inside the runtime; its licence is the runtime's, so the
  obligation they state does not change.
- A benchmark of a `sin`/`exp`/`pow`-heavy loop against the CRT is recorded in
  the phase log. A slowdown is reported, not fixed in this phase.

## Gate

None open. A second C++ fragment, or a fragment that needs the C++ standard
library, is a new gate.
