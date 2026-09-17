# Phase Index

Generated file - do not edit by hand. Regenerate with:

```powershell
python tests/docs/generate_phase_index.py
```

One row per completed phase, newest first within each codebase part.
The source is the commit subject, so this index cannot drift from the
work it names. Phase branches follow `<agent>/<part>/<code>` and are
retired after promotion, so the code, not the branch, is the durable
identifier.

Use `Codes in use` to choose the next code for a part. Full narrative
for any phase is in `docs/done.md` under the same code; open work is in
`docs/todo.md`.

## BUCLE

Codes in use:

`ABI-1`, `B0-1`, `B0-2`, `B0-3`, `B0-4`, `B0-5`, `B2-1`, `B2-2`, `B2-3`,
`B2-4`, `B2-5`, `B2-6`, `B3-1`, `B3-2`, `B3-3`, `B3-4`, `B3-5`, `B3-6/DOCS`,
`CALLBIND-1`, `CMDLN-ARGS-1`, `DYNLOAD-1`, `FS-1`, `FS-2`, `FS-3`, `FS-4`,
`FS-6`, `FS-7`, `FS-9`, `GR-0`, `GR-1`, `GR-2`, `GR-3`, `GR-6`, `GR-7`,
`GR-8`, `GR-9`, `GR-10`, `GRAPHICS-1`, `HARN-3`, `HARN-4`, `HARN-5`,
`HARN-6`, `HARN-7`, `HARN-8`, `HARN-9`, `HARN-10`, `HARN-11`, `HARN-11B`,
`HARN-12`, `HARN-12B`, `MODPATH-1`, `OPT-1`, `RUNTIME-0`, `RUNTIME-1`,
`RUNTIME-2`, `RUNTIME-3A`, `RUNTIME-3B`, `RUNTIME-4`, `RUNTIME-5`,
`RUNTIME-6`, `RUNTIME-7A`, `RUNTIME-7B`, `RUNTIME-7C`, `RUNTIME-7D`,
`RUNTIME-7E`, `RUNTIME-7F`, `RUNTIME-7G`, `RUNTIME-7H`, `RUNTIME-7I`,
`RUNTIME-7J`, `RUNTIME-7K`, `RUNTIME-8`, `RUNTIME-9`, `RUNTIME-10`,
`RUNTIME-11`, `RUNTIME-13`, `RUNTIME-14`, `RUNTIME-14B`, `SYNERR-0`,
`SYNERR-1`, `SYNERR-1b`, `SYNERR-2`, `SYNERR-3`, `SYNERR-4b`, `SYNERR-4c`,
`SYNERR-5+4`, `CORE`, `DEEP-GOLDENS`, `DOCS`, `GEN`, `HEAPTRC-A`,
`HEAPTRC-B`, `INFRA`, `JIT-HEAP-PARALLEL`, `PASCALLI`, `SYNERR-T`,
`TOOLCHAIN`, `TOOLCHAIN+`

| Code | Date | Commit | Summary |
| --- | --- | --- | --- |
| `GRAPHICS-1` | 2026-09-17 | `c5fe7880` | add brand assets, icon generation, and VS Code packaging - Added coordinated BUCHAR and… |
| `CMDLN-ARGS-1` | 2026-09-15 | `8ab9d657` | expose program command-line arguments - Added the shared `bucle_args_rt` runtime fragme… |
| `RUNTIME-14B` | 2026-09-15 | `7ceb653b` | expose LTO on the language-specific CLIs - Added `--lto[=thin\|full]` to `buchar`, `pas… |
| `RUNTIME-14` | 2026-09-15 | `473118f7` | inline runtime bodies by default and add optional LTO - Restored optimizer visibility i… |
| `TOOLCHAIN+` | 2026-09-13 | `c2ef940a` | add release gates and fix clean-machine deployment defects - Added two corpus-wide rele… |
| `MODPATH-1` | 2026-09-12 | `fb23ee6d` | add ordered module search roots and `-I`/`--module-path` - Added ordered module search… |
| `CALLBIND-1` | 2026-09-12 | `3cce09e4` | predeclare subprograms before lowering bodies - Resolved DG-CALLBIND-A in favor of forw… |
| `RUNTIME-13` | 2026-09-08 | `3bf0cca6` | audit runtime vocabulary agreement - Added `check_vocabulary_agreement.py` to verify fi… |
| `HARN-12B` | 2026-09-06 | `a4cdb4e0` | cache imported unit objects without stale results - Added `bucle compile --unit-cache-d… |
| `JIT-HEAP-PARALLEL` | 2026-09-05 | `f2e27dfd` | stabilize JIT heap probes under parallel load - Fixed misleading `heap balance was not… |
| `HARN-12` | 2026-09-05 | `8cc63222` | compile allocation-fault sweeps once - Split allocation-fault instrumentation into comp… |
| `RUNTIME-11` | 2026-09-05 | `8b50544b` | pin JIT C-runtime resolution to UCRT - Fixed `bucle run` resolving C-runtime symbols fr… |
| `RUNTIME-10` | 2026-09-04 | `19841b18` | runtime clock support - Added a new `bucle_time_rt` runtime fragment with three distinc… |
| `HARN-11B` | 2026-09-04 | `13eb4d6b` | stabilize progress-line field order - Reordered the opt-in progress line so fixed-width… |
| `HARN-11` | 2026-09-04 | `185a2f8f` | opt-in harness progress reporting - Added `--show-progress` to `run`, `update`, `diagno… |
| `HARN-10` | 2026-09-03 | `a3c56c8e` | prevent vacuous heap-balance passes - Added an unconditional `HEAPTRC-CENSUS: allocs=..… |
| `DYNLOAD-1` | 2026-09-03 | `1638552b` | add target-platform runtime library loading - Added a language-neutral runtime loader f… |
| `ABI-1` | 2026-09-03 | `99341bd4` | correct runtime `state` classifications for BUD walk callbacks - Fixed the ten `bucle_b… |
| `DEEP-GOLDENS` | 2026-09-02 | `4f468d21` | re-record deep goldens for LLVM-MinGW - Re-recorded the active deep-golden inventory un… |
| `RUNTIME-9` | 2026-08-28 | `48347d14` | close aggregate ARC ownership holes and make witness names structural - Fixed the two H… |
| `RUNTIME-8` | 2026-08-27 | `8d12a0d4` | make allocation failure diagnostic instead of crashing - Added checked allocation doors… |
| `HARN-9` | 2026-08-27 | `0def7e34` | detect ARC over-release under heap-balance testing - Corrected the original diagnosis:… |
| `HARN-7` | 2026-08-27 | `7a6e37e5` | allocation fault injection and failure-path regression coverage - Added `--fault-alloc… |
| `HARN-8` | 2026-08-27 | `04c0b2f6` | deterministic harness binary selection across Dev and Stable builds - Replaced eight du… |
| `HARN-5` | 2026-08-25 | `f66f6a37` | add heap-balance regression testing - Added an opt-in `expect_heap_balance` marker that… |
| `HARN-4` | 2026-08-25 | `db277b05` | restore harness and JIT after LLVM-MinGW ABI migration - Updated all harness and utilit… |
| `GR-10` | 2026-08-24 | `1c997739` | deterministic generator output across host toolchains - Fixed generator output that cha… |
| `TOOLCHAIN` | 2026-08-24 | `94eec847` | explicit MinGW-UCRT target, private sysroot, and link-path hygiene - Landed T1-T3 of th… |
| `HARN-6` | 2026-08-24 | `88a6d05d` | a golden may not name the directory it was recorded in |
| `RUNTIME-7K` | 2026-08-23 | `aa2057c5` | add the elementwise map kernel family - Resolved DG-RT-K with fifteen `<fn>_into(v, ref… |
| `RUNTIME-7J` | 2026-08-23 | `2806302f` | define the arithmetic and floating-point contract - Added complementary integer zero-di… |
| `RUNTIME-7I` | 2026-08-23 | `1153f5a0` | move elementary functions into one shared runtime fragment - Added shared `bucle_math_r… |
| `RUNTIME-7H` | 2026-08-23 | `75135f58` | establish the SIMD baseline for numerical fragments - Extended `bucle_add_runtime_fragm… |
| `RUNTIME-7G` | 2026-08-23 | `409e9a65` | fused updates, reductions, and O(1) ARC handle swap - Added `axpby_into(x, s, y, ref d)… |
| `RUNTIME-7F` | 2026-08-22 | `1ccec8cd` | strided kernels and rank-1 view operands - Added element strides to every rank-1 linear… |
| `RUNTIME-7E` | 2026-08-22 | `aa0d7e89` | define kernel workspace ownership and handover - Added `bucle_rt_workspace.h` as the ex… |
| `RUNTIME-7D` | 2026-08-22 | `b335ba25` | enforce the non-finite numerical contract - Fixed a compound solver failure where reuse… |
| `RUNTIME-7C` | 2026-08-21 | `fac16e17` | kernel status channel and reporting policy - Added `bucle_rt_status { category, positio… |
| `RUNTIME-7B` | 2026-08-21 | `e07e8a56` | enforce the linear-algebra extent contract - Added runtime extent checks at the BUCHAR… |
| `RUNTIME-7A` | 2026-08-21 | `774dddb1` | typed and alias-classified kernel pointers - Extended the runtime ABI schema with typed… |
| `RUNTIME-6` | 2026-08-20 | `274de894` | migrate BUCHAR collections to C runtime fragments - Converted 89 BUCHAR collection-runt… |
| `RUNTIME-5` | 2026-08-20 | `ffef4b24` | migrate BUCHAR scalar, string, and complex runtime to C fragments - Converted 42 BUCHAR… |
| `RUNTIME-4` | 2026-08-20 | `423d6554` | move shared string substrate into BUCLE - Centralized the shared string layouts in BUCL… |
| `RUNTIME-3B` | 2026-08-20 | `2f02d021` | complete BUBAS runtime conversion to C fragments - Converted all 21 BUBAS runtime symbo… |
| `RUNTIME-3A` | 2026-08-20 | `bcbd82c6` | convert the PASCALLI runtime to C fragments - Converted all 25 PASCALLI IRBuilder-defin… |
| `RUNTIME-2` | 2026-08-19 | `761f64d0` | generalized embedded runtime fragments - Added a generic runtime-fragment mechanism: C1… |
| `RUNTIME-1` | 2026-08-19 | `9f50ae56` | one runtime module per program - Replaced per-module runtime ownership with one program… |
| `RUNTIME-0` | 2026-08-19 | `161a144f` | runtime ABI inventory, generation, and audit foundation - Established the first BUCLE/R… |
| `OPT-1` | 2026-08-07 | `0eece1f8` | middle-end pass pipeline and a purity channel - OptLevel now selects a default<On> Pass… |
| `HARN-3` | 2026-08-01 | `801eda2d` | unified parallel test harness with campaign and diagnostics support - Replaced the sepa… |
| `HEAPTRC-B` | 2026-07-27 | `3a745a5d` | Heap-balance check & tracing each leak to its source site (diagnostic regime) - Files c… |
| `HEAPTRC-A` | 2026-07-27 | `dea3cd82` | heap-balance leak check (--heaptrc, -gh analogue) - Tier A of the HEAPTRC diagnostic re… |
| `FS-9` | 2026-06-23 | `5f126b61` | complete fixed-string validation suite (t236–t238) + docs cleanup |
| `FS-6` | 2026-06-23 | `41a96caf` | fixed strings in records/arrays/globals + bulk copy + frame limit. Inline fixed strings… |
| `FS-7` | 2026-06-22 | `b32eaa14` | fixed-string function ABI (borrow immutability, sret return, recursion) + print(fixed)… |
| `SYNERR-T` | 2026-06-21 | `b2b1f66a` | exhaustive syntax-error test suite (cut/recover/predict/predict!) Golden-validated demo… |
| `SYNERR-4c` | 2026-06-20 | `970c527d` | predictive dispatch rollout to PASCALLI and BUBAS - Grammar-only rollout of the SYNERR-… |
| `SYNERR-4b` | 2026-06-20 | `ce78a2b0` | commit-after-predict + surfaced "expected one of" - Completes the predictive-dispatch e… |
| `SYNERR-5+4` | 2026-06-20 | `75a40f6a` | cut rollout to PASCALLI/BUBAS + predictive (FIRST-set) dispatch SYNERR-5 - cut rollout… |
| `SYNERR-3` | 2026-06-20 | `412205cf` | Parser panic-mode recovery engine (recover sync sets) - PEG-style `recover` boundary in… |
| `FS-4` | 2026-06-20 | `2bc213ad` | Implemented Shared fixed-string lowering |
| `FS-3` | 2026-06-19 | `a8d77c9d` | Implemented BUCHAR frontend and semantic contract for fixed strings |
| `FS-2` | 2026-06-19 | `6623c9c0` | Add inline BIR aggregates and bulk memory operations |
| `FS-1` | 2026-06-19 | `c065095e` | Add generic fixed-string semantic model |
| `SYNERR-1b` | 2026-06-18 | `980c4e5d` | Commit of stable files developed under BUCLE/SYNERR-1 |
| `SYNERR-1` | 2026-06-18 | `6b47ca9a` | Optional ';' separator; block-closer changed '.' -> '::' |
| `SYNERR-2` | 2026-06-18 | `eff61475` | Parser cut/commit engine for localized syntax errors - PEG-style `cut` (commit) in the… |
| `SYNERR-0` | 2026-06-18 | `7426c25b` | Decision gates resolved in the SYNERR roadmap. No code changed |
| `CORE` | 2026-06-15 | `52faaaae` | Align dynamic parser error recovery with hardcoded parser. Two fixes in code_parser.cpp… |
| `DOCS` | 2026-06-09 | `14a98ee3` | The file 'docs/to-do.md' has been renamed to 'docs\todo.md', and the documentation link… |
| `INFRA` | 2026-06-02 | `4918063d` | Lowering error propagation and positioned diagnostics |
| `GR-9` | 2026-06-02 | `ac5d78ee` | Full factory-reset validation and documentation |
| `GR-8` | 2026-06-02 | `84b9e733` | Migrate BUCHAR |
| `GR-7` | 2026-06-02 | `5e107070` | Migrate BUBAS |
| `GR-6` | 2026-06-01 | `d6315d3e` | Migrate PASCALLI |
| `GR-3` | 2026-06-01 | `5897eb3f` | bootstrap scaffolds are now fully separated from ordinary regeneration |
| `GR-2` | 2026-06-01 | `7c5a4a4e` | hardened indexed submit |
| `GR-1` | 2026-06-01 | `84693a50` | exact generated-output inventory |
| `GR-0` | 2026-06-01 | `448c44ab` | Baseline and regression harness |
| `—` | 2026-05-27 | `df85e876` | Infrastructure vs. languages separation and sharing implementation plan |
| `B3-6/DOCS` | 2026-05-19 | `c3d67b7c` | submit tools, end-to-end validation, compact B3 |
| `B3-5` | 2026-05-19 | `aa401b1e` | compile command templates (all 10 tools templates now wired) |
| `B3-4` | 2026-05-19 | `b3a9ee21` | lex and parse command templates |
| `B3-3` | 2026-05-19 | `ae17e242` | tools infrastructure templates (main, args, registry) |
| `B3-2` | 2026-05-19 | `2d947579` | emit_tools.cpp full dispatch structure (10 banner-only stubs) |
| `B3-1` | 2026-05-19 | `f5cbfade` | bucle gen tools wiring + manifest tools section |
| `B2-6` | 2026-05-19 | `208cfe25` | submit safety split + B2 complete |
| `B2-5` | 2026-05-19 | `97359893` | lowering infrastructure header stub templates (six headers) |
| `B2-4` | 2026-05-19 | `edc99990` | lowering registrar boilerplate templates (dynamic_lowerer / lower_hooks) |
| `B2-3` | 2026-05-19 | `f483176c` | sem hooks scaffold templates (json_hooks.hpp / json_hooks.cpp stubs) |
| `B2-2` | 2026-05-19 | `0dc3c544` | scaffold interface headers + cmake/manifest corrections |
| `B2-1` | 2026-05-19 | `3d87df01` | B2 scope correction + scaffold manifest wiring |
| `PASCALLI` | 2026-05-18 | `0cb5e37a` | Preparation of staging L9 |
| `B0-5` | 2026-05-17 | `68d87fd0` | ARC framework validation |
| `B0-4` | 2026-05-17 | `058298c5` | ARC runtime materialization - Add seven LLVM-materialized ARC functions to llvm_runtime… |
| `B0-3` | 2026-05-17 | `9ad945fd` | ARC BIR → LLVM lowering Lower Op::ArcRetain and Op::ArcRelease in bir_to_llvm.cpp. Each… |
| `B0-2` | 2026-05-17 | `1bbe108e` | ARC BIR ops (ArcRetain, ArcRelease) Add Op::ArcRetain and Op::ArcRelease to the Op enum… |
| `B0-1` | 2026-05-17 | `cf1cb4e0` | ARC framework API header - Add include/bucle/runtime/arc.hpp: BucleArcHeader (16 bytes)… |
| `GEN` | 2026-05-10 | `a69c1baf` | Move scaffold bodies to editable .tpl files; document template mechanism (F-5 Part 2) |

## BUCHAR

Codes in use:

`0`, `1`, `1-1`, `1-2`, `1-3A`, `1-3B`, `1-3C`, `1-3D`, `1-3E`, `1-3F`,
`1-3G`, `1-4`, `1-4B follow-up`, `1-5`, `1-6`, `1-7`, `1-8`, `1-10`, `1-11`,
`1-11R1`, `1-12`, `1-13`, `1-14`, `1-15`, `1-16`, `1-17`, `1-18A`, `1-18B`,
`1-18C`, `1-18D`, `1-18E`, `1-18F`, `1-18Z`, `1-19`, `1-20`, `1-21`, `1-22`,
`1-23`, `1-24`, `1-25`, `1-26`, `1-28`, `1-29`, `1-30`, `1-31`, `1-33`,
`1-34`, `1-35`, `1-36`, `1-37`, `1a`, `1b`, `1c`, `1d`, `1e`, `2`, `2a`,
`3-0`, `3-1`, `3-2A`, `3-2B`, `3-2C`, `3-2D`, `3-2E`, `3-2E1 follow-up`,
`3-2F`, `3-2G`, `3-2H`, `3-2I`, `3-2J`, `3-2K`, `3-2L`, `3-2M`, `3-2N`,
`3-2O`, `3-2P`, `3-2R`, `3-2S`, `3-2T`, `3-2U`, `3-2V(a)`, `3-2V(c)`, `3-2W`,
`3-2X`, `3-2Z`, `3-2Z1`, `3-3`, `3-4`, `3-5`, `3-6`, `3-6A`, `3-6B`, `3-7`,
`3-8`, `3-9`, `3-10`, `3-11`, `3-12`, `5-1`, `5-1b`, `5-2`, `5-3a`, `5-3b`,
`5-4`, `5-5`, `5-6`, `5-7`, `5-7B`, `5-8`, `5-8a`, `5-8b`, `5-11a`,
`5-11b-S0-1a`, `5-11b-S1b1`, `5-11b-S2`, `5-11b-S3`, `5-11b-S4`,
`5-11c G1+G1b`, `5-11c G7+G3`, `5-11c-G1a`, `5-11D`, `5-11E`, `5-12`,
`5-12/STATARRAYCALLFIX`, `5-12B`, `5-12B/ARC-RESIDUALS`, `5-12B/Slice-B`,
`5-12B/Slice-C`, `5-14`, `5-15`, `5-16`, `5-17A`, `5-17B`, `5-17C`, `5-18`,
`5-19`, `5-20`, `5-22/A`, `5-22/B`, `5-22/C`, `5-22/D`, `5-22/E`, `5-22/F`,
`5-23`, `5-24`, `5-25`, `5-26`, `5-27`, `5-28`, `5-29`, `7-1`, `7-2`, `7-2A`,
`7-2B`, `7-2B2`, `7-2C`, `7-2C2`, `7-2D`, `7-2E`, `7-2E2`, `7-2E3`, `7-2F`,
`7-3`, `7-4`, `7-5`, `7-6`, `7-7`, `7-8`, `7-9`, `7-10`, `8-1`, `9-1`,
`BENCHMARK-LINSOLVE1`, `BENCHMARK-LINSOLVE2`, `DIM1 + DIM2`, `DIM4`,
`DIM5-7`, `DYNARRAYVALUEINIT-B2`, `DYNARRAYVALUEINIT-B3`,
`DYNARRAYVALUEINIT-B3b-(2)`, `DYNARRAYVALUEINIT-B3b-A1+2`,
`DYNARRAYVALUEINIT-B3b-A3`, `DYNARRAYVALUEINIT-B3b-C`,
`DYNARRAYVALUEINIT-B3b-DGM`, `DYNARRAYVALUEINIT-B5`, `FS-5`, `PU-G1`,
`RET-2`, `RET-3`, `RET-3b`, `SEX-1`, `SEX-3`, `SEX-4`, `SEX-5`, `AGGFIX`,
`AGGREGATEVALUECOPY`, `ARRAYDIMCONST`, `BUBAS`, `CORE`, `CORE+`, `DECL`,
`DIM`, `DOCS`, `DYNARRAYVALUEINIT-A`, `FMT-COMMAND`, `GRAMMAR`,
`LISTCONSISTENCYFIX+AGGREGATEVALUECOPY`, `LISTLITERALINIT`, `LOWER`, `MATCH`,
`MB`, `PASCALLI`, `PU-B`, `PU-C`, `PU-D`, `PU-E`, `PU-F`, `PU-G`,
`PU-H + BUCLE/AST`, `PU-I`, `PU/A`, `SEM`, `STDLIB+DOCS`, `SV-FUNCTYPE`,
`SV-RESERVED`, `SV-UNRESOLVED`, `SYN-IFELSE`, `TESTS`, `TUPLEFIX`,
`TUPLELITERALTYPING`, `UNDECLUNKNIDENTFIX`

| Code | Date | Commit | Summary |
| --- | --- | --- | --- |
| `3-5` | 2026-09-05 | pending | compile-time strings in the Symbolic VM |
| `DIM1 + DIM2` | 2026-06-09 | pending | Rational dimension exponent algebra |
| `7-10` | 2026-09-16 | `9714f862` | coupled FDM fields, sided interfaces, and configuration corpus - Generalized `pde/fdm.b… |
| `7-9` | 2026-09-15 | `1cbf4052` | add the finite-difference stdlib module and first PDE examples - Added `stdlib/pde/fdm.… |
| `9-1` | 2026-09-14 | `03e90f83` | complete dimension-rule coverage for math builtins - Gave every member of `mathFnsRequi… |
| `1-37` | 2026-09-13 | `178d8d14` | add runtime string slicing and byte indexing - Added runtime substring slicing `string[… |
| `7-8` | 2026-09-13 | `fda1a532` | complete the symbolic and data example corpus - Added twelve executable examples: eight… |
| `7-7` | 2026-09-12 | `da580b42` | add numerical-work examples under `math/` - Added five executable numerical examples co… |
| `7-6` | 2026-09-12 | `fdcf1f44` | add physics examples that exercise dimension safety - Added eight executable physics ex… |
| `3-12` | 2026-09-12 | `a9f2cde8` | add dotted module paths - Replaced flat module names with dotted module paths: imports… |
| `7-5` | 2026-09-11 | `519d86f7` | rebuild and validate the example corpus - Reorganized `examples/buchar/` into `examples… |
| `7-4` | 2026-09-11 | `7e35b241` | restructure the standard-library tree - Reorganized `languages/buchar/stdlib/` from one… |
| `1-34` | 2026-09-09 | `3f9c013a` | unwrap ref-record bases for field access - Fixed member access through `ref[record]` bi… |
| `1-33` | 2026-09-09 | `61333b9a` | construct ARC elements when dynarrays grow - Resolved DG-1-33-A in favor of constructio… |
| `1-35` | 2026-09-09 | `2243a797` | validate member-expression bracket arity - Added semantic arity checking for member-exp… |
| `1-36` | 2026-09-09 | `8a34e0ac` | carry variant and assoc through the type system and `.bud` - Made `variant` and `assoc`… |
| `8-1` | 2026-09-08 | `9bf92f2e` | add the linear algebra language reference - Added the first reader-facing BUCHAR refere… |
| `5-29` | 2026-09-08 | `021b5381` | make sparsematrix indexing consistent across access paths - Fixed finalized `sparsematr… |
| `1-31` | 2026-09-08 | `9420a205` | support narrow elements in sparse collections - Enabled narrow integer element types su… |
| `1-28` | 2026-09-08 | `eef68b6a` | failed loads preserve their destination - Fixed all affected read paths so a failed loa… |
| `1-29` | 2026-09-08 | `e0c22e12` | close four silent semantic failures - Added located semantic diagnostics for tuple subs… |
| `1-30` | 2026-09-08 | `3b7c8bba` | construct all ARC-owning declaration leaves - Unified declaration-time ARC construction… |
| `1-18F` | 2026-09-06 | `da84f769` | close remaining BUD reader and coverage obligations - Extended hostile `.bud` fixture c… |
| `3-11` | 2026-09-06 | `df649c63` | complex numbers in the Symbolic VM - Added `TermKind::Cpx` as a first-class symbolic co… |
| `BENCHMARK-LINSOLVE1` | 2026-09-05 | `777964b6` | add the linear-solver performance benchmark suiteBUCHAR/3-5: compile-time strings in th… |
| `1-26` | 2026-09-05 | `fdde9a79` | reconcile fixed-signature value builtins - Added semantic validation for concrete value… |
| `7-2E3` | 2026-09-04 | `1a9acb54` | fix SuperLU provider build on ordinary Windows accounts - Fixed `build_superlu_provider… |
| `BENCHMARK-LINSOLVE2` | 2026-09-04 | `6f491c3b` | in-process timing and time-to-accuracy reporting - Reworked the linear-solve benchmark… |
| `7-2E2` | 2026-09-03 | `ca295dad` | package SuperLU as a shared vendor DLL - Reworked the SuperLU provider pack into the in… |
| `7-2F` | 2026-09-03 | `a81474db` | add the Intel oneMKL PARDISO provider - Added the second optional external direct-solve… |
| `7-2E` | 2026-09-03 | `fa85be7c` | add the SuperLU external direct-solver provider - Added the first real adapter against… |
| `7-2D` | 2026-09-03 | `7d90028a` | external direct-solver provider ABI, discovery, and lifecycle - Added the frozen `bucha… |
| `7-2C2` | 2026-09-03 | `b578ba6b` | add native sparse LLT/LDLT and split direct-solver fragments - Added native sparse `dfc… |
| `7-3` | 2026-09-03 | `3bb18270` | advanced iterative Krylov solvers - Added seven BUCHAR-level Krylov methods in `sparse.… |
| `7-2C` | 2026-09-02 | `84a04e97` | add the in-house sparse direct-solver provider - Added a production sparse LU backend b… |
| `1-25` | 2026-09-02 | `d7d7ccde` | lower bracket list literals in record constructor fields - Fixed record-constructor arg… |
| `1-18D` | 2026-09-01 | `60df7589` | buffered numerical text I/O for dense rank-1/2 values - Added `savetxt`, `loadtxt`, `te… |
| `1-18E` | 2026-09-01 | `8f43e2ce` | general `.bud` serialization for arbitrary BUCHAR values - Generalized `.bud` descripto… |
| `1-24` | 2026-09-01 | `ed243616` | make inline aggregate sources addressable and ownership-correct - Fixed record-construc… |
| `1-23` | 2026-08-31 | `786a93aa` | read narrow collection elements at their declared width - Repaired BUCHAR/1-13 element… |
| `1-17` | 2026-08-31 | `c3193249` | typed associative container `assoc[K, T]` - Added neutral `TypeKind::HashMap` support a… |
| `1-16` | 2026-08-31 | `7d66645c` | closed heterogeneous `variant` scalar - Implemented `variant` as a closed inline tagged… |
| `1-18C` | 2026-08-30 | `4fa8446c` | persistent `.bud` record streams with crash recovery and indexed reads - Added `binwrit… |
| `1-18B` | 2026-08-29 | `a669aa2d` | native `.bud` snapshots and status-safe binary loading - Added `savebin` / `loadbin` fo… |
| `1-3G` | 2026-08-29 | `e5469d8a` | complex linear algebra - Extended BUCHAR linear algebra across Integer, Real, and Compl… |
| `1-3F` | 2026-08-28 | `69ef2ab3` | complex ARC-pointer collections and sparse storage - Extended complex element support t… |
| `1-3E` | 2026-08-28 | `91b93ea3` | complex aggregates and value collections - Extended complex values across record fields… |
| `1-3D` | 2026-08-28 | `6b3070fa` | complex builtins and principal-value runtime - Added complex builtins `real`, `imag`, `… |
| `7-2B2` | 2026-08-27 | `ffa940ba` | persistent direct-factor resource substrate - Added nominal `direct_analysis` and `dire… |
| `1-18A` | 2026-08-26 | `f63c0f54` | files, raw I/O, and non-fatal status-driven error handling - Added opaque `file` and `i… |
| `7-2B` | 2026-08-26 | `f9c56ab6` | sparse representation and native-kernel substrate - Kept `sparsematrix` as one opaque A… |
| `DYNARRAYVALUEINIT-B3b-(2)` | 2026-08-26 | `451136a5` | copy borrowed ARC aggregate elements instead of moving them - Fixed aggregate-literal e… |
| `1-22` | 2026-08-25 | `995c5037` | close the remaining ARC leaks and repair aggregate ownership - Diagnosed the 12 leaks l… |
| `1-21` | 2026-08-25 | `03d4e38e` | Fix a merge conflict with BUCHAR/3-10 |
| `1-20` | 2026-08-25 | `c41e8537` | a linear-algebra operator result is a statement temporary - Closed the shared ownership… |
| `3-10` | 2026-08-25 | `7da35368` | explicit module aliases and collision-free qualified imports - Added `import module as… |
| `7-2A` | 2026-08-20 | `f85e27f4` | allocation-aware sparse solver family and source style contract - Standardized all iter… |
| `7-2` | 2026-08-20 | `0a21002a` | stage the sparse solver campaign |
| `1-18Z` | 2026-08-20 | `98acab76` | isolate harness runtime files - Established a hermetic filesystem contract for BUCHAR c… |
| `1-3C` | 2026-08-18 | `e9a769da` | complex scalar algebra and imaginary unit `I` - Added complex scalar arithmetic: unary… |
| `5-28` | 2026-08-18 | `0cd3312a` | pass address-only aggregate rvalues as call arguments - Changed record and tuple value… |
| `1-3B` | 2026-08-18 | `6f51f1b0` | `complex` type, construction, storage, and widening - Added user-visible `complex` as a… |
| `5-27` | 2026-08-18 | `7a80721c` | inline layout for nested static-array elements - Added true inline layout for `array[ar… |
| `1-19` | 2026-08-18 | `482db469` | reject invalid member access and add string `.len` - Made member resolution total for e… |
| `1-3A` | 2026-08-18 | `b8bfeed0` | explicit numeric-domain lattice - Added the shared `NumericDomain { None, Integer, Real… |
| `1-15` | 2026-08-18 | `af9a66dd` | sparse stored-entry iteration - Added `for value at row, col in sparsematrix`, iteratin… |
| `5-26` | 2026-08-18 | `74e94ce6` | ARC-pointer collections as aggregate members - Made `dynarray`, `list`, and `set` work… |
| `1-14` | 2026-08-16 | `e2e0df37` | runtime-extent dynarray literal assignment preserves target shape - Fixed `dynarray[T,… |
| `7-1` | 2026-08-16 | `1993a2b7` | complete the linear algebra standard library - Added the remaining float-monomorphic so… |
| `1-13` | 2026-08-16 | `2186102c` | narrow integer storage width and checked conversions - Added explicit integer storage w… |
| `3-2Z1` | 2026-08-16 | `b55870a0` | make dimension selection deterministic - Detach selected dimension-listing children bef… |
| `3-2Z` | 2026-08-16 | `94695b22` | complete `@dimcheck` coverage - Completed the formal-dimension abstract interpreter for… |
| `1-12` | 2026-08-16 | `f0beba1a` | unified collection initialization - Unified collection initialization around one semant… |
| `1-11R1` | 2026-08-15 | `31ad49cc` | release unbound ARC rvalues at expression-root boundaries - Replaced statement-level AR… |
| `1-11` | 2026-08-14 | `0d7a9735` | rvalue ownership, single operand evaluation, and BIR arity verification - Fixed sparse… |
| `5-25` | 2026-08-14 | `ad43117b` | `><` infix outer product - Added `a >< b` as infix sugar for the existing dense `outer(… |
| `5-20` | 2026-08-14 | `e5f9baab` | expression extents and runtime-extent module globals - Widened collection dimension syn… |
| `5-8b` | 2026-08-13 | `f7cba2d9` | linear algebra, embedded kernels, and dimension-aware operations - Defined `*` uniforml… |
| `3-2U` | 2026-08-13 | `cb9ca1a7` | explicit absorbing `Undefined` symbolic result - Added `TermKind::Undefined` as the can… |
| `3-2M` | 2026-08-13 | `c5f26fb4` | compile-time symbolic initialization with `@init` - Added `@init` as the compile-time s… |
| `5-24` | 2026-08-13 | `32f238cc` | declaration-driven construction for ARC collection globals and locals - Fixed initializ… |
| `5-8a` | 2026-08-13 | `68854cf6` | sparse assembly and CSR matrix support - Added `sparsearray[T, R, C]` as a COO assembly… |
| `3-8` | 2026-08-13 | `fb1776a3` | `@log` replay timing inside `derive` - Extended `@log` inside `derive` bodies with `whe… |
| `5-8` | 2026-08-11 | `5bd947bc` | resolve the sparse/linear-algebra type model; split into 5-8a and 5-8b - Design phase o… |
| `3-2N` | 2026-08-11 | `1b2f5f4c` | implement idiomatic identity-safe @latex rendering - Add a precedence-aware LaTeX term… |
| `3-2O` | 2026-08-11 | `2affc05d` | @dimcheck - dimensional checking of a `derive` body - A recipe is now checked where it… |
| `3-9` | 2026-08-11 | `f185ad7a` | a module using another module's derive, and honest file identity in diagnostics - A mod… |
| `3-6B` | 2026-08-11 | `42ae3e01` | cross-module derive - the imports scope (Stage B) - Bind every exported `derive` and `e… |
| `3-6A` | 2026-08-11 | `9c583e0d` | cross-module expr works - export-time analysis (Stage A) - Analyse each imported module… |
| `3-7` | 2026-08-10 | `c6ca7139` | derive argument contract - transparency, and @log instead of a rule - Withdraw the agre… |
| `3-6` | 2026-08-10 | `d5e53c60` | Resolve cross-module symbolic analysis as analyse-at-export - Reframed the defect from… |
| `FMT-COMMAND` | 2026-08-10 | `485443e6` | Add Buchar source formatter and CLI integration - Add the generated BUCHAR formatter to… |
| `3-4` | 2026-08-10 | `fd957a60` | term sort discipline in the Symbolic VM - Stage 1's audit contradicted the phase's prem… |
| `3-3` | 2026-08-10 | `bee82f1b` | derive replayed by the Symbolic VM (steps 4-9, in-module) Completes 3-3 in-module. `run… |
| `3-2R` | 2026-08-07 | `01bf469b` | statement splicing - `@compile` closed by measurement - DG-3-J(a) resolved by running i… |
| `1-2` | 2026-08-06 | `4b59faa8` | add named ordinal enum type - Add enum grammar, AST, nominal semantics, diagnostics, an… |
| `3-2W` | 2026-08-06 | `937d6bac` | symbolic expressions as arguments |
| `3-2X` | 2026-08-06 | `e50e7dbc` | @solve - equations, linear systems, and isolation by inversion - Linear systems by Cram… |
| `1-10` | 2026-08-04 | `0133cb4d` | type the bracket literal at every slot that accepts one - Closed five reachable faces o… |
| `3-2V(c)` | 2026-08-04 | `d8f9070d` | whole-listing materialisation into runtime collections - Resolved DG-3-R by classifying… |
| `3-2V(a)` | 2026-08-04 | `1fc13e13` | Jacobian support for `@d` over listing operands - Extended `@d` to differentiate listin… |
| `3-2P` | 2026-08-04 | `f59af16f` | compile-time listings, table construction, reductions, indexing, and gradients - Added… |
| `3-2L` | 2026-08-03 | `b25bd88a` | exact symbolic integration with variable-region bounds - Added `@integrate` as an exact… |
| `3-2K` | 2026-08-03 | `b73fcb92` | scoped polynomial factoring with explicit decline semantics - Added `@factor` with thre… |
| `3-2T` | 2026-08-03 | `85b37b64` | prevent `simplify` from fabricating non-finite values - Established the rule that `simp… |
| `3-2S` | 2026-08-03 | `44572a4d` | `@numerator`, `@denominator`, and `@together` - Added three complementary rational-expr… |
| `3-2J` | 2026-08-02 | `9f01fda7` | `@limit`, `@series`, and folding as a back-end obligation - `@limit[x = p]` resolves `0… |
| `3-2I` | 2026-08-02 | `50b1b821` | pattern matcher, `@replace`, and the functional identities - `@replace[A, B](expr, sin(… |
| `1-7` | 2026-08-02 | `a8612901` | a program's top level is program-lifetime storage - A `def` reading a top-level `let`/`… |
| `1-5` | 2026-08-01 | `d5e46f5e` | direct-compile unitInitSet risk verified closed - Confirmed that directly compiled modu… |
| `1-8` | 2026-08-01 | `96cec19e` | `expr` becomes the symbolic declaration keyword - Split declaration roles cleanly: `let… |
| `1-6` | 2026-07-31 | `dd49834f` | untyped symbolic expressions with call-site type inference - Removed symbolic formal an… |
| `3-2H` | 2026-07-31 | `d126a0b7` | goal-directed numeric simplification - Added `@simplify[goal = accuracy\|speed\|structu… |
| `3-2G` | 2026-07-30 | `db4150f4` | @expand, @collect, @coefficient — three readings of the expansion - Views of the 3-2F p… |
| `3-2F` | 2026-07-30 | `51a7adc0` | canonical algebraic form — `@simplify` cancels, `@canonical` lands - New `symbolic_poly… |
| `3-2E1 follow-up` | 2026-07-30 | `3210b4b4` | `@substitute` accepts a vacuous key (DG-3-E3 reversed) - A key that binds nothing is no… |
| `1-4B follow-up` | 2026-07-30 | `dbbefd3c` | Point the module-structure caret at the offending statement - Diagnostics used a defaul… |
| `1-4` | 2026-07-30 | `0c80eef2` | validate a directly compiled `module` file (SIGSEGV fix) - `module v;` + any top-level… |
| `3-2E` | 2026-07-30 | `d2d22bd1` | `@substitute[<specs>](<expr>)` — explicit symbolic substitution - `@substitute[a = x+1,… |
| `3-2D` | 2026-07-30 | `ee619379` | `@snapshot` / `@save` / `@load` — an expression that outlives its compile - `@snapshot[… |
| `3-2C` | 2026-07-29 | `1a67a5bb` | `@log[<specs>](<msg>)` — compile-time logging, the Symbolic VM's first effect operator… |
| `3-2B` | 2026-07-29 | `fcfacd46` | symbolic name-use discipline — reference position and lexical scope - A bare name match… |
| `3-2A` | 2026-07-29 | `06ed3b3b` | `@text[mode=plain\|units]` — the Symbolic VM becomes observable - `@text` is evaluated… |
| `3-1` | 2026-07-28 | `e98dadea` | Symbolic VM — `@d` and `@simplify` evaluated at compile time - New `symbolic-eliminate`… |
| `3-0` | 2026-07-28 | `a17e9e7d` | generic `SymbolicASTNode` + operator signature table - One grammar form `@<name>[<param… |
| `5-23` | 2026-07-28 | `f7c21654` | N-D strided `view[T, n1…nN]` — slicing and rank reduction - `view[T, s1…sM](src)` build… |
| `SYN-IFELSE` | 2026-07-27 | `145af86f` | compact `if … else … ::` (implicit then-block close) - Drop the `::` that closed the th… |
| `5-22/F` | 2026-07-27 | `5a640b2c` | block-scoped lifetime residuals — for-in + null-init completeness - Closes the two 5-22… |
| `5-22/E` | 2026-07-27 | `25c18289` | per-branch sem scopes + if/match block-granular release - Phase E of 5-22: each if/else… |
| `5-22/D` | 2026-07-27 | `60997990` | early-exit unwind — break/continue free block scopes - Phase D of 5-22: `break`/`contin… |
| `5-22/C` | 2026-07-27 | `0ddedc51` | block-granular ARC release for `with` scopes - Phase C of 5-22: `with` (and the bare `w… |
| `5-22/B` | 2026-07-25 | `e5e781ed` | per-iteration block-granular ARC release for loops - Phase B of 5-22: release a loop bo… |
| `5-22/A` | 2026-07-25 | `80d280e5` | scaffold block-granular ARC scope-epilog (behaviour-neutral) - Phase A of 5-22 (block-s… |
| `5-7B` | 2026-07-25 | `fe25fb89` | `with` binding separator ',' -> ';' - The `with` binding list is sequential (a later bi… |
| `5-7` | 2026-07-25 | `02b029f0` | `with [bindings]:` scope binding - `with` opens a fresh block scope with an optional, c… |
| `5-12B/ARC-RESIDUALS` | 2026-07-24 | `60e51df8` | close the two Slice B ARC follow-ups - Part A (registry slot dedup): the shared ARC reg… |
| `5-12B/Slice-C` | 2026-07-24 | `4c66e410` | `own` top-level ARC collections - completes the `own` feature - `own` now accepts the A… |
| `5-12B/Slice-B` | 2026-07-23 | `f738f001` | `own` ARC-leaf aggregates (Slice B) + general scope-exit ARC release - Extends `own` (P… |
| `5-12/STATARRAYCALLFIX` | 2026-07-23 | `a551a469` | fix static-array parameters across all modes (borrow/ref/own) - A static array decays t… |
| `5-12B` | 2026-07-23 | `e0a9317b` | `own` params — Model B copy-in + scalar/record/tuple support - Convert the 5-12 fixed-s… |
| `5-18` | 2026-07-20 | `338c605b` | collection retyping/conversion (array↔list↔set↔dynarray) - A collection constructor-cal… |
| `5-12` | 2026-07-19 | `d31912e4` | `own` independent-value params + ParamMode::Var→Reference |
| `1-1` | 2026-07-18 | `d7c344f8` | ref[T] first-class reference type (Stages 1-3) |
| `UNDECLUNKNIDENTFIX` | 2026-07-18 | `3cffa74b` | loop-local foreach vars + report undeclared identifiers - Fix a scope leak where foreac… |
| `5-11D` | 2026-07-17 | `b0a83ef8` | mutable foreach element aliases (`for ref x`) |
| `5-17C` | 2026-07-17 | `bbc017ad` | foreach `where <bool-expr>` filtering + retire `.select` |
| `5-11E` | 2026-07-17 | `1b4a3535` | indexed foreach bindings (`at i, j, k`) |
| `5-17B` | 2026-07-17 | `6dc4ce79` | full foreach header grammar/AST + drop `..<` range operator |
| `5-17A` | 2026-07-16 | `6660f8cd` | collection foreach + selected views |
| `5-16` | 2026-07-15 | `7968ab2a` | mixed string↔numeric concatenation - `<string-like> + <numeric>` (and the mirror) now t… |
| `5-19` | 2026-07-14 | `9e7ed18e` | runtime-sized dynarray (dynarray[T, <runtime-expr>]) - A `dynarray` extent may now be a… |
| `ARRAYDIMCONST` | 2026-07-14 | `7e7a9db6` | named let-constant as static-array/dynarray dimension - `let n=4; var a: array[int, n]`… |
| `5-15` | 2026-07-14 | `7290ee46` | for-loop iterator typing timing - The for-loop iterator (`for i in range(...)`) now car… |
| `5-11c G7+G3` | 2026-07-13 | `aba533f3` | inline member on a call temporary + dynarray module globals - G7 — inline member access… |
| `5-11c G1+G1b` | 2026-07-13 | `fa660c86` | cross-module named-type signatures/globals + by-value aggregate returns - G1: materiali… |
| `5-11c-G1a` | 2026-07-13 | `30b95932` | cross-module named-type references (DimName materialisation) - A gap audit traced sever… |
| `5-11b-S4` | 2026-07-12 | `3d3d0587` | ARC-leaf aggregate module globals (dynarray globals deferred) - Closes the 5-11b global… |
| `5-11b-S3` | 2026-07-12 | `f106b9c6` | fn signatures + full nesting + general call-site arg checker - Closes the cross-module… |
| `5-11b-S2` | 2026-07-12 | `9e0709af` | named types & records cross-module - A module can declare `type Point = record: x: int… |
| `5-11b-S1b1` | 2026-07-12 | `b320a657` | list/set module globals cross-module (export variables) - A module can now export a `li… |
| `5-11b-S0-1a` | 2026-07-12 | `fcd6e51b` | composite cross-module type materialization (function returns) - First working slice of… |
| `5-11a` | 2026-07-12 | `f8e7a5c2` | diagnose composite cross-module exports (5-11 decision gate — Option C) - Closes the sa… |
| `5-5` | 2026-07-12 | `b577b7de` | set[T] — ARC open-addressing hash set (TypeKind::HashSet) - Implements BUCHAR's `set[T]… |
| `LISTLITERALINIT` | 2026-07-10 | `f324d28c` | bracket-literal initialisation for list[T] - Closes the last `list` ergonomics gap: `li… |
| `DYNARRAYVALUEINIT-B5` | 2026-07-10 | `daac76be` | assignment-path ARC value semantics + list content-equality - Final completing phase of… |
| `DYNARRAYVALUEINIT-B3b-DGM` | 2026-07-10 | `fdb68377` | record ARC fields, array-of-ARC & aggregate locals - Completes B3b: every aggregate ARC… |
| `DYNARRAYVALUEINIT-B3b-A3` | 2026-07-10 | `0b24da52` | collection-leaf aggregate elements + closeout - Completes the B3b element-ARC line. A l… |
| `DYNARRAYVALUEINIT-B3b-A1+2` | 2026-07-10 | `6b8484e3` | string-leaf aggregate elements in list/dynarray - B3b Stage A (DG-5-L.1 staged C → A):… |
| `DYNARRAYVALUEINIT-B3b-C` | 2026-07-09 | `38ea7c0a` | aggregate local slots owning `string` - B3b Stage C (DG-5-L.1 staged C → A): a Record/T… |
| `DYNARRAYVALUEINIT-B3` | 2026-07-09 | `2ad69e7a` | value-collection elements (dynarray/list of dynarray/list) - dynarray[list[int]], list[… |
| `DYNARRAYVALUEINIT-B2` | 2026-07-09 | `facac234` | element-ARC for string elements (list + dynarray) - list[string] / dynarray[string] cor… |
| `DYNARRAYVALUEINIT-A` | 2026-07-09 | `d9d76db1` | dynarray value semantics (core Tier-B) + element-ARC layout groundwork - Fix grouped-de… |
| `AGGREGATEVALUECOPY` | 2026-07-09 | `3632ed50` | grouped static-array decl copy-by-value + agent artifact-location rules - Fix silent ga… |
| `LISTCONSISTENCYFIX+AGGREGATEVALUECOPY` | 2026-07-08 | `6848481b` | inline-by-value list elements + whole static-array / fixed-string value copy - LISTCONS… |
| `TUPLELITERALTYPING` | 2026-07-08 | `ada70782` | expected-type propagation into tuple literals - Close the sem-typing gap BUCHAR/TUPLEFI… |
| `TUPLEFIX` | 2026-07-08 | `9b249821` | inline aggregate tuple elements (t265/t266) - Close the tuple half of the inline-aggreg… |
| `AGGFIX` | 2026-07-08 | `32d1e2b2` | inline static-array elements in dynarray and record fields (t261/t263/t264) - Fix runti… |
| `5-4` | 2026-07-08 | `0bd8035c` | lists list[T] — growable 1-D collection - list[T] is the container role orthogonal to a… |
| `5-3b` | 2026-07-08 | `aad849df` | dynarray resizable N-D field (mirrors array) - dynarray[T, d1..dn] is the runtime-resiz… |
| `5-3a` | 2026-07-07 | `c5096bb8` | dynarray/view type-system front half (foundation + grammar + AST + sem) - First half of… |
| `DOCS` | 2026-07-06 | `62ddce45` | refresh language references for current sem/lowering/test state |
| `5-14` | 2026-06-25 | `47cd825f` | record `derive` roadmap — dimension-free symbolic procedures - Stage the agreed executi… |
| `5-6` | 2026-06-24 | `bf01a604` | complete record-type extensions (field-wise ==, ARC-string guard) + 5-13 vision - Close… |
| `FS-5` | 2026-06-22 | `7a72d213` | Representation-neutral string operations |
| `SEX-5` | 2026-06-18 | `a5fa9295` | Symbolic-expression call tests; phase complete - Test coverage for the symbolic call pa… |
| `SEX-4` | 2026-06-18 | `c18b3a6a` | Compile-time symbolic-expression body expansion in lowering |
| `SEX-3` | 2026-06-18 | `e0a757fc` | Symbolic expression call-site dimension inference and validation |
| `SEX-1` | 2026-06-17 | `dbbc12e8` | symbolic decl result type uses ':' instead of '->'. Optional formal types, expr keyword… |
| `PU-I` | 2026-06-17 | `ffda598c` | Refine GravFPS derived unit factors |
| `PU-H + BUCLE/AST` | 2026-06-15 | `de38bf63` | Compound EM rule engine and double precision fixes BUCHAR-PU-H (stdlib audit Issue 1):… |
| `STDLIB+DOCS` | 2026-06-15 | `a51fa74c` | stdlib audit follow-up — reciprocal precision and precision pitfall reference Close all… |
| `PU-G1` | 2026-06-15 | `94da7a74` | scale-1.0 enforcement + basedim display for compound types - Revised the type-annotatio… |
| `MATCH` | 2026-06-15 | `aa185b7a` | implicit case/else arm closure; BlockIntegrityPass Grammar: - `case`/`else` arms use ze… |
| `PU-G` | 2026-06-14 | `114466d7` | stdlib naming convention + multi-system unit library + tests t164–t173 + three bugs exp… |
| `PU-F` | 2026-06-13 | `26660fda` | Standard library unit declarations — SIPrefixes.bu + SIUnits.bu - module_resolution_pas… |
| `PU-E` | 2026-06-13 | `a0bee936` | `show SYSTEM:` display-only scope - Grammar: <show_stmt> rule → ShowDeclASTNode (target… |
| `PU-D` | 2026-06-13 | `db428aaa` | Dot-specifier semantic resolution and lowering (.dim, .unit, .baseunit, .basemag, .mag[… |
| `PU-C` | 2026-06-13 | `4074b5bd` | Dot-specifier grammar/AST + `.dimensions(n)` positional form - Grammar: third branch in… |
| `PU-B` | 2026-06-13 | `d8b89e90` | `in` source unit specifier for typed declarations - Grammar: <source_unit_opt> rule ('i… |
| `PU/A` | 2026-06-12 | `66408a5a` | unit keyword, strict dim enforcement, prefix factor fix |
| `SV-FUNCTYPE` | 2026-06-12 | `67595edc` | Void function-pointer types and procedural-type variable tests (t136–t141) - Fix: TypeK… |
| `SV-UNRESOLVED` | 2026-06-11 | `fe46adcf` | Catch unresolvable calls before LLVM IR emission - Add validate_call rule to resolve_bu… |
| `SV-RESERVED` | 2026-06-11 | `d3dee50e` | Reject declarations that shadow builtin constants or functions - New validate_reserved_… |
| `MB` | 2026-06-11 | `dddf2050` | pi and e as identifier constants; math builtins (t114–t124) - Convert pi from call buil… |
| `DIM5-7` | 2026-06-10 | `c050ee38` | Rational dim exponent arithmetic, dimensionless checks, sqrt(qty) sugar. DIM7 - general… |
| `DIM4` | 2026-06-09 | `8b3c4899` | Extend dim_power to signed rational exponents; split exponent AST fields - DimPowerASTN… |
| `SEM` | 2026-06-09 | `73e8e348` | Detect use-before-declaration and self-reference in variable initializers (DIM3) - Add… |
| `DIM` | 2026-06-09 | `46897dd1` | Rational exponent algebra and ^(p/q) runtime fix - Introduce bucle::sem::Rational (redu… |
| `TESTS` | 2026-06-09 | `4ed0d0e3` | Exhaustive type/dimension positive and negative test suite (t84–t100) |
| `RET-3b` | 2026-06-09 | `0005d4fb` | Language-specific literal type names; fix buchar_types_compatible gaps - Add literalInt… |
| `RET-3` | 2026-06-08 | `e56bc518` | return-statement type checking; fix grammar and typing-table gaps it exposed |
| `RET-2` | 2026-06-08 | `66a626ab` | Implement missing-return reachability check |
| `LOWER` | 2026-06-08 | `126d91b4` | Fix segfault on void-returning def functions |
| `GRAMMAR` | 2026-06-08 | `a6d0747e` | No-arg definitions of functions accepted |
| `BUBAS` | 2026-06-08 | `e1603e7a` | Close hardcoded name-policy parity gap found during PASCALLI L10 -Register each languag… |
| `5-1b` | 2026-06-07 | `942dd3ea` | BIR global variables and cross-module variable access |
| `5-1` | 2026-06-07 | `000f9d2f` | import module system - lowering, lifecycle, cross-module bridging - lower_ops.cpp: lowe… |
| `5-2` | 2026-06-05 | `5e50ed4e` | Static array alloca fix, flat and nested initializers, row-major subscript |
| `DECL` | 2026-06-05 | `f694726f` | Grouped typed declarations and tuple let unpack |
| `PASCALLI` | 2026-06-05 | `9cef9656` | Three lowering fixes, BUCHAR-5 roadmap, and two examples |
| `2a` | 2026-06-04 | `3fdb11ec` | Physical unit scoping, quantity arrays, and unit conversion |
| `CORE+` | 2026-06-04 | `9ff5b16b` | match statement and tuple type with multi-value return |
| `CORE` | 2026-06-03 | `41a0de00` | Python-like procedural features and array/object grammar substrate |
| `1e` | 2026-06-03 | `259211d1` | Fix var-in-function-bodies, := type inference, and callee resolution |
| `1d` | 2026-06-03 | `e5b2a8b7` | int(string)→int and float(string)→float type cast builtins |
| `2` | 2026-06-02 | `9b3805c1` | Physical dimension type system and symbolic expression grammar contract |
| `1c` | 2026-06-02 | `0c819f08` | Variadic print and input() — Python model |
| `1b` | 2026-06-02 | `2eb04847` | Let immutability enforcement |
| `1a` | 2026-06-02 | `ef016d5f` | Strings — ARC-managed, Python model |
| `1` | 2026-05-31 | `142dd83f` | core language — types, declarations, control flow - buchar_sem.json: 5-pass semantic pa… |
| `0` | 2026-05-30 | `d37b79d5` | complete RD wiring in assembler/emitter; eliminate stack-trick in all grammars - ast_as… |

## PASCALLI

Codes in use:

`L1/L1a`, `L1/L1b-1`, `L1/L1b-2 (lower_ops.cpp, impl_lower_program)`,
`L1/L1b-3`, `L1/L1b-4`, `L1/L1b-5`, `L2/R2-0`, `L2/R2-1`, `L2/R2-2`,
`L2/R2-3`, `L2/R2-4`, `L2/R2-5`, `L3/P3-0`, `L3/P3-1`, `L3/P3-2`, `L3/P3-3`,
`L3/P3-4`, `L4/E4-0`, `L4/E4-1`, `L4/E4-2`, `L4/E4-3`, `L4/E4-4`, `L5/E5-0`,
`L5/E5-1`, `L5/E5-2`, `L5/E5-3`, `L5/E5-4`, `L6/E6-0`, `L6/E6-1`, `L6/E6-2`,
`L6/E6-3`, `L6/E6-4+E6-5b`, `L6/E6-5a`, `L6/E6-5a+E6-5c`, `L6/E6-6`,
`L7/E7-0`, `L7/E7-1`, `L7/E7-2`, `L7/E7-3+E7-4`, `L7/E7-5`, `L9/L9-1`,
`L9/L9-2`, `L9/L9-3`, `L9/L9-4`, `L9/L9-5`, `L9b/L9b-1`, `L9b/L9b-2`,
`L9b/L9b-3`, `L9b/L9b-4`, `L9b/L9b-5`, `L9b/L9b-6`, `L9b/L9b-7`,
`L9b/L9b-7b`, `L9b/L9b-8`, `L9b/L9b-9`, `L9c`, `L9c-1+2`, `L9c-G4a`,
`L9c-G4b`, `L9c-G4c`, `L9c-G4d`, `L9c-G5`, `L10`, `L12`, `L13`, `MDA-0`,
`MDA-1`, `MDA-2/3/4`, `BUCLE`, `EXAMPLES`, `SEM-REGEN`, `TEST`, `TESTS`,
`UNITCONSTFIX`

| Code | Date | Commit | Summary |
| --- | --- | --- | --- |
| `L13` | 2026-09-08 | `0646eb5c` | cross-unit constant expressions - Extended PASCALLI constant declarations to accept fol… |
| `L12` | 2026-08-11 | `dd80e5b0` | fixed-capacity strings on the shared BUCHAR substrate - Added capacity-bounded `string[… |
| `TESTS` | 2026-07-27 | `c13458b3` | refresh frontend AST goldens after the to_chars double format - Same stale-golden drift… |
| `SEM-REGEN` | 2026-07-25 | `1d191928` | resync generated sem passes.cpp |
| `UNITCONSTFIX` | 2026-07-14 | `ca31958d` | string constants + cross-unit scalar constant values - A `const` bound to a literal now… |
| `L9c-G5` | 2026-07-14 | `04d7d1c7` | first-class exported function-typed values |
| `L9c-G4d` | 2026-07-13 | `00e43f5b` | cross-unit composite unit-variable storage (L9c closeout) - A composite unit-level `var… |
| `L9c-G4b` | 2026-07-13 | `f58aeefd` | cross-unit enum + set materialisation (+ dynamic retention fix) - Add EnumTypeASTNode +… |
| `L9c-G4c` | 2026-07-13 | `2563bf1c` | cross-unit imported function/procedure signatures |
| `L9c-G4a` | 2026-07-13 | `b208cc32` | cross-unit array + subrange materialisation |
| `L9c-1+2` | 2026-07-12 | `f9c4b923` | cross-unit type materialization parity (walker + named types, Stages 1-2) - A record ty… |
| `L10` | 2026-06-08 | `c82ccd8b` | Case-insensitive identifiers; fix hardcoded name-policy parity gap - Flip PASCALLI's na… |
| `L9c` | 2026-06-07 | `e6bf5f3f` | Cross-unit declared-type propagation (L9c-pre) |
| `TEST` | 2026-05-23 | `ad5acfbb` | Unified test entry point |
| `L9b/L9b-9` | 2026-05-18 | `41e7aa52` | Dynamic/hardcoded parity for unit imports |
| `L9b/L9b-8` | 2026-05-18 | `d5d6d291` | Multi-file exe — auto-compile and link unit files |
| `L9b/L9b-7b` | 2026-05-18 | `16049fac` | Promote uses fixtures to harness + unit file format Harness: |
| `L9b/L9b-7` | 2026-05-18 | `07fc6d6f` | Promote uses fixtures to harness + unit file format Harness: |
| `L9b/L9b-6` | 2026-05-18 | `1aa0de08` | Program preamble/epilogue for unit init/final |
| `L9b/L9b-5` | 2026-05-18 | `4b320fcc` | Lowering — unit file compilation |
| `L9b/L9b-4` | 2026-05-18 | `1d5edf1e` | ModuleResolutionPass interface-only extraction + name tracking |
| `L9b/L9b-3` | 2026-05-18 | `b16413a1` | Context.unitInitNames / unitFinalNames |
| `L9b/L9b-2` | 2026-05-18 | `788fec50` | bir::Module visibility metadata (isUnit + exportedFunctions) |
| `L9b/L9b-1` | 2026-05-18 | `c1351f57` | Grammar + AST for unit/interface/implementation/initialization/finalization |
| `L9/L9-5` | 2026-05-18 | `b03af2ee` | Integration test cases for uses clause (manual validation) Harness limitation: dynamic… |
| `L9/L9-4` | 2026-05-18 | `fc74c117` | Lowering — external unit symbol BIR stubs + LLVM declare Investigation findings: - Acti… |
| `L9/L9-3` | 2026-05-18 | `4235023e` | ModuleResolutionPass — DFS unit resolution + symbol injection - New: languages/pascalli… |
| `L9/L9-2` | 2026-05-18 | `e847926d` | BUCLE semantic model — Unit scope + unitScopes + bindIdentifier - scope.hpp: add ScopeK… |
| `L9/L9-1` | 2026-05-18 | `f7f38c57` | uses clause grammar + UsesClauseASTNode - pascalli_ast.json: add UsesClauseASTNode (UNI… |
| `EXAMPLES` | 2026-05-17 | `a28c6c40` | Pi computations |
| `L1/L1b-5` | 2026-05-17 | `b54a68ee` | String aliasing golden test — L1b complete - Add string_aliasing/main.pas: s := 'hello'… |
| `L1/L1b-4` | 2026-05-17 | `0e353004` | ARC scope-exit cleanup - Add emit_string_scope_releases helper: iterates C.slots, relea… |
| `L1/L1b-3` | 2026-05-17 | `af818824` | ARC assignment lowering |
| `L1/L1b-2 (lower_ops.cpp, impl_lower_program)` | 2026-05-17 | `4edfb680` | - Emit call void @pascal_strings_init() before declarations |
| `L1/L1b-1` | 2026-05-17 | `f4eafa1e` | String ARC integration in runtime - pascal_string_alloc: malloc(24) → bucle_arc_alloc(k… |
| `L1/L1a` | 2026-05-17 | `9835718b` | Mutable strings — heap PascalString + Insert/Delete Replace bare i8* with { i64 len, i6… |
| `L7/E7-5` | 2026-05-17 | `276de731` | Golden tests for set types — L7 complete Fix dynamic sem path for set types: |
| `L7/E7-3+E7-4` | 2026-05-17 | `040beb79` | Lowering and runtime for set types - lower_ops.cpp: impl_load_symbol_value — Set-typed… |
| `L7/E7-2` | 2026-05-17 | `a88a08cb` | Semantic passes for set types - sem_ops.hpp / sem_ops.cpp: impl_sem_resolve_set_type_sp… |
| `L7/E7-1` | 2026-05-17 | `9e3c82d6` | Grammar + AST for set types; fix decl_is_forward field name - pascalli_types.bgsyn: 'se… |
| `L7/E7-0` | 2026-05-17 | `ffbb9913` | Set type infrastructure — TypeKind::Set, ensureSetType, word-array slot - type.hpp: add… |
| `L6/E6-4+E6-5b` | 2026-05-16 | `26fb002e` | Forward declaration semantic enforcement and golden tests E6-4 — symbol.hpp: add bool i… |
| `L6/E6-6` | 2026-05-16 | `207e24db` | Eliminate spurious indirect call for function-variable arguments - collect_call_args (l… |
| `L6/E6-5a+E6-5c` | 2026-05-16 | `19b6e381` | Procedure variable golden tests and type-directed argument evaluation - E6-5a — lower_o… |
| `L6/E6-5a` | 2026-05-16 | `473d2e33` | Golden tests for procedure variables — L6-A complete - Change 1 (lower_ops.cpp, impl_lo… |
| `L6/E6-3` | 2026-05-16 | `0c1416d8` | Lowering for procedure variables and indirect calls - bir_type(): TypeKind::Procedure →… |
| `L6/E6-2` | 2026-05-16 | `5f6079eb` | Semantic passes for procedure/function type specs - pascalli_sem.json: two new resolve_… |
| `L6/E6-1` | 2026-05-16 | `de35e000` | Grammar + AST nodes for procedure/function type specs pascalli_ast.json: ProcedureTypeS… |
| `L6/E6-0` | 2026-05-16 | `4de9eb29` | BIR infrastructure for procedure variables Two new Op variants in instruction.hpp: - Op… |
| `L5/E5-4` | 2026-05-16 | `cab0886f` | Golden tests for subrange types — L5 complete Six test cases covering the full L5 featu… |
| `L5/E5-3` | 2026-05-16 | `0ee79020` | Lowering for subrange types |
| `L5/E5-2` | 2026-05-16 | `871f94d5` | Semantic pass for subrange types |
| `L5/E5-1` | 2026-05-16 | `f6c3ae78` | Grammar + AST node for subrange types |
| `L5/E5-0` | 2026-05-15 | `e588eead` | Type system infrastructure for subrange types |
| `L4/E4-4` | 2026-05-15 | `a3a120ce` | Golden tests for enum/char/ordinal types — L4 complete Six test cases covering the full… |
| `L4/E4-3` | 2026-05-15 | `bc196cd3` | Lowering for char, ordinal subtypes, and chr builtin - llvm_runtime: write_char_i64(i64… |
| `L4/E4-2` | 2026-05-15 | `2ed0bd16` | Semantic passes for enum types and ordinal subtypes - BuiltinKind::Chr; builtinKindFrom… |
| `L4/E4-1` | 2026-05-15 | `0424acf6` | Grammar + AST nodes for enum and ordinal subtypes - pascalli_types.bgsyn: 'char'/'byte'… |
| `L4/E4-0` | 2026-05-15 | `a410898b` | Type system + BIR infrastructure for ordinal types - sem::TypeKind: Enum, Char, Byte, S… |
| `L3/P3-4` | 2026-05-15 | `8cc736c1` | Golden tests for pointer types — L3 complete Four test cases covering the full pointer… |
| `L3/P3-3` | 2026-05-15 | `7a2d5ea1` | Lowering for pointer types - lower_ops: impl_lower_deref (deref_lhs → C.addr, deref_rhs… |
| `L3/P3-2` | 2026-05-15 | `14c7f91e` | Semantic passes for pointer types - sem_ops: impl_sem_resolve_pointer_type_spec, resolv… |
| `L3/P3-1` | 2026-05-15 | `e5755585` | Grammar + AST nodes for pointer types - pascalli_types.bgsyn: '^' <type_specification>… |
| `L3/P3-0` | 2026-05-15 | `0ad6dd81` | Pointer type + BIR infrastructure - sem::TypeKind::Pointer; Type::pointeeType field; cr… |
| `L2/R2-5` | 2026-05-15 | `cbc02f62` | Golden tests for record types — L2 complete Four test cases covering the full record fe… |
| `L2/R2-4` | 2026-05-15 | `18b42f77` | Lowering for record types and field access - bir_to_llvm.cpp: TK::Struct uses StructTyp… |
| `L2/R2-3` | 2026-05-15 | `35119681` | Semantic passes for record types and field access Two new opcodes wired through ops/int… |
| `L2/R2-2` | 2026-05-15 | `f3758bda` | Grammar + AST for record types and field access - pascalli_types.bgsyn: <field_declarat… |
| `L2/R2-1` | 2026-05-15 | `e7ce5927` | Sem infrastructure: - TypeKind::Record added to the sem TypeKind enum |
| `L2/R2-0` | 2026-05-15 | `8f743ed0` | BIR struct type body + Op::GEPStruct - Op::GEPStruct added to the instruction enum; gep… |
| `MDA-2/3/4` | 2026-05-11 | `e95b5c6b` | Multi-dimensional array subscript access |
| `MDA-1` | 2026-05-11 | `198a87bc` | Flatten nested array alloca in ensure_slot |
| `MDA-0` | 2026-05-11 | `8592e3f6` | Fix array type aliases via two-pass declare/resolve |
| `—` | 2026-05-11 | `2ac2fe68` | Type alias section (type Name = BaseType;). Grammar: <type_alias_item> + <type_alias_de… |
| `BUCLE` | 2026-05-10 | `cf54c216` | Implement read/readln; fix Windows stdin link error; add L1–L8 roadmap. read/readln low… |

## BUBAS

Codes in use:

`1-2`, `3`, `4`, `5`, `5b`, `5c`, `BIR-1`, `BIR-2`, `BIR-3`, `BIR-4`,
`BIR-5`, `BIR-6`, `BIR-7`, `BIR-8`, `FE-1`, `BIR-infra`, `CLOCKS`,
`EXAMPLES`, `LOWER`, `TEST`, `TESTS`

| Code | Date | Commit | Summary |
| --- | --- | --- | --- |
| `CLOCKS` | 2026-09-05 | `5dd3bb88` | expose the shared BUCLE clocks in BASIC - Added bare numeric keywords `TIMER`, `TICKS`,… |
| `FE-1` | 2026-08-11 | `559c30d5` | close already-resolved frontend golden drift |
| `TESTS` | 2026-07-27 | `2c26a8dc` | refresh frontend AST goldens after the to_chars double format - ff500428 switched the g… |
| `LOWER` | 2026-05-30 | `bd057cda` | fix isStrVar always-false; refresh parse goldens - bubas_lower_ops.cpp: replace getFiel… |
| `EXAMPLES` | 2026-05-25 | `661b62cd` | add Taylor-series pi examples 04 and 05 - 04_compute_pi_nmax: arctan Taylor series via… |
| `BIR-8` | 2026-05-24 | `2c2e4e9b` | INPUT, math functions, RND, runtime error guards |
| `BIR-7` | 2026-05-23 | `b6a0761e` | User-defined functions (DEF FN); lower_bubas_def_fn + lower_bubas_fn_call P3 sites; t08… |
| `TEST` | 2026-05-23 | `f2d2718d` | Refactored all |
| `BIR-6` | 2026-05-23 | `e92618dd` | String operations (ARC-managed) |
| `BIR-5` | 2026-05-23 | `d76ba2dc` | DIM + array subscript lowering both pipelines; fptosi BIR op; arraySlots/arrayDims in L… |
| `5c` | 2026-05-23 | `2ab88e6d` | unified expression grammar; single <primary> rule; <numeric_expression>/<string_express… |
| `5b` | 2026-05-22 | `3710fd93` | $ type switch; StringTypeASTNode/NumericTypeASTNode/StringSliceASTNode/StringArgNumeric… |
| `BIR-4` | 2026-05-21 | `57dde157` | FOR/NEXT loops both pipelines, compile-time pre-scan, vacuity check, t04/t05 goldens |
| `BIR-3` | 2026-05-21 | `66e5aa1c` | state-machine dispatch, GOTO/GOSUB/RETURN both pipelines, allocaBlock dominator fix |
| `BIR-2` | 2026-05-20 | `56af6576` | IF/THEN both pipelines, f64FromBool positionAtEnd fix, t06/t10 goldens |
| `BIR-1` | 2026-05-20 | `1d54b921` | LET/PRINT/STOP both pipelines live |
| `BIR-infra` | 2026-05-20 | `17b2602d` | 8 f64 parametric ops + namedSlots + BUBAS lowering package skeleton |
| `5` | 2026-05-20 | `140542a0` | testing harness, 10 golden programs, 3 grammar fixes |
| `4` | 2026-05-20 | `240e86a2` | gen, submit, CMake wiring, bubas CLI live |
| `3` | 2026-05-20 | `f7535011` | grammar assembler snippets verified and corrected |
| `1-2` | 2026-05-20 | `53aa363e` | BUBAS's initial commit |

## DOCS

Codes in use:

`UPDATE-12`, `UPDATE-13`, `UPDATE-14`, `UPDATE-15`, `UPDATE-16`, `UPDATE-17`,
`UPDATE-18`, `UPDATE-19`, `UPDATE-20`, `UPDATE-21`,
`AI-ROUTER-LIVE-INVENTORY`, `CLI`, `Languages`, `References`,
`SANDBOX-REFACTOR`

| Code | Date | Commit | Summary |
| --- | --- | --- | --- |
| `AI-ROUTER-LIVE-INVENTORY` | 2026-07-29 | pending | Live bootstrap and inventory guidance |
| `—` | 2026-09-16 | `91c1d8ff` | record BUCHAR/7-10 commit hash, regenerate index |
| `—` | 2026-09-15 | `9000f838` | record BUCHAR/7-9 commit hash, regenerate index |
| `UPDATE-16` | 2026-09-12 | `7c89ff4f` | retire obsolete build and test commands - Updated the live Windows/documentation surfac… |
| `UPDATE-21` | 2026-09-08 | `67606d2e` | close the 1-18 campaign and recode the open queue - Removed the closed `buchar-1-18.md`… |
| `UPDATE-20` | 2026-09-05 | `c102efd8` | specify the post-7-2 open queue - Added five schedulable phase specifications: BUCHAR/1… |
| `UPDATE-19` | 2026-09-02 | `a1aa8909` | refresh LLVM-MinGW build and direct-solver guidance - Updated `how_to_build_buchar.md`… |
| `UPDATE-18` | 2026-08-29 | `420304e1` | clarify BIR’s role after toolchain and runtime migrations - Reframed BIR as an internal… |
| `UPDATE-17` | 2026-08-28 | `118b9a4f` | revise the BUCHAR/7-2C direct-solver provider roadmap - Expanded `buchar-7-2.md` with t… |
| `UPDATE-15` | 2026-08-19 | `493fb3b0` | Update of the phase BUCHAR/1-18 |
| `UPDATE-14` | 2026-08-18 | `26ec175b` | BUCHAR type and I/O implementation roadmaps - Converted the `complex`, `variant`, `asso… |
| `UPDATE-13` | 2026-08-16 | `44621ef6` | retire implemented plans and consolidate BUCHAR contracts - Consolidated current BUCHAR… |
| `UPDATE-12` | 2026-08-06 | `5130ad2c` | documentation contracts for AI guides and work tracking - Add the language AI guide aut… |
| `SANDBOX-REFACTOR` | 2026-08-04 | `cf6d3d80` | development and Git safety rules for the multi-worktree workspace |
| `Languages` | 2026-05-23 | `6c49cda5` | Skeletons and materialization of the complete language reference for PASCALLI and BUBAS |
| `References` | 2026-05-23 | `364df183` | Skeleton and materialization of the complete references documentation of BUCLE infrastr… |
| `CLI` | 2026-05-18 | `962fdc27` | Revise BUCLE CLI docs and add PASCALLI CLI reference |

## MSVSC

Codes in use:

`PACKAGES-UPDATE2`, `PACKAGES-UPDATE3`, `PACKAGES-UPDATE4`,
`PACKAGES-UPDATE5`, `BUCHAR-LANGUAGE-BU`, `BUCLE-GRAMMAR-BGSYN`, `PACKAGES`

| Code | Date | Commit | Summary |
| --- | --- | --- | --- |
| `PACKAGES-UPDATE5` | 2026-09-13 | `b7add07a` | update BUCHAR VS Code support for dotted modules and members - Updated the BUCHAR VS Co… |
| `PACKAGES-UPDATE4` | 2026-09-03 | `bea9d026` | synchronize the BUCHAR VS Code extension with the current language - Updated `buchar-la… |
| `PACKAGES-UPDATE3` | 2026-08-14 | `8a1a400a` | BUCHAR collection and outer-product editor support - Updated the VS Code BUCHAR extensi… |
| `PACKAGES-UPDATE2` | 2026-08-10 | `4bd0b68b` | update BUCHAR VS Code syntax package |
| `PACKAGES` | 2026-06-15 | `73f3fc5e` | Licence update |
| `BUCHAR-LANGUAGE-BU` | 2026-06-15 | `81b10006` | New Buchar language highlighting extension |
| `BUCLE-GRAMMAR-BGSYN` | 2026-06-15 | `3bec449f` | Revised BGSYN highlighting extension |

## CLI

Codes in use:

`RUN-COMMAND`

| Code | Date | Commit | Summary |
| --- | --- | --- | --- |
| `RUN-COMMAND` | 2026-08-05 | `3644a059` | in-memory whole-program execution through LLVM ORC/LLJIT - Added `run` to fused BUCLE a… |

## OTHER

Codes in use:

`EDITORS-1`

| Code | Date | Commit | Summary |
| --- | --- | --- | --- |
| `EDITORS-1` | 2026-09-17 | pending | design open-source BUCHAR syntax-highlighting support |

## Unclassified history

152 commit subjects predate the `<part>/<code>:` convention and carry no phase code. They are reachable only through `git log`; none of them owns a code that could collide with a new one.
