<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-11 - one C runtime under the JIT

**Commit:** `8b50544b` (2026-09-05)

`bucle run` did not link a program against a C runtime. It linked it against a
per-symbol mixture of two, chosen by a search order nothing in this repository
stated or controlled, and the mixture was not the one `--emit exe` produces.

**The cause, in one sentence.** Two C runtimes are mapped into `bucle.exe` -
`ucrtbase.dll`, the compiler's own, and `msvcrt.dll`, pulled in by
`ADVAPI32.dll` - and LLVM's process-wide symbol search walks loaded modules in
reverse load order, which here reaches the legacy one first. LLVM's own comment
at that loop names this exact hazard and picks reverse order to avoid it; the
heuristic assumes the UCRT loads last, and in this process it loads at index 5
against `msvcrt.dll` at 16. Every symbol the five hand-defined stdio thunks did
not cover therefore bound to the legacy runtime: the heap, `exit`, libm, the
string family, and the whole `bucle_rt_platform.h` file-I/O door set.

**It computed different answers, and that is what settles it.** A chaotic map
amplifying one ULP - `x = sin(x*1000) + cos(x*7)`, 600 iterations from 0.5 -
printed `0.317402` under `bucle run` and `1.56844` under `--emit exe`, at every
`-O` level and identically across 128 concurrent runs. Calling each DLL's
`sin`/`cos` directly through `GetProcAddress` settles which is which: the two
first disagree at iteration 41, and the JIT's trajectory is msvcrt's. Nothing
in the repository required the two modes to agree - P6 governs dynamic against
hardcoded, not JIT against native - so no harness lane would have caught it, and
`%g` at six significant digits hides it in the only two corpus cases that call
libm directly.

**DG-RT-O resolved: name the library.** `addUcrtSymbolGenerator` adds a
`DynamicLibrarySearchGenerator::Load("ucrtbase.dll", ...)` to the main JITDylib
ahead of the process generator. ORC tries a JITDylib's generators in the order
they are added, so every symbol the UCRT exports now resolves to the UCRT and
only what it genuinely lacks - `printf`, `scanf`, `snprintf`, already
hand-defined - reaches the process search at all. Its correctness does not
depend on a list of names being complete, which is the property the hand-defined
table cannot have and the reason option (a) was rejected. The hand-defined
symbols still win, because a JITDylib's own definitions are found before any
generator runs, and that ordering is load-bearing for `putchar` and `puts`,
which the UCRT does export: they must stay on the compiler's own `stdout`.
The rationale is in `docs/visions.md`; option (c) is queued as
`BUCLE/RUNTIME-12`.

**The audit was answering for the wrong runtime, and now cannot.**
`resolveSymbolsInJIT`, which `--check-runtime-fragments` uses to prove a
fragment's externals resolve, builds its JIT through the same `makeJIT` and so
inherited the same policy: it had been certifying resolution against msvcrt and
reporting success. Check 6 of `check_runtime_fragments.py` is the standing
statement that the two are one set - every name `ALLOWED_CRT` permits must be
answerable by `jit.cpp`'s hand-defined table or by a library `jit.cpp` names,
and every name `ALLOWED_PLATFORM` permits must be a `kernel32.dll` export. It
reads both the thunk list and the library list out of `jit.cpp` with a regex, so
a widened allowlist with no matching thunk fails, and so does deleting the
generator; all three arms were negative-tested. `sprintf` is the one name it
found and the one name removed: the UCRT exports it no more than it exports
`printf`, nothing in the tree calls it, and permitting it while only msvcrt
could ever have answered it is what the check exists to refuse.

**Two records corrected, and one that had already been.**
`bucle_rt_platform.h`'s file-I/O block recorded that its nine entry points
"resolve under the JIT by ordinary process search" - a correct measurement with
the wrong conclusion drawn from it, and the sentence a future port would have
trusted. The set worked only because it is self-consistent, msvcrt `fopen`
paired with msvcrt `_errno`. Its two kernel32 blocks say the same thing and are
right for a reason now stated: no second module in the process exports those.
`docs/todo.md`'s unowned-findings bullet, which attributed the stdout-reordering
symptom to `putchar`/`puts` reaching the process generator, was already removed
by `DOCS/UPDATE-20` and needed nothing.

**Files changed**

- `src/compiler/backend/llvm/jit.cpp` - `addUcrtSymbolGenerator` and its
  `_WIN32` conditional in `makeJIT`.
- `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` - the file-I/O
  block's JIT-resolution paragraph rewritten; the dynamic-library and clock
  blocks qualified.
- `tests/runtime/check_runtime_fragments.py` - check 6, `sprintf` removed from
  `ALLOWED_CRT`, docstring.
- `tests/buchar/cases/compile/t1002_jit_crt_libm_agreement/` - new case,
  `main.bu` and `expected.stdout.txt`.
- `docs/visions.md`, `docs/todo.md`, `docs/done.md`,
  `docs/references/development/phase_index.md`;
  `docs/references/phases/bucle-runtime-11.md` deleted.

**Generated files regenerated** - `buchar`, `pascalli` and `bubas` products
before the first Dev build; `phase_index.md`.

**Validated** - both release presets configured and built, `buchar`/`pascalli`/
`bubas` regenerated before the first Dev build.

- The probe agrees under `bucle run` and `--emit exe` at `-O` 0, 1, 2 and 3,
  and `t1008` was negative-tested: the pre-fix binary printed `0.317402` for it
  and this one prints `1.56844`, which is what the executable has always given.
- `buchar compile --strategy parity --jobs auto` 981/981 under `--execution exe`;
  `--strategy hardcoded --execution jit --jobs auto` 975 passed with the 6
  `exe_only` cases skipped, over five consecutive runs. A sixth run - the first
  of the six, before those five - reported one failure whose name was not
  captured and which did not recur; it matches `BUCLE/JIT-HEAP-PARALLEL`'s
  load-dependent profile on this exact lane, but that attribution is inference
  rather than evidence and is recorded as an open observation.
- `pascalli compile --strategy parity` 102/102 and `--execution jit` 102/102.
  `bubas compile` 17/17 in both lanes, `bubas frontend --strategy parity` 15/15.
- `--heaptrc` balance was carried by the JIT lane itself rather than separately:
  95 cases with the heap-balance marker and 5 with the alloc-fault marker ran
  under `--execution jit` and passed, the four `t904`-`t907` solver cases and
  the collection/sparse cases re-run focused afterwards.
- `check_runtime_fragments.py` all eight checks on Dev and on Stable;
  `--check-runtime-fragments` 60/60 with the host-supplied count unchanged from
  the pre-fix binary, and both attribution lines reported. Check 6 was
  negative-tested three ways: an allowlist entry no named library answers, the
  generator deleted from `jit.cpp`, and a platform name kernel32 does not
  export. Each produced the intended failure.
- `validate_agent_docs.py`, `sync_done_metadata.py --check` and
  `git diff --check` clean.

**Remaining risk** - the process generator still answers on Windows for what the
UCRT does not export, so an external nobody has audited can still bind silently;
that is exactly what `BUCLE/RUNTIME-12` closes. The heap a program uses moved
from msvcrt's to the UCRT's, which is the intended change and the one with the
widest blast radius: the heaptrc lanes above are the evidence, and there is no
allocation-heavy sweep beyond them. `t1008` observes libm only - the heap,
`exit` and the file doors have no equivalent amplifier and are covered by the
audit rather than by a case. The conditional is spelled `_WIN32` rather than the
adjacent `__MINGW32__`, because the two-CRT ambiguity is a property of the
platform and not of the toolchain that built the compiler; on this repository's
only host the two predicates select the same code.
