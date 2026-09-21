<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR 5-16 — mixed string↔numeric concatenation

**Commit:** (pending, 2026-07-14)

`<string-like> + <numeric>` (and `<numeric> + <string-like>`) no longer leaks an ill-typed
construct to LLVM IR. Previously `line + tab[i, j]` (int operand) passed sem with a silent
`error` result type and lowered to `buchar_string_concat(ptr, i64)` — caught only by the IR
verifier (`IR verification failed`), an SG1 violation. Now the mixed form types as `string`
and the numeric operand is auto-stringified before concatenation, uniformly for **ARC
`string` and fixed `string[N]`** operands, so `experimento_mortale/main13.bu` compiles and
runs byte-identically in both pipelines. Tests t346 (`t346_string_num_concat`, ARC) and t347
(`t347_fixed_string_num_concat`, fixed).

**DG-5-O resolved: option (a) auto-stringify** (over strict `str(...)` reject) — matches the
main13 "this should work" intent.

**Sem typing lives in the existing `hook_buchar_string_binary_op`, not the operator table.**
The operator-typing table's `string` category matches only the ARC kind by *type name*
(`type_matches_name`: a fixed type is named `string[16]`, so it fails a `"string"` match), so
table rows cannot express "string-like". The hook already owns BUCHAR string-operator typing
for *both* representations via `helpers::isStringLike`; it now also types `+` when exactly one
operand is string-like and the other numeric (`Integer`/`Real`) → `string`, placed before the
both-operands-string check. (An earlier attempt using two `binaryOperatorTyping` rows +
value-replacement in the Tier-C wrapper was abandoned precisely because it did not cover fixed
strings.)

**Changes.**
- `languages/buchar/sem/src/json_hooks.cpp` (`hook_buchar_string_binary_op`): mixed
  string-like/numeric `+` → `string` (via `isStringLike` + a numeric check). Hand-written hook
  body compiled into both pipelines (registered), so no regen needed for the logic itself.
- `languages/buchar/sem/buchar_sem.json`: unchanged in the end (the two experimental rows were
  reverted); `passes.cpp`/`package.cpp` regenerated to a no-op-equivalent state via
  `bucle gen` + `submit --what sem`.
- `src/compiler/lowering/ops/lower_ops.cpp` + `include/…/lower_ops.hpp` (core, **Tier B**):
  `impl_emit_binary_op` gains defaulted `intToStrFn` / `floatToStrFn` params. In the string
  region, when the result is `string`, `+`, and exactly one operand is numeric, it stringifies
  that operand to an ARC string with the supplied cast helper, then concatenates through the
  representation-neutral **view-concat** path (`make_string_view` handles ARC and fixed
  uniformly — the stringified numeric views as ARC via the node's result type; the string
  operand keeps its own representation). Placed before the string-string and ARC-fallback concat
  branches. PASCALLI/interpreter/emitter callers are unaffected (trailing defaults).
- `languages/buchar/lowering/src/lower_ops.cpp` (`impl_buchar_lower_binary_op`): passes the
  BUCHAR str() cast helper names `buchar_cast_i64_to_str` / `buchar_cast_f64_to_str` (the same
  ones the print/`str(...)` path materialises) to the core op. No new op, no `buchar_lower.json`
  change; parity is automatic (wrapper is one compiled function used by both pipelines). The
  stringified temporary has the same borrowed lifetime as any inner `a + b` concat temporary
  (the view-concat helper borrows its operands, does not consume).

**Validated.** `run_compile.py` full suite OK (330 cases, dynamic == hardcoded, incl. t346 ARC
+ t347 fixed), `check_regen_idempotence.py` OK (idempotent + dev/stable equivalent), main13
origin repro runs.

**Follow-up (same session): `buchar_string_alloc` materialization ordering.** Surfaced while
verifying fixed strings: `string[N] + string[N]` (and any program that produces ARC strings
*only* through the view helpers — no ARC literal / ARC concat) failed at link with
`undefined symbol: buchar_string_alloc`. Root cause was a materialization-order bug in
`languages/buchar/lowering/src/buchar_runtime.cpp` `materializeBucharRuntime`, independent of
5-16: the runtime uses a materialise-if-declared pattern, and `buchar_string_alloc`'s body was
filled (`defineBucharStringAllocBodyIfNeeded`) *before* `defineBucharStringViewConcatBodyIfNeeded`
ran — but `buchar_string_view_concat` is itself an ARC-string producer that declares
`buchar_string_alloc` inside its body. When it was the *only* producer present, alloc was
declared too late to be filled and left as a bare declaration. ARC/numeric programs happened to
work because `from_literal`/`concat`/`cast_*_to_str` declare alloc earlier. Fix: fill the
alloc → init → destructor chain **after** every ARC-string producer (from_literal, ARC concat,
and the view-concat/copy/etc. helpers), matching the fixpoint intent already used for the
collection runtime. Regression test t348 (`t348_fixed_string_concat`). Runtime-only, hand-written
source — no regen.
