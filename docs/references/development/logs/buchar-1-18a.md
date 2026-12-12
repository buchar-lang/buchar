<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-18A - files, and an I/O model that does not kill the program

**Commit:** `f4c2f3c1` (2026-08-26)

The first slice of the `1-18` campaign: an opaque `file` handle, raw byte and
typed transfers, and the error model the maintainer chose over the one the gate
recommended.

Five gates were resolved before implementation began - `DG-1-18-B/C/H/I/J` - and
two of the answers reshaped the campaign rather than merely unblocking it.

## The runtime is BUCLE's, not BUCHAR's

`DG-1-18-I` is new, and it exists because the specification as written was not
shareable: `TypeKind::Resource` was neutral, but the runtime was to be
`buchar_io_rt.c` with `buchar_*` symbols and a `.bud` format documented under
`docs/languages/buchar/`. PASCALLI or BUBAS would each have needed a second
implementation, and neither could have read a BUCHAR-written file.

Opening a file, moving bytes and reporting a full device contain no language
decision, so they pass LA1's own test - the one `RUNTIME-4` applied to the string
algorithms and `RUNTIME-7I` to the elementary functions. The runtime is
`src/compiler/backend/runtime/fragments/bucle_io_rt.c`, its seventeen symbols are
`bucle_*`, its description is in `bucle_abi.json`, and it registers in
`runtime_fragment.cpp` beside the three other unowned fragments. BUCHAR keeps the
names, the mode vocabulary, `io_status`, every diagnostic, the contiguity rules.

The cost of deciding this before rather than after `1-18A` was close to zero -
the same C in a different directory under a different prefix. Retrofitting would
have renamed every symbol, moved every ABI entry between two files, changed every
lowering call site, and re-harvested the baseline.

## No I/O failure terminates a program

`DG-1-18-C` replaced its own recommendation. The gate proposed trapping; the
maintainer chose status values throughout, and the reason is recorded because it
should settle any later attempt to reopen it: a long computation whose output
disk fills at hour six still has a live process and its results in memory, and
deserves the chance to do something about that.

The model that follows is strict *and* survivable, which are one decision rather
than two in tension:

* `open` returns a `file`; a failed open returns a handle in a failed state
  carrying the reason. There is no null and no out-parameter anywhere.
* Every fallible operation latches its outcome on `f.status`, which is **sticky**
  - the FIRST failure wins, no later success clears it, and it survives `close`.
  A simulation writes ten thousand frames and checks once.
* Action methods also return `io_status`, and **an unused one is a compile
  error** with `let ignored := ...` as the explicit discard. BUCHAR had never
  rejected a discarded value before; this is the guard that stops a program which
  survives a failure from also being unaware of it.
* `close` flushes, stays idempotent, and is the single operation that reports
  `io_closed` without latching it - closing twice is idempotence working, and
  latching there would fabricate a fault and tell a program its data had not
  arrived.

## What the front end gained

`file` and `io_status` are interned language-side and never reach core's
`builtin_type_kind`, which is what keeps five future handle types from becoming
five core library types. Core's share is one neutral `TypeKind::Resource` with
its eight W1 sites, three `BuiltinKind` entries, ten CRT doors in
`bucle_rt_platform.h`, and the fragment itself.

Two mechanisms had to be built rather than reused. Core's type-name resolution
already falls back to a `TypeName` symbol in scope, so predeclaring `file` needed
no core edit at all - but a predeclared *enumerator* has no declaring node to
hang a folded constant on, so BUCHAR lowering now folds an enum constant from the
enum type's own value names when `declNode` is null. That is written generally:
any predeclared enumeration a later phase adds folds the same way.

## The measurement that was right about the wrong thing

W10 spiked the CRT surface before a line of runtime was written, and confirmed
all nine entry points resolve under both execution modes. It was still wrong.

`_ftelli64` resolves - `--check-runtime-fragments` finds it - and an `--emit exe`
program that calls it is correct. A JIT-executed program that calls it
**segfaults**: the compiler carries only `__imp__ftelli64`, an import-table slot
rather than callable code, and the process-symbol search hands ORC that slot's
address to call. A host thunk in `jit.cpp` did not displace it. MinGW-w64's
`ftello64` is worse - a `libmingwex` static that does not resolve under the JIT
at all, which incidentally confirms `_fseeki64` as correct for the link.

`fgetpos` is the answer: a genuine `ucrtbase` export *and* a real definition in
`libmsvcrt.a`, reporting through a pointer out-parameter, over an `fpos_t` that
is a signed 64-bit offset here - and ISO C rather than an MSVC extension.
`jit.cpp` needed no edit in the end.

The transferable lesson is in W10 now: `--check-runtime-fragments` proves a
symbol *resolves* and cannot prove its address is callable. Both execution modes,
running a program that actually calls it, or the door is not verified.

## Validated

BUCHAR compile **866/866 parity** and 866/866 under `--execution jit`; frontend
2/2; PASCALLI 101/101 and 36/36; BUBAS 17/17 and 15/15; harness self-tests 5/5
modules. `--check-runtime-fragments` 46/46, up from 36/36 - the ten new CRT names
are the first genuinely new demand this audit has seen, and each is justified in
`ALLOWED_CRT`. Runtime ownership holds; the ABI baseline gained exactly the
seventeen `bucle_file_*` symbols and lost none; `idempotence --language buchar`
idempotent with 66 indexed files matching the stable tree.

Nine of the twelve new cases carry `expect_heap_balance` and pass under both
execution modes. The import table of an I/O program is recorded in the phase
specification so a later addition shows as a diff.

**Files changed.** `src/compiler/backend/runtime/fragments/bucle_io_rt.c` (new),
`bucle_rt_platform.h`, `bucle_abi.json`, `runtime_fragment.cpp`, `CMakeLists.txt`,
`include/bucle/compiler/sem/type.hpp`, `builtin.hpp`,
`src/compiler/sem/helpers.cpp`, `printer.cpp`,
`src/compiler/lowering/ops/lower_ops.cpp`,
`languages/buchar/sem/buchar_sem.json`, `json_hooks.hpp`, `json_hooks.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`,
`tests/runtime/check_runtime_fragments.py`, `runtime_abi_baseline.json`,
`tests/harness/bucle_harness/languages/buchar.py`, twelve cases
`t888`-`t899`, `docs/references/phases/buchar-1-18.md`, `docs/todo.md`,
`docs/done.md`.

**Generated files regenerated.** `bucle gen --language buchar` and
`bucle submit --language buchar --what all`; `package.cpp` and `passes.cpp`
carry the three new hooks and the four new rules.

**Remaining risk.** `readraw` writes and reads the host's native representation
with no endianness or padding metadata, which is what "raw" means and what
`.bud` exists to replace - a file written on one target is not portable, and
nothing in the surface says so yet except this sentence and the concept
document. The `out/test` run container is new (`tests/harness/.../buchar.py`)
and is created in the run directory for every BUCHAR compile case, not only I/O
ones; it is inert for a case that writes nothing. `BUCHAR/1-23` is open and
directly touches this surface: `dynarray[uint8, n]` element reads load four
bytes rather than one, so `t892` verifies byte content by length and round-trip
rather than by indexing, and a program that inspects `buf[i]` today gets the
wrong answer through no fault of the I/O path.
