<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-3E - complex aggregates and value collections

**Commit:** `fb923022` (2026-08-28)

Complex values now cross every typed store boundary used by record fields,
tuple elements, and static-array literal leaves. The common BUCHAR helper keeps
the existing ARC copy-in discipline and then performs integer/real-to-complex
widening before the destination store, preventing a scalar `f64` write from
leaving the imaginary half of an inline complex value uninitialized. Record
equality admits complex fields and compares their real and imaginary
components, including through nested comparable records.

Three compile cases cover record defaults, constructor arguments, copies, and
recursive equality; tuple widening, copying, returns, nesting, and unpacking;
and global/local static arrays, independent copies, multidimensional and nested
inline arrays, record defaults, zero construction, and iteration. The static
array case carries semantic, BIR, and LLVM goldens. The phase specification now
reflects the recursive inline-array contract established by BUCHAR/5-27, and
the offline AI guide documents complex values in records, tuples, and fixed
arrays.

- **Files changed:** BUCHAR lowering and semantic hooks; the BUCHAR AI guide
  and phase/work-tracking documents; and compile cases `t923`-`t925` with
  stdout plus deep static-array goldens.
- **Generated files regenerated:** all three Dev language products were
  regenerated before the Dev build; BUCHAR regeneration was idempotent and its
  66 indexed products matched the Stable tree. No generated language source
  changed. Test goldens were generated through the parity-gated harness.
- **Validated:** Dev and Stable release builds passed; focused Dev and Stable
  parity passed for `t923`-`t925`, including semantic/BIR/LLVM comparison for
  `t925`; focused Dev parity passed for the record-equality, static-array-copy,
  recursive-inline-array, and tuple-aggregate regressions; complete BUCHAR Dev
  compile parity passed 903/903; the aggregate Dev diagnostic passed all six
  language frontend/compile suites plus idempotence and Dev/Stable equivalence
  for all three languages.
- **Validation failures encountered:** the first `t923` draft passed a named
  record variable into a nested record constructor and exposed a pre-existing
  BIR verifier failure (`memcpy/memmove source must be a pointer`). That
  unrelated aggregate-rvalue shape is outside 1-3E; the case was narrowed to
  fresh nested constructors and both modes then passed.
- **Remaining risk:** named inline-record variables used as record-constructor
  arguments retain the pre-existing verifier defect above. No complex-specific
  aggregate or value-collection risk is known, and there is no deviation from
  the 1-3E specification; ARC-pointer collections remain in 1-3F.
