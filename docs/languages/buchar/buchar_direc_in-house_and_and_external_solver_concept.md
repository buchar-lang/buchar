<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Direct Solver Concept: In-House and External Backends

## 1. Goal

BUCHAR should provide one coherent sparse direct-solver infrastructure with:

1. a **mandatory BUCHAR-native open-source solver** shipped with the normal runtime;
2. an optional **SuperLU provider** as a mature open-source alternative and validation backend;
3. an optional **Intel oneMKL PARDISO provider** for high-end optimized production workloads.

All three implementations shall use one BUCHAR-facing API and one neutral provider ABI. Vendor names, vendor handles, and vendor-specific options must not enter the language semantics.

## 2. Public BUCHAR model

The existing persistent direct-factor model is the correct public abstraction:

```buchar
var analysis: direct_analysis;
var factor: direct_factor;

direct_analyze_into(A, dfc_lu, ref analysis);
direct_factor_into(analysis, A, ref factor);
direct_solve_into(factor, b, ref x);

direct_release(ref factor);
direct_release(ref analysis);
```

The same lifecycle shall serve every backend:

```text
analysis
    ↓
numeric factorization
    ↓
solve
```

`direct_analysis` belongs to one fixed sparse pattern. It may be reused after matrix values change while the CSR structure stays identical.

`direct_factor` contains one successful numerical factorization.

The right-hand side `b` participates only in the solve phase.

## 3. Meaning of structural analysis

Sparse-direct literature often calls the first phase **symbolic analysis** or **symbolic factorization**. In BUCHAR documentation, **structural analysis** is preferable because `symbolic` already has a separate meaning in the BUCHAR Symbolic VM.

Structural analysis does not manipulate algebraic symbols. The matrix remains purely numerical.

It operates mainly on the nonzero pattern:

```text
x . x .
. x x .
x x x x
. . x x
```

Typical structural work includes:

- sparsity-pattern validation;
- fill-reducing ordering;
- row/column permutation preparation;
- graph traversal structures;
- elimination-tree or related dependency information;
- workspace and factor-storage estimates;
- CSR-to-private-format conversion;
- persistent pattern mappings.

Numeric values enter the subsequent factorization phase.

For pivoted LU, value-dependent row pivots and the exact final L/U structure belong to `direct_factor`, not to the reusable pattern-only analysis.

## 4. Sparse representation policy

BUCHAR should keep its existing public representation model:

```text
sparsearray     = COO assembly
sparsematrix    = finalized CSR computation matrix
```

`sparsearray` is useful for assembly because it permits arbitrary insertion and duplicates. It is not an appropriate production representation for sparse LU because efficient factorization needs repeated lookup, structural traversal, fill handling, and triangular dependencies.

CSR remains the canonical BUCHAR-owned sparse representation.

A solver backend may privately convert CSR to CSC, supernodal storage, frontal matrices, or another internal representation. Such formats must remain backend implementation details.

A backend that converts CSR during analysis should retain a mapping from BUCHAR CSR positions to the private representation so repeated numerical factorizations with the same pattern require only value scattering rather than repeated sorting or structural conversion.

## 5. Unified provider infrastructure

The direct-solver infrastructure should have three providers behind one neutral interface:

```text
                         BUCHAR program
                              │
                     import math.sparse
                              │
                    BUCHAR direct API
                              │
                    neutral provider ABI
                              │
           ┌──────────────────┼──────────────────┐
           │                  │                  │
           ▼                  ▼                  ▼
     BUCHAR Native          SuperLU        Intel PARDISO
       mandatory            optional           optional
```

The providers are implementations of the same mathematical operation, not separate language APIs.

The provider shall be selected during `direct_analyze_into`. The selected provider then owns the complete lifecycle of that analysis and every factor derived from it.

An analysis created by one provider must never be factorized or solved by another.

## 6. BUCHAR Native provider

The BUCHAR-native provider is the canonical implementation.

Its role is:

- always available;
- dependency-free;
- open source;
- distributed with BUCHAR;
- reproducible across installations;
- suitable for real production sparse systems;
- independently testable against external solvers.

The built-in provider should implement the same internal provider vtable as external providers. This avoids duplicated dispatch paths.

Conceptually:

```text
provider registry
    ├── buchar_native     static, always present
    ├── superlu           optional dynamic provider
    └── onemkl_pardiso    optional dynamic provider
```

After selection, all operations use the same provider callbacks.

## 7. Development path of the BUCHAR-native LU

The recommended development path is evolutionary.

### Generation 1: simplicial Gilbert–Peierls-style sparse LU

Implement a correct, robust sparse LU using a left-looking column algorithm.

Priorities:

1. correctness;
2. sparse storage;
3. robust pivoting;
4. fixed-pattern analysis reuse;
5. deterministic failure handling;
6. reasonable performance;
7. no dense fallback for production-size systems.

### Generation 2: supernodal LU

Reuse the structural machinery but group columns with similar factor structure into supernodes.

Replace many scalar sparse updates by dense block operations.

Benefits:

- better cache locality;
- SIMD-friendly arithmetic;
- higher arithmetic intensity;
- fewer indirect accesses;
- preparation for multithreading.

### Generation 3: parallel supernodal LU

Schedule independent supernodes or elimination-tree branches across CPU threads and use blocked dense kernels within each task.

The public BUCHAR API and provider ABI should remain unchanged throughout these generations.

## 8. Gilbert–Peierls principles

Gilbert–Peierls sparse LU is a strong first in-house algorithm because it avoids maintaining a fully mutable sparse trailing matrix.

Ordinary right-looking Gaussian elimination computes a pivot and immediately updates the entire remaining Schur complement.

Gilbert–Peierls instead uses a **left-looking column formulation**:

> When column `k` is processed, collect into it all contributions generated by previously computed columns.

For

```text
A = L U
```

column `k` can be viewed through a sparse triangular solve involving the already constructed part of `L`.

The basic iteration is conceptually:

```text
for each factor column k:

    load the corresponding sparse column of A

    determine which previous factor entries can affect it

    perform a sparse triangular solve

    choose a numerical pivot

    store the U entries

    scale and store the new L entries
```

### Sparse reach

The central efficiency mechanism is **graph reachability**.

Instead of scanning every row during the triangular solve:

1. start from the nonzero positions of the current input column;
2. perform depth-first search through dependencies represented by the existing `L` structure;
3. obtain the set of positions that can actually become nonzero;
4. process only those positions numerically.

The DFS also provides a topological ordering for the triangular substitution.

### Sparse accumulator

A practical implementation normally uses a sparse accumulator:

```text
x[n]        numeric workspace
mark[n]     visited/active markers
pattern[]   active positions
```

`x` is an O(n) dense workspace vector, not a dense matrix.

Only active positions are initialized and cleared.

### Pivoting

For general LU, numeric row pivoting remains necessary.

A typical policy is partial or threshold partial pivoting.

A fill-reducing column permutation `Q` may be selected structurally before factorization, while the numeric row permutation `P` is established during factorization:

```text
P A Q = L U
```

The structural analysis may therefore retain `Q`, graph structures, mappings, and workspace information, while `P`, actual pivots, and numeric L/U belong to the factor object.

## 9. Alternatives to Gilbert–Peierls

### Right-looking sparse Gaussian elimination

This is closest to textbook dense Gaussian elimination.

After each pivot it explicitly updates the active sparse Schur complement.

Advantages:

- conceptually simple;
- direct correspondence with dense LU.

Disadvantages:

- frequent lookup and insertion;
- continuous fill-in management;
- requires a sophisticated mutable sparse structure;
- less attractive for BUCHAR's immutable public CSR model.

It is not the preferred first in-house architecture.

### Supernodal LU

Groups columns of similar structure and operates on dense blocks.

Advantages:

- high cache efficiency;
- dense matrix kernels;
- SIMD;
- strong multicore potential.

Disadvantages:

- more complex factor storage;
- supernode detection;
- panel updates;
- harder memory and pivot management.

Recommended as the second generation of BUCHAR Native.

### Multifrontal LU

Builds dense frontal matrices associated with elimination-tree nodes and passes Schur-complement contributions upward.

Advantages:

- strong locality;
- good parallelism;
- powerful for very large problems.

Disadvantages:

- front assembly;
- contribution blocks;
- more complicated scheduling and memory planning;
- substantially larger implementation effort.

This is a possible future alternative, but not the recommended starting point.

### Markowitz-style pivoting/elimination

Selects pivots partly according to expected fill, often using row/column nonzero counts.

This can control fill effectively, but tightly couples pivoting, active-matrix structure, and ordering.

It is less compatible with the clean BUCHAR split between reusable structural analysis and value-dependent factorization.

## 10. SuperLU provider

SuperLU should be an optional provider behind the same neutral ABI.

Its roles are:

- mature sparse LU implementation;
- independent numerical reference for BUCHAR Native;
- alternative backend for difficult matrices;
- performance comparison target;
- regression oracle during native-solver development.

The adapter owns all SuperLU-specific types and calls.

BUCHAR source must never expose:

- `SuperMatrix`;
- SuperLU function names;
- SuperLU status codes;
- SuperLU-specific ordering or pivoting enums.

If SuperLU prefers CSC-like internal storage, the adapter performs the CSR conversion privately during structural analysis.

The conservative fixed-pattern reuse semantics should be used. Backend-specific reuse modes that additionally depend on previous numerical values must not weaken the BUCHAR contract.

## 11. Intel oneMKL PARDISO provider

Intel PARDISO should be the optional high-performance proprietary provider.

It maps naturally to the BUCHAR lifecycle:

```text
direct_analyze_into   → PARDISO analysis phase
direct_factor_into    → PARDISO numeric factorization phase
direct_solve_into     → PARDISO solve phase
```

PARDISO directly accepts CSR, which makes it especially compatible with BUCHAR's canonical sparse representation.

The adapter owns:

- PARDISO handles;
- `iparm` configuration;
- matrix-type selection;
- thread configuration;
- Intel status translation;
- index-width adaptation;
- provider-specific memory.

None of these concepts should enter the BUCHAR language API.

The adapter must configure PARDISO so that BUCHAR's fixed-pattern analysis-reuse contract remains valid.

## 12. Neutral provider ABI

The external provider ABI should be a narrow, versioned C interface.

Conceptually:

```c
struct buchar_direct_provider_v1 {
    uint32_t abi_version;
    uint32_t struct_size;

    uint64_t capabilities;
    uint64_t supported_domains;
    uint64_t supported_index_widths;

    status (*analyze)(...);
    status (*factor)(...);
    status (*solve)(...);

    void (*release_analysis)(...);
    void (*release_factor)(...);
};
```

The ABI should expose observable capabilities, not implementation techniques.

Appropriate capability concepts include:

- LU;
- LLT;
- LDLT;
- QR;
- real64;
- complex128;
- 32-bit/64-bit indices;
- multiple right-hand sides;
- transpose solve;
- fixed-pattern reuse;
- thread control.

Do not expose implementation properties such as `supernodal`.

No C++ type, STL object, exception, vendor structure, or BUCHAR ARC payload should cross the external ABI.

## 13. Resource ownership

Conceptually:

```text
BucharDirectProvider
    identity
    capability table
    function table
    module lifetime

BucharDirectAnalysis
    provider reference
    factor class
    matrix extents
    pattern identity/hash
    provider-owned analysis handle

BucharDirectFactor
    provider reference
    associated analysis
    provider-owned factor handle
```

External provider modules must remain loaded while any analysis or factor created by them exists.

Provider allocations must be released by the same provider. Memory must not be allocated in one CRT/module and freed in another.

All creation operations are failure-atomic.

## 14. Status model

All backend statuses must be translated into BUCHAR-neutral numerical results.

A BUCHAR program should see concepts such as:

```text
success
singular
not_positive_definite
invalid_input
allocation_failure
provider_unavailable
provider_incompatible
provider_capability_missing
```

It must not depend on:

```text
SuperLU info
PARDISO error
vendor-specific pivot codes
```

Raw backend codes may be retained internally for diagnostics.

## 15. Provider-selection policy

The recommended default is:

```text
native
```

meaning BUCHAR Native is always used.

This gives deterministic numerical behavior independent of which optional DLLs happen to be installed.

Additional policies may include:

```text
auto
    use the configured compatible external provider if available;
    otherwise use BUCHAR Native

required(provider)
    require the selected provider;
    return a structured provider error instead of falling back
```

A large sparse problem should never silently fall back to the old dense reference implementation.

The dense reference implementation remains useful for:

- deterministic contract tests;
- very small systems;
- debugging;
- comparison.

It is not the production sparse fallback once BUCHAR Native exists.

## 16. Deployment model

The normal BUCHAR-generated executable contains the BUCHAR-native solver:

```text
simulation.exe
```

No external solver library is required.

Optional provider packs are application-local:

```text
simulation.exe

providers/
    superlu/
        buchar_direct_superlu_v1.dll
        required SuperLU runtime files
        provider.json
        licenses/

    onemkl/
        buchar_direct_onemkl_v1.dll
        required oneMKL runtime files
        provider.json
        licenses/
```

Provider discovery must be explicit and deterministic.

Do not scan:

- the current working directory;
- ambient `PATH`;
- arbitrary registry locations;
- compiler directories.

The runtime should inspect only approved absolute locations and executable-relative provider directories.

## 17. Licensing strategy

The architecture deliberately separates licensing domains.

### BUCHAR Native

The native solver is fully project-owned and can be distributed under the chosen BUCHAR open-source license.

It must not depend on an external numerical package.

### SuperLU

SuperLU remains a separately audited optional dependency/provider.

Only the required components should be packaged, with their applicable notices and license requirements.

### Intel oneMKL PARDISO

The Intel provider remains a proprietary optional distribution.

The BUCHAR adapter is project-owned; Intel supplies the numerical runtime under Intel's redistribution terms.

The normal BUCHAR compiler and generated application remain independent of oneMKL.

## 18. Validation strategy

The three-provider architecture enables strong differential testing.

For the same system:

```text
A, b
 │
 ├── BUCHAR Native → x_native
 ├── SuperLU       → x_superlu
 └── PARDISO       → x_pardiso
```

Validation should compare:

```text
||A x - b||
```

rather than require bit-identical factors or solutions.

The neutral contract test suite should cover:

- correct solutions;
- singular matrices;
- pivot failures;
- repeated numeric factorization with one fixed pattern;
- multiple right-hand sides;
- deterministic cleanup;
- allocation failures;
- provider loading/unloading;
- provider capability mismatch;
- explicit single-thread operation;
- 64-bit index behavior.

SuperLU is particularly valuable as an independent oracle while the BUCHAR-native solver evolves.

## 19. Conclusions

1. **BUCHAR should own a genuine production sparse LU implementation.**
2. **Gilbert–Peierls-style simplicial LU is the recommended first architecture.** It keeps the algorithm understandable, works naturally with immutable CSR input, avoids maintaining a mutable sparse Schur complement, and provides reusable structural machinery.
3. **The native solver should evolve toward a supernodal implementation**, not be replaced by a separate solver API.
4. **SuperLU should remain an optional mature open-source provider and validation backend.**
5. **Intel oneMKL PARDISO should be the optional high-end optimized provider.**
6. **All providers must implement one neutral, coarse-grained analyze/factor/solve ABI.**
7. **CSR remains BUCHAR's only required public sparse computation format.** CSC, supernodes, fronts, and vendor data structures are private backend concerns.
8. **Structural analysis and numeric factorization remain separate.** Pattern-only information is reusable; numerical pivoting and factors are not.
9. **BUCHAR Native should be the deterministic default provider.** Optional provider availability must never silently change normal numerical behavior.
10. **The ordinary BUCHAR distribution remains self-contained and open-source**, while external providers can be distributed independently under their own licensing and deployment requirements.

The resulting architecture gives BUCHAR both numerical independence and access to established high-performance solver ecosystems without coupling the language itself to any vendor.
