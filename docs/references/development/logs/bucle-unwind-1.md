<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/UNWIND-1 - compiled functions carry Windows x64 unwind tables

**Commit:** `66cd83e4` (2026-10-08)

A function LLVM inferred `nounwind` got no `.pdata` entry, so a debugger, a
profiler or WER could not walk the stack through it. In the Chudnovsky
benchmark's `pi.exe`, 14 of 21 BUCHAR functions had none, including
`schoolbook`, `add` and `part`, and a sampling profiler lost every caller above
them. Found by `BUCHAR/BENCHMARK-1`. Gate: none.

## Cause

LLVM emits Windows x64 unwind information for a function when
`Function::needsUnwindTableEntry()` holds: it carries `uwtable`, may throw, or
has a personality. Clang's MinGW target stamps `uwtable` on every definition
and sets the `uwtable` module flag; BUCLE did neither. A BUCLE function that
calls or reserves stack but that LLVM proved `nounwind` therefore had no entry,
and the unwinder read its return address from the wrong slot. Runtime fragments
were unaffected, because clang compiles them.

## Fix

* **`requireUnwindTables(llvm::Module&)`**, in the LLD-free `opt_pipeline`
  translation unit that ahead-of-time emission and the JIT already share. It
  sets `uwtable(async)` on every definition and the `uwtable` module flag to
  `2`, which is what `Function::createWithDefaultAttr` reads, so a function a
  pass synthesizes later carries it too. The flag is set with
  `setModuleFlag`, not `Module::setUwtable`: the latter adds, and a module that
  linked a clang fragment already carries the flag, so a second copy fails IR
  verification as a duplicate module flag.
* **Called in `optimizeAndEmit` right after the module layout is stamped**,
  before both the LTO pre-link and the per-module pipeline, and in
  `executeInMemory` before the middle end. One site covers every module the
  backend emits - program, unit and `program_runtime` - and every IRBuilder
  runtime body, which `bir_to_llvm` never sees. Stamping before the middle end
  rather than at object emission keeps `optimizeAndEmit`'s rule that
  `--emit ll` shows what the object is built from, matches where clang stamps
  it, and lets the inliner's attribute merge see it.

A frameless leaf - no call, no push, no write to `%rsp` - still gets no entry,
as under clang. The Windows x64 ABI exempts exactly those, because the
unwinder finds their return address at `[rsp]`.

## Coverage

* **`check_program_target.py` check 5**: every emitted function that calls,
  pushes, or writes `%rsp` has a `.pdata` entry, read from each object with
  `llvm-objdump -d` and `llvm-readobj --unwind`. It asks the object rather than
  the IR, so it also catches a module that reaches the code generator without
  passing through the stamp. On the objects built before the fix it names
  `main`, `fib_pair` and `halve` of
  `t1177_tuple_unpack_later_and_recursive_call`; after it, none.
* **231 `--deep` LLVM goldens re-recorded** - 30 BUBAS, 16 BUCHAR, 185 PASCALLI.
  Each differs from `HEAD` only by `uwtable` and the attribute-group
  renumbering it causes, proven by comparing both sides with `uwtable` and
  group numbers normalized away. The compiler without the stamp reproduced
  every golden except the three below, and with and without the stamp every
  emitted module differed by `uwtable` alone.

Three `--deep` goldens were stale on this baseline for reasons unrelated to
this phase, and were left as they are rather than absorbed:
`t1171_expr_rational_exponent_bir` and `t1172_mixed_int_float_power_bir`
(BIR and LLVM: a program global now folds to a `constant`), and
`t925_complex_static_array_aggregate` (semantic table; its `expected.ll` was
re-recorded alone, by hand from the verified output, because the harness
update rewrites every golden of a case).

## Validation

Dev built warning-free after regeneration. Program-target audit over the whole
corpus: 1171 programs, 21665 functions needing an unwind entry, all covered;
under `--lto thin`, 8417, all covered; the other four checks unchanged.
`bucle run` (JIT) and the executable both print the golden for t1177.
`sample_profile.py` on `pi.exe 100000 1` walks to the thread root through every
BUCHAR frame: `main` 99.9% inclusive, `pi_limbs` 98.8%, `multiply` 97.4%.
Both of `pi.exe`'s objects are fully covered; a residual 5.2% `<caller lost>`
under `buchar_dynarray_resize_nd` lies in code BUCLE does not emit.

The backend is shared by all three languages, so every suite ran under
parity on Dev: BUCHAR compile 1258/1258, BUCHAR frontend 201/201, PASCALLI
compile 264/264, PASCALLI frontend 79/79, BUBAS compile 145/145, BUBAS frontend
30/30. Stable built warning-free.
