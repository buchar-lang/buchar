<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-3G - complex linear algebra

**Commit:** `e5469d8a` (2026-08-29)

BUCHAR linear algebra now joins Integer, Real, and Complex element domains and
passes a BUCHAR-local tag with each mixed-domain input. Complex kernels widen
on load and write directly to the fixed representation selected by the
semantic join, avoiding temporary ARC collections and a runtime-symbol
cross-product. Dense, strided-view, destination-writing, and CSR paths share
that contract.

The resolved DG-1-3-D algebra is now executable and permanent documentation:
`dot(a, b)` and rank-1 `a * b` conjugate the left operand; `norm` returns the
corresponding real 2-norm; outer products remain bilinear; `transpose` remains
plain; and `adjoint` is the separate conjugate transpose for dense and sparse
matrices. Complex physical quantities and the unsupported reduction/map/factor
families remain located semantic errors. The float-monomorphic `linalg` module
explicitly declines complex arguments through its typed parameters.

Four compile cases cover dense mixed-domain contraction and multiplication,
Hermitian products, plain/conjugate transpose, robust non-finite norm behavior,
mixed CSR SpMV/addition/multiplication/scaling/division, sparse adjoint,
destination kernels, strided views, heap balance, allocation failure, fixed
result-domain rejection, unsupported operations, and stdlib rejection. The
three success cases carry semantic, BIR, LLVM, and stdout goldens.

- **Files changed:** generic builtin enumeration/package decoding for
  `adjoint`; BUCHAR semantic and Tier-C lowering hooks; the language-owned
  linalg runtime fragment, registration, ABI description, and harvested ABI
  baseline; BUCHAR standard-library comments and permanent contract/design,
  guide, status, and work-tracking documents; the existing `t930` diagnostic;
  and compile cases `t931`-`t934` with deep success and located-error goldens.
- **Generated files regenerated:** all three Dev language products were
  regenerated before the first Dev build; BUCHAR semantic package output was
  submitted to the Stable tree and scoped idempotence confirmed all 66 indexed
  BUCHAR products match; both release builds regenerated runtime ABI headers;
  the parity-gated harness generated stdout, semantic, BIR, LLVM,
  allocation-fault, and error goldens.
- **Validated:** Dev and Stable release configure/builds passed; final BUCHAR
  Dev compile parity passed 912/912; BUCHAR Stable compile parity passed the
  prior 908-case full suite and focused deep parity for `t930`-`t934`; the new
  success cases passed heap balance and the sparse case passed all 70 injected
  allocation failures; PASCALLI Dev compile parity passed 101/101 and BUBAS Dev
  compile parity passed 17/17; scoped BUCHAR regeneration idempotence and
  Dev/Stable generated equivalence passed; runtime-fragment validation passed
  all 47 externals and target/contract audits; both runtime ABI checkers agree
  with the refreshed 378-symbol baseline; manual Dev/Stable probes agreed
  across hardcoded/dynamic and optimization modes, including exact LLVM hashes;
  documentation validation and `git diff --check` passed.
- **Validation failures encountered:** initial fragment builds exposed and then
  fixed a const-qualified ABI mismatch and a tagged-loader name/arity mismatch.
  Early manual probes were rerun after correcting missing CLI syntax/output
  options. Documentation validation first reported the stale generated phase
  index and passed after regeneration. The final ABI harvest initially refused
  to guess between installed Dev and Stable trees, then passed with Dev selected
  explicitly. No product or parity failure remains.
- **Remaining risk:** no known implementation deviation remains. The phase
  branch predates the documentation-only DOCS/UPDATE-18 integration merge,
  which also regenerates `phase_index.md`; the maintainer must resolve that
  generated-file overlap and regenerate the index during normal integration.
