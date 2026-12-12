<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-3D - complex builtins and principal-value runtime

**Commit:** `0075cb2c` (2026-08-28)

BUCHAR now exposes `real`, `imag`, `conj`, `arg`, `abs`, `abs2`, and scalar
`norm` for complex values, together with principal-value `sqrt`, `exp`, `ln`,
`sin`, `cos`, `tan`, and `str`. The resolved DG-1-3-C contract is uniform:
`norm(z) == abs(z)`, while `abs2(z)` alone returns the squared magnitude.
Existing real and collection overloads retain their prior meanings.

Five language-neutral builtin identities carry component, conjugation,
argument, and magnitude-squared intent through the semantic package. BUCHAR's
semantic hook validates the complex overloads and supplies their
domain-dependent return types; the linalg `norm` hook yields complex scalar
calls to it so one invalid call produces one source-located diagnostic. Both
generated-hardcoded and dynamic lowering use the existing BUCHAR Tier-C opcode
and route complex-valued results through out-pointer runtime ABIs, so no complex
aggregate reaches generic BIR arithmetic.

The numeric bodies live in `buchar_complex_rt.c`, behind the shared
`bucle_rt_*` platform doors. `arg` is based on `atan2`, magnitude on `hypot`,
and `sqrt` and `ln` implement their principal branches while retaining signed
zero, infinity, and NaN behaviour where the platform operations do. Complex
string conversion lives with the BUCHAR string fragment because that fragment
owns allocation of the ARC string result. Thirteen ABI entries describe the
new runtime surface, and the fragment and harvested-runtime audits cover it.

Eight compile cases, `t915` through `t922`, cover components and the approved
`abs2`/`norm` identities, elementary values and deep artifacts, ARC-balanced
string conversion, signed-zero branch cuts, extreme finite/infinite/NaN input,
semantic errors, preservation of real overloads, and nonconstant runtime
arguments in both compilation modes.

- **Files changed:** BUCHAR phase/design/AI-guide and work-tracking documents;
  neutral semantic builtin declarations and tables; BUCHAR semantic JSON and
  hook, lowering dispatch, runtime registration, complex/string C fragments and
  ABI description; shared runtime platform doors; runtime fragment/ABI audits;
  and BUCHAR compile cases `t915`-`t922` with their goldens.
- **Generated files regenerated:** all three Dev language products were
  regenerated before the first Dev build; BUCHAR generation was idempotent and
  submitted the indexed `languages/buchar/sem/src/package.cpp`; runtime ABI
  headers/embedded fragments were regenerated in both build trees; the
  358-symbol runtime ABI baseline was re-harvested.
- **Validated:** Dev configure/build and Stable configure/build passed; BUCHAR
  compile parity 900/900 and frontend parity 2/2 passed; PASCALLI behavioral
  compile parity 101/101 and frontend parity 36/36 passed; BUBAS compile parity
  17/17 and frontend parity 15/15 passed; all eight new cases passed Dev and
  Stable parity (including heap balance for `t917`); BUCHAR generation
  idempotence passed; runtime fragment audit passed with 47/47 externals; the
  harvested ABI audit passed for 360 described symbols across 741 modules and
  the checked-in ABI audit passed against the 358-symbol baseline; the complete
  aggregate harness diagnostic (all language suites plus regeneration
  idempotence and Dev/Stable equivalence) passed.
- **Validation failures encountered:** the first focused run exposed two test
  source-literal mistakes (`-0.` and `1e200`) and a duplicate `norm` diagnostic;
  all three were corrected and rerun. The first fragment-audit invocation
  omitted `BUCLE_BUILD` while both trees existed; its Dev-selected rerun passed.
  PASCALLI `--deep` reported 97 stale LLVM-golden mismatches (MSVC-era expected
  triple/runtime IR versus the current LLVM-MinGW output); the complete
  non-deep hardcoded/dynamic behavioral suite passed. One Stable selection used
  abbreviated exact case names and selected no cases; the corrected eight-case
  command passed.
- **Remaining risk:** exact last-bit and exceptional-value results remain those
  of the target platform's libm, as the approved contract permits. The unrelated
  PASCALLI deep LLVM goldens remain stale. There is no deviation from the 1-3D
  specification; aggregate and collection support remains in 1-3E onward.
