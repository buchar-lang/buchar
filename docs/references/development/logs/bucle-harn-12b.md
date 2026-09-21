<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-12B - cache compiler unit objects without stale results

**Commit:** `a4cdb4e0` (2026-09-06)

`bucle compile --unit-cache-dir <path>` now opts executable builds into an
immutable, content-addressed imported-unit object cache. A hit restores the
object and its serialized runtime requirements while the importing program
still performs module resolution, scope injection, main-module compilation,
program-wide runtime materialization, and final linking. Dynamic program builds
share the hardcoded dependency object required by P4. The key covers unit and
transitive source contents, language and dependency mode, the running compiler
file identity, target/data-layout/CPU, optimization and pass inputs,
verification, and all heap-trace and allocation-fault regimes.

DG-HARN-B was resolved as option 1: the public compiler option owns validity,
while the harness supplies one scratch cache directory per selected executable.
Entries stage the object, runtime metadata, and object digest in a private
sibling directory and publish by one directory rename. Concurrent losers
discard only their own staging directory and validate the winning entry before
using it. An absent cache option preserves the previous stateless path.

**Files changed:** compile CLI/options and the shared executable compile engine;
target identity accessors and program-runtime requirement merge support; BUCHAR,
PASCALLI, and BUBAS executable harness adapters plus cache-location self-tests;
compile/harness documentation, the resolved design record, and work tracking.

**Generated files regenerated:** all Dev language products for BUCHAR,
PASCALLI, and BUBAS were regenerated before the first Dev build. They remain
untracked diagnostic products. The generated phase index was refreshed when
the phase closed; no canonical generated language product changed.

**Validated:** both final LLVM-MinGW Dev and Stable release builds pass. All 73
harness self-tests pass. Final Dev compile parity passes PASCALLI 102/102, BUBAS
18/18, and BUCHAR 1001/1001 in both modes. The final Stable cache-focused gate
passes BUCHAR `t656_stdlib_linalg` and `t713_linalg_residual` in both modes with
their heap probes, plus PASCALLI `uses_transitive` in both modes. Direct tests
prove miss-then-hit behavior, a source-content change selecting a new entry,
instrumentation/optimization/CPU/compiler-identity separation, cross-main-mode
reuse of the hardcoded unit object, unchanged no-option behavior, and atomic
concurrent publication with two successful consumers, one complete entry, no
temporary residue, and a subsequent hit. A clean warm BUCHAR hardcoded
`--jobs auto` run passes all 1001 cases in 65.874 seconds. The traced cold run
observed 66 hits and 71 miss-side unit compilations in 77.503 seconds; its 13
compile-log cases failed only because trace verbosity intentionally added the
link recipe, while the same binary's untraced full gate passed. Five warmed
focused linalg pairs measured a 0.353-second median without the cache and a
0.321-second median on hits.

Ad-hoc validation had no product failure, but its wrappers exposed several
measurement errors before the final gates: one `Start-Process` result did not
return an exit code; this PowerShell lacks `ProcessStartInfo.ArgumentList`; two
parallel trace designs contended on log names (22/1001 and 23/1001 cases
passed); diverting the banner broke 309 expected-error comparisons; and verbose
link output broke 13 compile-log comparisons. A direct dynamic key check also
failed once because its required `--syntax` argument was omitted. Each was
corrected or isolated, and every ordinary final build, self-test, parity, and
focused cache gate above passed.

**Remaining risk:** the transitive key uses the already discovered dependency
prefix. That is conservative and can miss a reuse opportunity when an earlier
sibling unit is unrelated, but every represented input is content-identified,
so it cannot create a stale hit. Cache eviction and a persistent user-level
location remain intentionally out of scope. No correctness or golden drift is
known.
