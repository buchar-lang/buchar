<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-23 - a machine-dependent result traced to UCRT `pow`

**Commit:** `b9d30d00` (2026-10-31)

The re-recordings `4fa35d05`, `c5228171` and `6792b023` alternated result
files of `pde/02` and `pde/09` between two machines. The cause is the C
runtime's `pow`, which the residual calls with the exponents 3 and 4 and which
rounds differently in `ucrtbase` 10.0.26100 and 10.0.19041. The executable is
the same on both machines; the answer depends on which `ucrtbase.dll` it finds.
The remedy chosen is that a program carries its own elementary functions, and
that work is `BUCLE/RUNTIME-15-LIBM`. This phase changed no code and
re-recorded no result.

## Measurement

- **The compute path.** The residual of both examples calls `bucle_math_pow`,
  which reaches CRT `pow` through the `bucle_rt_pow` door: `pow(u, 3.0)` for
  `pde/02`'s `b u^3` and its source term, `pow(·, 4.0)` in `pde/09`. The
  Jacobian multiplies (`u*u*3`); the solve is the `buchar_linalg_*` kernels,
  which sum sequentially, and hardware `sqrt`. Code generation is pinned to
  `x86-64-v3`, fragments build with `-ffp-contract=off`, and no lowering emits
  an LLVM math intrinsic. Neither example reaches `sin` or `cos`.
- **FMA3 dispatch is not the cause.** A probe that switches UCRT's
  `_set_FMA3_enable` moves `sin` and `cos` on about 1.2% of inputs, and `exp`,
  but never `pow` on 10.0.26100. Relinking both examples with the switch off
  changed none of their result files. On 10.0.19041 `pow` does move with the
  switch, so the older runtime has an FMA3 `pow` path and the newer one does
  not.
- **The examples are sensitive to `pow`'s last bit.** UCRT 10.0.26100's
  `pow(x, 3)` differs from the correctly rounded cube on 1060 of 2,000,000
  inputs. Relinked against a correctly rounded `pow`, `pde/02` reproduced its
  tracked results and `pde/09` changed 11 files; with `pow(x, 3)` replaced by
  `x*x*x`, they changed 11 and 19. A tighter solve would not help, because the
  difference starts in the residual.
- **Cross-machine.** The executables built on an Intel Core Ultra 5 238V
  (Windows 11 26300, `ucrtbase` 10.0.26100.9711) were run unchanged on an Intel
  i7-10700 (Windows 10 19045, `ucrtbase` 10.0.19041.7802), with the same
  configs, and every output was compared byte for byte. They rewrote 7 of
  `pde/02`'s 42 result files and 11 of `pde/09`'s 37, and `pde/02`'s files
  there were byte for byte the state `c5228171` carried; the console logs
  differed besides only in the path separators the run passed. A digest of
  each function over two million inputs, taken with and without FMA3 on each
  machine, agreed between the two runtimes for `sin`, `cos`, `exp`, `log` and
  `log10` and disagreed for every `pow` (exponent 3, exponent 4, and a general
  exponent).

## Decisions

Two gates went to the maintainer. On mechanism, four options were put: unroll
a real power with a known integer exponent into multiplications, own the
elementary functions, print only resolved digits, or compare result files with
a tolerance. The maintainer chose to own the functions, after the cross-machine
probe confirmed the cause. On source, LLVM libc compiled as a C++ fragment, a
C translation of it, and CORE-MATH were put; the maintainer chose LLVM libc at
`llvmorg-22.1.8`, because its licence is the runtime's and keeps
`NOTICE-COMPILED-PROGRAM.txt`'s promise that a compiled program owes nothing.
The maintainer also chose that a new BUCLE phase owns the implementation. The
reasoning is DG-7-23-A and DG-7-23-B in `docs/visions.md`.

## What changed

- `docs/visions.md`: a section *A program computes the same numbers on every
  machine*, holding DG-7-23-A and DG-7-23-B.
- `docs/references/phases/bucle-runtime-15-libm.md`: the specification of
  `BUCLE/RUNTIME-15-LIBM` - the seventeen transcendental doors, the vendored
  source, the C++ fragment, the compile-time folding sites, and an acceptance
  that includes the cross-machine method above for every example. Its
  objective inherits this phase's remaining task: re-record `pde/02` and
  `pde/09` on the new runtime and prove them byte-identical on both machines.
- `docs/todo.md`: the `BUCLE/RUNTIME-15-LIBM` entry, named as the active member
  of exclusion classes B, H, L and Q. It now owns re-recording `pde/02` and
  `pde/09` and proving them identical on both machines.
- `docs/languages/buchar/stdlib_module_tree.md`: the constraint that a tracked
  result prints only what the computation resolves no longer calls `sin` and
  `cos` a program's only outside numeric input. It names `pow`'s dependence on
  the `ucrtbase` build and the C runtime's tenure until `BUCLE/RUNTIME-15-LIBM`.

## Validation

- No build or harness ran: no source, case, golden or example result changed.
- The probes were C programs built with the configured toolchain and linked
  against the examples' own objects; each variant ran the examples' configs
  and was compared with the tracked results byte for byte.
- `generate_phase_index.py` rebuilt the index; `validate_agent_docs.py`,
  `sync_log_metadata.py --check` and `git diff --check` pass.

## Remaining risk

- `pde/02` and `pde/09` still change with the machine until
  `BUCLE/RUNTIME-15-LIBM` lands and re-records them. The two recording machines
  must not re-record either example before then.
- DG-7-22-A in `docs/languages/buchar/design_visions_and_plans.md` and the
  `BUCHAR/7-22` log still name `sin` and `cos` as the outside inputs that moved
  these examples; both are records of their time, and DG-7-23-A corrects them.
- LLVM libc's function status was read from the pinned tag's documentation.
  `BUCLE/RUNTIME-15-LIBM` must confirm it against the vendored sources.
