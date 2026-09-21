<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-18 - state what BIR is for after the ABI and runtime migrations

**Commit:** `420304e1` (2026-08-29)

`bir_overview.md` described BIR as a language-neutral form "suitable for LLVM
lowering", which reads as a portability layer. Two migrations have since shown
that it is not one: the move from an MSVC-ABI toolchain to a self-hosted
LLVM-MinGW target, and the move from IRBuilder-constructed runtime bodies to C
kernels compiled to bitcode. Neither touched `src/compiler/bir/` or
`include/bucle/compiler/bir/`, and the surviving `.bir` goldens are the same
result seen from the other side.

The revision replaces the role description with what the layer actually earns
its place by doing - parity substrate, language/core inspection point, runtime
dependency channel, pre-LLVM linkage policy, and independent verification - and
adds the two things it deliberately does not carry, platform ABI and runtime
bodies, with the reason each is structurally absent rather than merely omitted.
An honest inventory of unused surface is recorded so the model is not read as
more complete than it is.

Findings behind the claims, all verified against the tree rather than the
existing prose:

- No BIR pass is registered anywhere. `runOnBIR`, `addBIRByName`,
  `registerBirPassFactory`, and `makeBirPassByName` exist and the compile engine
  runs the pipeline, but the registry is empty; optimization runs in LLVM's
  `PassBuilder`.
- `Instr::dbg` is declared on every instruction and assigned nowhere.
- `bir::isAddressOnly` and `bir::needsDrop` have no callers; the live predicates
  are the `sem::` copies in `src/compiler/sem/helpers.cpp`.
- Across all 107 `expected.bir` goldens every function type is `void`, `i32`,
  `i64`, `f64`, or `ptr`, which is why no ABI classification arises.
- `bucle::bir::verify` defaults on and the fused CLI exposes no way to disable
  it, so the verifier is not the optional stage the previous page implied.

- **Files changed:** `docs/references/bir/bir_overview.md`.
- **Generated files regenerated:** `docs/references/development/phase_index.md`,
  which adds this phase and also refreshes the one pre-existing stale row that
  DOCS/UPDATE-17 left behind, clearing the standing DT7 finding.
- **Validated:** `python tests/docs/validate_agent_docs.py` and
  `git diff --check` pass. Every factual claim was checked against the tree:
  golden counts by language, the forty-five `bir::Op` enumerators, the empty BIR
  pass registry, the uncalled type predicates, the absent `dbg` assignments, the
  function types appearing in goldens, and the `verify_bir` default. Git history
  for the BIR core and headers confirms neither migration touched them. No build
  or test run was required for a documentation-only revision.
- **Remaining risk:** none for this page. Two adjacent inaccuracies were found
  and deliberately left outside this phase's scope: `bir/readme.md` still calls
  `bucle::bir::verify` a "permissive implementation" although it now performs
  seventeen structural checks, and `bir_module_model.md` shows a
  `bir::Module` definition predating `exportedGlobals` and `globals`. Both belong
  to a survey of the whole `docs/references/bir/` tree, not to a single-page
  revision.
  
