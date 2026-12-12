<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-52 - a `uint64` past 2^63 is a magnitude, not a negative number

**Commit:** `4fe6d0d9` (2026-10-10)

`let m: uint64 = 4611686018427387904;` then `m + m` printed
`-9223372036854775808`, and `(m + m) // 2` printed `-4611686018427387904`. The
phase found the same misreading in `%`, the four orderings (`2^63 > 1` was
false), `str()`, and every conversion to `float` (`-9.22337e+18`): core lowering
emitted `sdiv`, `srem`, `slt` and `sitofp` for every integer, and print and
`str()` reached the language's signed `i64` writer. `uint32` and narrower were
correct, being zero-extended into 64 bits. Same on Dev and Stable, at `-O 0` and
`-O 2`. Found by `BUCHAR/1-49`.

## Decision

The maintainer resolved four gates. DG-1-52-A and -D are in
`docs/languages/buchar/design_visions_and_plans.md`, *Unsigned 64-bit values*;
DG-1-52-B and -C are cross-cutting and in `docs/visions.md`, *Signedness is a
language's promise*.

- **DG-1-52-A.** Every operation whose answer depends on the top bit: `print`,
  `str()`, `/`, `//`, `%` and their compound forms, the orderings, and every
  conversion to `float`.
- **DG-1-52-B.** Core logic, switched on by the language: `unsignedIntegers` in
  the lowering contract. It was first resolved as always on; the evidence that
  PASCALLI's `byte`/`word`/`longword` share the kinds and the 64-bit
  representation - so `b < i` with `i = -1` would flip from false to true - was
  brought back to the maintainer, who chose the opt-in.
- **DG-1-52-C.** A BUCLE-owned Tier-A writer and string conversion.
- **DG-1-52-D.** A literal at or above 2^63 stays refused (DG-1-51-B); the
  value is reached by arithmetic.

## The repair

- **The setting.** `LoweringPackage::unsignedIntegers` is read from the
  contract's top level. `LoweringInterpreter`'s constructor copies it onto
  `LoweringContext::unsignedIntegers`; the generated `GeneratedLowerer`
  constructor does the same through the new `{{CONTEXT_SETTINGS}}` key of
  `engine_class_frame_begin.tpl`, and the prebuilt package carries it. Both are
  emitted only when set, so PASCALLI's and BUBAS's products are byte-identical.
- **The rule.** `impl_is_unsigned_wide` is true for an `isUnsignedIntKind` type
  that is not narrow, under the setting. An integer operation is unsigned when
  either operand is - C's conversion when the unsigned operand is as wide, and
  what BUCHAR's join already says (`uint64 + int` is a `uint64`).
- **BIR.** `Builder::uitofp` is an `Op::Cast` to f64 with `immI64 = 1`, the
  flag `widen_int` already uses for zext; `bir_to_llvm` picks `CreateUIToFP`
  from it. No new opcode.
- **Core ops.** `impl_emit_binary_op` uses `udiv`/`urem` and the unsigned
  predicates, and converts an unsigned operand beside a `float` with `uitofp`
  before the backend's signed mixed-operand coercion would. `impl_int_to_f64`
  serves the call-argument widening, `float()`, the math builtins and `^`.
  `impl_widen_to_complex`, already called at every typed store, gained a Real
  arm for an unsigned source, because the store coercion it would otherwise
  rely on converts signed. Print and `str()` select the new writers.
- **Runtime.** `bucle_print_u64` and `bucle_string_from_u64` in the BUCLE string
  fragment, the second through the `bucle_string_arc_from_bytes` adapter;
  `bucle_rt_format_u64` beside `bucle_rt_print_u64`; both described in
  `bucle_abi.json` and listed in the fragment's `provides`.
- **BUCHAR (Tier C).** `/=` and `%=`; the `sitofp` of the `complex(...)`
  builtin, the complex operand, the `real`/`imag`/`abs2` family, and the
  integer-to-real element copy.

The two `s += n` stringify sites were left alone: semantics refuses `string +
uint64`, so neither is reachable.

## Files changed

- `include/bucle/compiler/bir/builder.hpp`, `src/compiler/bir/builder.cpp`,
  `src/compiler/lowering/bir_to_llvm.cpp` - `Builder::uitofp` and its emission.
- `include/bucle/compiler/lowering/context.hpp` -
  `LoweringContext::unsignedIntegers`.
- `include/bucle/compiler/dyn-lower/package.hpp`,
  `src/compiler/dyn-lower/package.cpp`, `src/compiler/dyn-lower/interpreter.cpp`
  - the contract field, its loading, and the dynamic copy onto the context.
- `src/gen/emit_lower_package.cpp`,
  `src/gen/templates/lower/engine_class_frame_begin.tpl` - the prebuilt-package
  field and the `{{CONTEXT_SETTINGS}}` key of the generated engine.
- `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `src/compiler/lowering/ops/lower_ops.cpp` - `impl_is_unsigned_wide`,
  `impl_int_to_f64`, the Real arm of `impl_widen_to_complex`, the binary op,
  call-argument widening, `float()`, the math builtins, `^`, print and `str()`.
- `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` -
  `bucle_rt_format_u64`.
- `src/compiler/backend/runtime/fragments/bucle_string_rt.c`,
  `src/compiler/backend/runtime/runtime_fragment.cpp`,
  `src/compiler/backend/runtime/bucle_abi.json` - `bucle_print_u64`,
  `bucle_string_from_u64`, their `provides` entries and descriptions.
- `tests/runtime/runtime_abi_baseline.json` - re-recorded: +2 symbols, nothing
  else.
- `languages/buchar/lowering/buchar_lower.json` - `"unsignedIntegers": true`.
- `languages/buchar/lowering/src/lower_ops.cpp` - the Tier-C sites above.
- `languages/buchar/lowering/src/lowering_engine.cpp`,
  `languages/buchar/lowering/src/package.cpp` - submitted products, one line
  each.
- `tests/buchar/cases/compile/t1222_uint64_unsigned_values/` - new, stdout,
  heap-balanced: print, `str()`, `//`, `/`, `%`, `/=`, `%=`, a `def` argument
  and return, orderings against a `uint64`, an `int` and a literal, and every
  `float` conversion position; `uint32` unchanged.
- `tests/buchar/cases/compile/ai277_unsigned_integers/` - guide snippet.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md`,
  `docs/languages/buchar/overview/buchar_ai_guide.md` (rendered) - *Integer
  widths*.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-52-A and -D.
- `docs/visions.md` - DG-1-52-B and -C.
- `docs/references/lowering/lowering_package_reference.md` - the new key.
- `docs/references/phases/buchar-1-57.md` - DG-1-57-D's `1-52` sentence
  rewritten as the constraint it now is.
- `docs/todo.md` - `1-52` removed from the queue, classes L and K, the wave
  table and its notes; the `1-60` entry's `1-52` sentence rewritten; `1-65`
  and `1-66` added.
- `docs/references/development/logs/buchar-1-52.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build, and
again with the rebuilt generator; only BUCHAR's lowering engine and package
changed. `bucle submit --language buchar --what all` promoted 66 indexed files,
of which those two changed. Guide rendered with `render_snippet_docs.py`;
`runtime_abi_baseline.json` re-recorded with `harvest_runtime_abi.py
--write-baseline` after `--check-baseline` showed exactly the two new symbols.
`out/docs/phase_index.md`.

## Validated

- Before, on Stable at `-O 0` and `-O 2`: the reproduction printed
  `-9223372036854775808` and `-4611686018427387904`; `%`, `<`, `>`, `float()`
  and `str()` were wrong the same way; `uint32` was right.
- After, on Dev and Stable: the reproduction prints `9223372036854775808` and
  `4611686018427387904`. `t1222`'s output was checked line by line against
  values computed independently of the compiler, and is identical at `-O 0`
  and `-O 2`; `--heaptrc` balances.
- PASCALLI is unchanged: the mixed `byte`/`longword`/`integer` probe prints
  `0 1 2 -1 0` before and after, and its goldens - including the deep BIR and
  LLVM ones - pass untouched.
- New cases: golden updates passed their parity gate.
- Dev, `--strategy parity`: BUCHAR compile 1307, BUCHAR frontend 201, PASCALLI
  compile 264, PASCALLI frontend 79, BUBAS compile 145, BUBAS frontend 30 - all
  passed, 0 failed.
- Stable rebuilt from the submitted tree: BUCHAR compile parity 1307; BUCHAR
  frontend 201, PASCALLI compile 264, PASCALLI frontend 79, BUBAS compile 145,
  BUBAS frontend 30 hardcoded - all passed, 0 failed.
- Dev and Stable builds without warnings. `test.py idempotence` for all three
  languages: OK. `check_runtime_abi.py` (546 described symbols agree with the
  542-symbol baseline), `check_runtime_fragments.py`,
  `check_vocabulary_agreement.py`, `check_runtime_ownership.py`,
  `validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- **`min` and `max`** still compare signed and type their result `int`, so
  `max(2^63, 2^62)` is `2^62`. Not in DG-1-52-A's list; recorded as `1-66`.
- **An integer compared with a `float`** fails IR verification for every integer
  kind, `int` included. The unsigned operand is now converted with `uitofp`
  first, but the comparison still reaches `icmp`. Recorded as `1-65`.
- **Literals.** A `uint64` at or above 2^63 still has no literal (DG-1-52-D),
  and sema's constant folding still holds `uint64` values in a signed `long
  long`. No case found where a folded value reaches output differently, but no
  case was written for it either.
- **The legacy single-argument print path** (no `PrintNoEol` key) does not
  consult the setting. No language sets the flag and uses that path.
- **Conversions from `float` to `uint64`** (`uint64(1e19)`) still use `fptosi`;
  outside DG-1-52-A.
- **Class overlap.** The plan had `1-57` (class K) merging before this phase
  entered K. It has not, so `1-57` merges onto this phase's binary-op and print
  changes in core `lower_ops.cpp`; the `todo.md` note now says so.
- Case numbers `t1222` and `ai277` are free in both worktrees at the time of
  writing.
- Reproductions: `local/playground/buchar/1-52/`, `local/playground/pascalli/1-52/`
  (untracked).
