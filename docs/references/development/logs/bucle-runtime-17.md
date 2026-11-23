<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-17 - a program carries only the runtime it reaches

**Commit:** `2ea96882` (2026-11-23)

**Kind:** fix

A fragment linked for one symbol kept every inter-fragment symbol that its
dropped members called. `t1185_dynarray_loop_hoist_bir` calls no
transcendental, yet its `-O 2` `main.exe` defined nine `bucle_libm_*` entry
points and their LLVM libc helpers. PASCALLI `clocks` kept
`bucle_string_arc_from_bytes`, and BUBAS `t21_clocks` kept the adapter and the
whole string type descriptor. Behaviour was unaffected. The cost was code size
in every program. Each program now carries only the runtime its own code
reaches, in both compilation modes.

## Cause and change

- `releaseRuntimeFragmentLinkageExemption` released an inter-fragment symbol
  only when it had no use at all. A caller that is itself dead still counts as
  a use. Take a program that needs one `bucle_math_rt` symbol. It internalizes
  the members it did not ask for, and each of those still calls its
  `bucle_libm_*` entry point. Global DCE then removed the wrappers and kept the
  entry points, which were still external.
- The release now marks reachability the way global DCE does. Every externally
  visible global value is a root, except the exempt symbols themselves. Every
  global the mark reaches through instructions, initializers and constants is
  live. An exempt symbol the mark does not reach, and that the program did not
  declare, is internalized. Global DCE drops it with its callees.
- A reached symbol keeps external linkage, although internal would also be
  correct. The program runtime module is copied into each program module as
  `available_externally` bodies (`BUCLE/RUNTIME-14`). An internal body would be
  duplicated into every module that inlines its caller.

## Effect

`-O 2` executables, with the old code on the left:

| Case | Before | After | Removed |
| --- | ---: | ---: | --- |
| BUCHAR `t1185_dynarray_loop_hoist_bir` | 195,584 | 145,920 | nine `bucle_libm_*` |
| PASCALLI `clocks` | 89,088 | 88,064 | `bucle_string_arc_from_bytes` |
| BUBAS `t21_clocks` | 147,968 | 141,312 | the adapter, the string descriptor, `bucle_libm_pow` |

## Tests

- No case changed behaviour. In every suite, only `expected.ll` moved, and only
  in the cases predicted to move: 205 PASCALLI, 33 BUBAS and 27 BUCHAR. Each
  was re-recorded through the parity-gated `update --deep --force`. Every other
  golden came out byte-identical.
- Each re-recorded module was audited per function, with attribute, metadata
  and string numbering normalized:
  - **No function was added**, in any case.
  - **Removed:** only runtime. That covers the unreached `bucle_libm_*` entry
    points with their helpers and tables, and unreached ARC entry points
    (`bucle_arc_retain`, `_release`, `_alloc*`, `_refcount`,
    `_register_type`). It also covers the string adapters, and BUCHAR's
    unreached print and equality helpers.
  - **Changed:** three kinds, all explained.
    - Merged libm tables now resolve to `bucle_libm_rt`'s copy, because the
      copies of the `tan` and `log*` translation units left with their entry
      points.
    - `buchar_string_alloc` and `pascal_string_alloc` lost their dead callers,
      so each is now inlined into its one caller, `*_string_from_literal`. That
      caller is then not inlined into `main`, so `main` calls `from_literal`
      once where it called `string_alloc` once. That shows in 10 PASCALLI
      fixed-string cases and in BUCHAR `t761`. With the allocation out of
      view, one inlined reference-count access keeps the ARC definer's own
      `align 4`.
- Every remaining `bucle_libm_tan` definition is in a case whose source calls
  `tan`.
- The deep goldens pin the removals. `t1185`'s `expected.ll` defines no
  `bucle_libm_*`, and `clocks` and `t21_clocks` define no adapter.

## Validation

- Dev and Stable release builds: clean, with no warnings.
- Before the change, Stable passed all three compile suites under `--deep`:
  PASCALLI 379, BUBAS 152, BUCHAR 1914.
- After re-recording, `run <lang> compile --strategy parity --deep`, on Dev
  and on Stable: PASCALLI 379, BUBAS 152 and BUCHAR 1914 passed on each.
- `run <lang> frontend --strategy parity --build stable`: PASCALLI 93,
  BUBAS 33 and BUCHAR 210 passed.
- `test.py idempotence --build stable`: OK for all three languages.
- `test.py diagnose --build dev`: every suite, idempotence and Dev/Stable
  equivalence passed, except one PASCALLI compile failure. It did not recur in
  three later runs of the suite, one of them `--deep`, and it was not
  identified.
- Under `BUCLE_BUILD=dev`, these checkers all passed: `check_runtime_fragments`,
  `check_runtime_ownership`, `check_runtime_abi` (620 described symbols),
  `check_program_target`, `check_vocabulary_agreement` and
  `check_program_allocator`.
- `check_examples.py --build dev`: all 57 passed, with no result file changed.

## Left open

- Nothing in this phase.
