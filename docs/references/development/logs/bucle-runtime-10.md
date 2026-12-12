<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-10 - the clocks

**Commit:** `65aa723b` (2026-09-04)

A compiled program could not read a clock. Not a monotonic one, not the
calendar, not the cycle counter - there was no notion of time in any fragment,
any door, or any language surface. `BUCHAR/BENCHMARK-LINSOLVE1` recorded the
consequence one entry below this: it timed whole processes from outside and
cancelled startup, matrix construction, provider loading and symbolic analysis
with a two-point slope estimator, because the program under measurement had no
way to say when it started.

Three symbols in a new `bucle_time_rt` fragment, surfaced in BUCHAR and
PASCALLI. BUBAS is deliberately out of scope; `BUBAS/CLOCKS` in `todo.md` says
what it costs and why it is a phase of its own.

## Three clocks, because they answer three questions

| Symbol | Primitive | Answers | Measured |
| --- | --- | --- | --- |
| `bucle_time_monotonic_seconds` | `QueryPerformanceCounter` | how long did that take | 100 ns |
| `bucle_time_cycles` | `__builtin_readcyclecounter` | how many cycles did that take | 1 cycle |
| `bucle_time_unix_ms` | `GetSystemTimePreciseAsFileTime` | what time is it | 100 ns |

They are not substitutes. Only the first is safe to subtract from itself, and
only the last can move backwards. Every figure above was measured on the target
toolchain before the design was written rather than quoted:
`QueryPerformanceFrequency` is 10 MHz and the empirical tick step is 1.00001e-7
seconds, and 171 802 814 cycles over 59.16 ms is 2.904 GHz, which agrees with the
monotonic reading - the two independent clocks corroborate each other rather than
each being trusted alone.

A fourth was weighed and declined. `GetProcessTimes` reports CPU actually
consumed, which is the honest number for a descheduled process, but its
granularity is the scheduler quantum - about 15 ms. Offering it beside a door
measured at 100 ns would invite it to be read as an equal.

The monotonic clock is unanchored: seconds since boot, no epoch of its own.
Anchoring it at the first call would need a static holding that answer, which is
the process-wide state DG-1-18-D refused for the environment door on the
principle that every result of a call is returned by that call. Refusing it costs
nothing - binary64 at seconds-since-boot magnitude carries a ulp around a tenth
of a nanosecond, against a counter whose measured step is 100 ns - so the
contract is stated positively: **differences are meaningful, the absolute value
is not.**

## The cycle counter costs nothing to reach

`__builtin_readcyclecounter` is an LLVM intrinsic that becomes one `rdtsc`. It
names no symbol at all, so it widens neither the CRT surface nor the platform
surface and leaves the JIT nothing to resolve - the only door in
`bucle_rt_platform.h` that adds no entry to either allowlist.

The other three entry points are `KERNEL32.dll` exports, confirmed in the import
table of a linked probe. `BUCLE/DYNLOAD-1` had already established the two
properties that matter - kernel32 is in the target sysroot's `defaultLibs`, and
it is mapped into every Windows process before any BUCLE code runs - so neither
the link recipe nor `jit.cpp` needed a line. Both were re-measured here rather
than inherited on trust, and `--check-runtime-fragments` reports all 60 fragment
externals resolving under the JIT.

## The purity trap, and the measurement that proved it

**A clock marked pure folds `t1 - t0` to a compile-time zero.** A name in a
language's `pureFns` is marked `bir::Function::isPure`, which the backend
realizes as LLVM attributes so the middle end may merge repeated calls with equal
arguments - and a nullary call has equal arguments to every other nullary call.

This was not left as an argument. The clocks were temporarily marked pure and the
experiment run: `t1 - t0 > 0.` printed **false** while the loop between them still
ran and `acc > 0.` printed **true**. The defect appears only under optimization,
with every golden still passing at `-O 0`, which is the worst shape a defect can
take.

The fix is structural rather than remembered. The three lowering arms call
`ensure_fn` rather than `ensure_pure_fn`, so a language's `pureFns` entry cannot
reach a clock at all even if someone adds one.

## Each language spells a nullary builtin its own way

BUCHAR writes `now()`, `cycles()`, `unix_ms()` - calls, mapped in
`tables.builtins`. A clock read is an action, and a bare `now` would read as a
constant beside `pi` and `e`.

PASCALLI writes `Now`, `Ticks`, `MSecNow` - bare names, mapped in
`tables.valueBuiltins` beside `inputln` and lowered through the existing
`inputFns` mechanism. Not a preference: **Pascal has no empty argument list**, and
`now()` is a parse error there. The language owns its surface and core learns
neither word - `impl_sem_bind_builtin_identifier` and the call table both key on
`MonotonicSeconds`, which names what is measured.

## Three defects found while building it, each in a hand-maintained list

**The dynamic interpreter dropped the clocks silently.** `parse_builtin_kind` in
`src/compiler/dyn-lower/interpreter.cpp` knew one name, `InputLn`, and returned
`None` for anything else - which is not an error but a *drop*. The generated
hardcoded engine emits `BuiltinKind::<key>` straight into C++, so any key naming
an enumerator compiles, while the dynamic engine has to recognize the spelling by
hand. PASCALLI's clocks therefore lowered to nothing in dynamic mode only, and
the harness caught it as `hardcoded and dynamic program output differs`. This is
P3's warning in its exact predicted shape.

**`bind_builtin_identifier` carried its own kind list**, separate from
`builtinKindFromPackage`, and needed the three names before PASCALLI emitted a
call at all.

**A value builtin was matched case-literally in a case-insensitive language.**
The site above compared source text to the table key with no canonicalization,
while the call path beside it canonicalizes - so PASCALLI's `Sqrt(9.0)` worked in
any capitalization and its `InputLn` bound nothing, lowered to nothing, and left
its variable uninitialized. That is a **segmentation fault rather than a
diagnostic**, it predates this phase, and the PASCALLI language AI guide
documents the exact spelling that failed.

Fixed here rather than filed, because it is the mechanism this phase's PASCALLI
surface depends on, and shipping a `Now` that answered to one capitalization
while `Sqrt` answered to all of them would have been shipping a known defect. The
fix is `canonicalize_name` under the package's own `namePolicy.caseSensitive`,
**not** the call path's unconditional lowercasing: BUCHAR is case-sensitive and
its value builtins include `I` for the imaginary unit, so folding case there
would let an undeclared `i` - the commonest loop index there is - bind silently
to the imaginary unit instead of being reported. Verified both ways: PASCALLI's
`Now` and `InputLn` now bind, and BUCHAR's undeclared `i` still reports
`unknown identifier 'i'`.

## Files changed

Core: `bucle_rt_platform.h` (a `clocks` block - three declarations, three
doors), new `bucle_time_rt.c`, `CMakeLists.txt`, `runtime_fragment.cpp`,
`bucle_abi.json`, `builtin.hpp`, `sem/helpers.cpp`, `sem/ops/sem_ops.cpp`,
`lowering/ops/lower_ops.cpp`, `dyn-lower/interpreter.cpp`.

Languages: `buchar_sem.json`, `buchar_lower.json`, `json_hooks.hpp` and
`json_hooks.cpp` (the arity hook plus its dynamic registration),
`pascalli_sem.json`, `pascalli_lower.json`, then regenerated and submitted - 66
BUCHAR files and 76 PASCALLI files.

Tests and docs: `check_runtime_fragments.py` (`ALLOWED_PLATFORM`),
`runtime_abi_baseline.json`, `t1000_clocks`, `t1001_clock_arity_errors`,
PASCALLI `clocks`, and the two language AI guides.

## Generated files regenerated

`bucle gen --language buchar` and `--language pascalli`, then
`bucle submit --language <lang> --what all`. BUBAS was regenerated and rebuilt
but its products are unchanged, as it acquires no surface here.

## Validated

Dev and Stable both build. Full parity: BUCHAR compile 980, PASCALLI compile 102,
PASCALLI frontend 36, BUBAS compile 17, BUBAS frontend 15, BUCHAR frontend 2 -
**0 failed**. Regeneration idempotence green for all three languages. All four
`tests/runtime` audits hold, the ABI baseline was re-recorded at 487 symbols, and
the documentation validator passes. The three new cases pass on the Stable tree
as well as Dev.

Goldens print derived booleans only - `t1 >= t0`, `cycles() > c0`, and a Unix-ms
window between 2023-11-14 and 2050-01-01 - because no clock reading is
reproducible. Each case prints its loop's result too: a loop nobody reads is dead
code, and a dead loop would make the cycle assertion pass for the wrong reason.

## Remaining risk

**A measured computation with no observable effect can still be optimized away
between two clock reads.** The calls are barriers for memory, not for arithmetic
on locals; the probe that produced the figures above needed `volatile` to keep
its loop alive. No runtime facility can change this, so both language guides
state it instead.

**PASCALLI does not check clock arity and BUCHAR does.** BUCHAR reports
`'now' expects no arguments, got 1`; PASCALLI's value-builtin path has no
argument list to be wrong in the first place. PASCALLI checks arity only for its
string builtins - `Sqrt(1,2)` is accepted there today - so the clocks follow that
language's existing standard rather than diverging from it.

**Windows-only, as the whole runtime is.** A Linux or macOS backend replaces the
three declarations and the three doors in the `clocks` block with
`clock_gettime` and nothing else.

**Nothing yet consumes the clocks.** `benchmarks/buchar/linear_solve/` still
times whole processes with its two-point slope estimator; converting it to
in-process timing is available now and was left out of this phase deliberately.
