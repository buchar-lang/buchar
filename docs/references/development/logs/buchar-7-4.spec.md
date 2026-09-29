<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-4 - structured stdlib layout

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, no gates.** DG-7-4-A through DG-7-4-E are resolved (A2, B4, C1,
D1, E2, decided 2026-09-10); their rationale is in
`docs/languages/buchar/design_visions_and_plans.md` under *Modules and the
standard library*, and the outcomes are restated below with what each one moved
out of this phase.

`languages/buchar/stdlib/` stops being one flat directory of 15 files and
becomes the subject tree this document proposes. Two of the resolutions ship as
their own phases, because each is a mechanism this relocation does not need in
order to be correct:

| Phase | Carries |
| --- | --- |
| **BUCHAR/7-4** (this) | the relocation, the taxonomy, and subdirectory lookup within the existing root |
| **BUCHAR/3-12** | dotted module paths - `import physics.units.si_units;` (DG-7-4-A = A2) |
| **BUCLE/MODPATH-1** | module search roots and `-I`/`--module-path` (DG-7-4-B = B4) |

Sequence: 7-4, then 3-12, then MODPATH-1. The two successors both rewrite
`resolve_module`, and 3-12 reduces the lookup to a direct path join, so
MODPATH-1 multiplies a join over several roots rather than a recursive walk.

One consequence worth stating plainly: 3-12 deletes this phase's recursive walk
and its ambiguity diagnostic, because once the path is the name there is nothing
to search for. Those roughly twenty lines are the price of 7-4 leaving the tree
green on its own rather than the relocation and the naming change landing as one
larger phase - a trade this specification takes deliberately, not an oversight.

## What is asked

1. Move the physical-units infrastructure to `stdlib/physics/units/`.
2. Move dense linear algebra and sparse matrices to `stdlib/math/`.
3. Treat the Wolfram Language packages under `local/wolfram/packages/` as
   candidate future BUCHAR modules, and let their subject structure inform the
   tree rather than designing the tree for today's 15 files.
4. Survey how the compiler resolves an `import` and propose alternatives that
   support modules in subdirectories.
5. Record the analysis as this phase.

## The move itself touches almost nothing

Four independent checks, all run against this worktree:

- **No build wiring.** `stdlib` appears in no `CMakeLists.txt` and no
  `cmake/*.cmake`. It is not installed, copied, globbed, or listed.
- **No generation index.** `languages/buchar/manifest.json` and
  `languages/buchar/generated_files.json` contain zero `stdlib` records. The
  `.bu` files are hand-written data the compiler reads at compile time, not
  compiler inputs and not generator products, so no `gen`/`submit` cycle is
  implicated.
- **One resolution site.** Exactly one line in the whole tree builds a stdlib
  path: `languages/buchar/sem/src/module_resolution_pass.cpp:1047`.
- **No golden names a stdlib module's file or link identity.** No
  `tests/**/expected*` file contains the substring `stdlib`, and none contains
  `__buchar.module`. The only `import` lines echoed inside a golden
  (`t864`, `t865`, `t869`) name case-local modules.

So relocating the files and editing one C++ line is the entire mechanical
change. 61 case directories (63 `.bu` files) import a stdlib module by name,
and this phase edits none of them: names stay flat until `BUCHAR/3-12` gives
them paths, which is why the relocation can land on its own.

## The resolution site, as it reads today

```cpp
const fs::path sourceDir = fs::path(sem.sourceFilePath).parent_path();
const fs::path stdlibDir = fs::current_path() / "languages" / "buchar" / "stdlib";

fs::path file = sourceDir / (name + ".bu");
if (!fs::exists(file)) file = stdlibDir / (name + ".bu");
```

Two candidates, in order: beside the importing file, then one fixed directory.
`resolve_module` recurses depth-first through each loaded module's own
`import` chain, memoises by name in `resolved`, and reports `module not found`,
`circular dependency`, or `failed to parse module` positioned on the `import`
that asked.

PASCALLI's unit resolution
(`languages/pascalli/sem/src/module_resolution_pass.cpp:677`) has the source
directory only and no library root at all, so anything built here as a
language-neutral facility has a second consumer waiting.

## Findings that constrain the design

**F1 - the library root is relative to the process working directory.**
`fs::current_path()` is the base, so `import sparse;` resolves only when
`bucle` is invoked from a directory that has `languages/buchar/stdlib/`
beneath it. This is documented twice as a caveat in
`docs/howto/enable_external_direct_solvers.md` (the "Compiling" section and the
troubleshooting table) and it is load-bearing in three runners, each of which
compiles with `cwd` pinned to the repository root: the harness process helpers
in `tests/harness/bucle_harness/`, `tests/providers/check_direct_providers.py`,
and `benchmarks/buchar/linear_solve/run.py`. A user compiling from
`local/playground/buchar/` gets `module not found: sparse`. Reorganising the
tree is the natural moment to fix this, and fixing it is what makes a
`stdlib` tree usable outside this repository at all.

**F2 - the module name is a link identity, and dots in it are already safe.**
`module_owned_link_name` (`languages/buchar/lowering/src/lower_ops.cpp:418`)
emits `__buchar.module.<len>.<module>.<len>.<role>.<len>.<name>` for every
exported function, global, and lifecycle entry point. Because each component is
length-prefixed the spelling stays injective for *any* module string, so a
dotted path needs no new mangling. The comment above it justifies injectivity
partly by "dots cannot occur in BUCHAR identifiers"; that clause becomes stale
under a dotted-path scheme and must be corrected to rest on the length prefixes
alone, which is what actually carries the property.

**F3 - imports are not transitive, so there is no aggregator module.**
`t607_derive_module_import_not_transitive` asserts that a name exported by a
module reachable only through someone else's `import` does not resolve. BUCHAR
also has no re-export form. A `stdlib/math/math.bu` that imported and forwarded
its neighbours is therefore not expressible, and Wolfram's `Init.wl`
autoloaders have no counterpart. **The file granularity of the tree is exactly
the import granularity a user must write**, which argues for a small number of
substantial modules over many small ones.

**F4 - the AST assembler cannot build a dotted name into a string field.**
`module_name` is a string field set by one immediate `SETA module_name $`
(`languages/buchar/grammar/modules/buchar_declarations.bgsyn:123`). The
instruction set (`docs/references/frontend/ast_assembler_instruction_set.md`,
section 7) has `CREATE`, `PUSH`, `POP`, `DUP`, `SWAP`, `OVER`, `SETA..SETD`,
`SETNODEA..D`, token ops, and logging - and **no string append or concatenate**.
A multi-segment path must therefore be built as a segment-node chain, the
linked-list shape already used by `<grouped_names_after_first_comma>`, with the
join performed in semantics. That in turn moves the consumers: `module_name` is
read today by the formatter (`languages/buchar/fmt/buchar_fmt.json:69`,
`languages/buchar/fmt/src/buchar_formatter.cpp:2041`), the semantic import
collector (`json_hooks.cpp:119`), the Symbolic VM's alias handling
(`symbolic_pass.cpp:6887`, `:6983`, `:7014`), lowering
(`buchar_lower.json:605`, `lowering_engine.cpp:390`), and the AST definition
(`buchar_ast.json:20`). This is the real cost of a dotted path, and it is a
vertical-contract change, not a grammar tweak.

**F5 - a module's declared name must equal its file's basename.**
`validate_module_structure` rejects a mismatch between `module X;` and the
imported spelling, and the file is found as `<name>.bu`. Under a dotted scheme
the declaration becomes `module physics.units.si_units;` and the check becomes
name-to-path rather than name-to-basename.

**F6 - the short handle already exists.** `BUCHAR/3-10` shipped
`import <module> as <alias>;` with qualified-only access and collision
diagnostics. A long path is not a usability problem at the use site, only at
the import line: `import physics.units.si_units as si;` then `si.meter`.

**F7 - flat names will collide, and the Wolfram inventory shows where.**
Today's 15 names are collision-free by luck. The candidate inventory below
contains, as natural file names, `grid`, `heap`, `solve`, `waves`, `signal`,
`scheme`, `properties`, `core`, and `general` - several of them twice across
different subjects. A flat global namespace over roughly 40 further modules is
the thing the folder tree is being introduced to avoid, and it does not avoid
it unless the name follows the folder.

**F8 - the migration cost of a naming change only grows.** Renaming module
identities costs 63 `.bu` edits today and zero golden updates. Every stdlib
module added before that decision adds to the first number, and every program
written outside this repository adds to it invisibly. The cost curve is the
strongest argument in DG-7-4-A and it points one way.

## The Wolfram inventory, classified

Nine packages, 116 files, roughly 27,000 lines of Wolfram Language, all using
the two-level `Package`Subpackage`` context convention - itself a precedent for
folder-plus-file naming.

| Package | Subject | Representative exports |
| --- | --- | --- |
| `WettechTools` | general numerics and utilities | `WTIntegrate` with Gauss/GaussLegendre/GaussChebyshev/Romberg/Simpson/Trapezoidal quadratures; `BinaryHeap*`; `SplineInterpolate`; `WTMinimizeQuadraticInterpolation`; `GenerateNonparametric*Fit`; `DiscreteSignal*`; `ZipGet`/`ZipPut`; `ToMatlab`; `WTSum`/`WTFixedPoint` |
| `FDM` | finite-difference discretisation and solvers | `GenerateRegularGrid3D`, `DeformGrid3D`, `GenerateSchemes`, `GenerateBDFApproximationFunction`, `NewtonNonlinearSparseSystemSolve`, `BroydenPolynomialSolve`, `GaussSeidelLinearSolve`, `SparseJacobian`, `StationarySolver` |
| `OSM` | ordinary differential equations | `EulerODESolver`, `BoundaryODESolver`, truncation-accuracy controls |
| `GeometricalOptics` | optics | `RayTracingSolve`, `WavefrontExplicitSolve`/`WavefrontFastMarchingSolve`/`WavefrontSchroedingerSolve`, `RadonStraightLine`, `FilteredBackProjectionCurvilinear`, `ZernikeBasisPolar`, matrix filters and gradients |
| `PhysicalProperties` | crystal physics | 95 point-group symmetry operators; `ElasticStiffnessTensor`, Voigt index conversion, `PiezoelectricCoefficientsTensor`; `MaterialAg`/`Au`/`KDP`/`RDP` datasheets |
| `ChemicalEngineering` | reaction kinetics | `GenerateChemicalSystemDifferentialEquations`, and quantity units `molpcm`, `persec`, `vscon` |
| `FreeFemLink` | external FEM code generation | `FreeFemBuildMesh` and about 100 option symbols, four `Generate*ToFreeFemCodes` emitters |
| `LocalData` | machine-local data and path registry | `GetLocalData`, `LoadGlobalData`, `Paths` |
| `ExtraGraphics` | 3D plotting | `PlotElasticWires3D`, `PlotElasticSurface3D` |

Three of these do not map onto stdlib modules at all, and saying so is part of
the design rather than a caveat:

- **Symbolic manipulation is already a language feature, not a library.**
  `WettechTools/manipulations.wl` (collect, coefficient, simplify, trig
  reduction, real/imaginary parts) and `solve.wl` (`SeriesSolve`) correspond to
  shipped Symbolic VM operators - `@collect`, `@coefficient`, `@simplify`,
  `@expand`, `@series`, `@solve`, `@integrate`, `@d`. They are compile-time
  operators on the VM, so their BUCHAR counterpart is already there and no
  stdlib file is wanted.
- **The parametric FDM packages are metaprogramming.**
  `FDM/LinearParametric.wl`, `NonlinearParametric.wl`, and
  `FastDiscretization.wl` compile an equation into a function. Their BUCHAR
  counterpart is `derive`/`expr` plus generated code, not a runtime module, so
  they do not become `stdlib` files in their present form.
- **Presentation and notebook-host packages have no target.**
  `ExtraGraphics`, `LegendTools`, `EpilogTools`, `DisplayTools`,
  `HTMLProgressView`, and `LocalData` depend on a notebook front end or a
  machine-local registry that BUCHAR has no equivalent for.

Everything else is expressible with what BUCHAR ships. Function types and
function values (`type FloatFn = def(float) -> float;`) carry the integrand,
residual, and right-hand-side arguments that quadrature, root finding, and ODE
integration need; `sparsematrix` and the iterative/direct solver surface carry
the FDM assembly; records, enums, tuples, and the collection family carry the
rest. `zipio` is the one candidate needing new runtime support (a compression
fragment) rather than new BUCHAR source.

## Proposed tree

Bare file names are today's modules relocated unchanged; annotated ones are
candidate future modules with their Wolfram origin. Nothing outside the
`physics/units/` and `math/` moves is part of this phase's implementation.

```
languages/buchar/stdlib/
  math/
    linalg.bu                 # relocated
    sparse.bu                 # relocated
    quadrature.bu             # WettechTools/numinteg
    roots.bu                  # FDM/NonlinAlgebra, WettechTools/solve
    optimize.bu               # WettechTools/Minimizations
    interp.bu                 # WettechTools/Interpolations
    ode.bu                    # OSM
    special.bu                # GeometricalOptics/ZernikeTools
    stats.bu                  # WettechTools/NonparametricFitting
    signal.bu                 # WettechTools/DiscreteSignals
  physics/
    units/
      si_prefixes.bu          # relocated
      si_units.bu             # relocated
      cgs_units.bu            # relocated
      gaussian_cgs_units.bu   # relocated
      abs_fps_units.bu        # relocated
      grav_fps_units.bu       # relocated
      conv/
        abs_fps_grav_fps_conv.bu   # relocated
        abs_fps_si_conv.bu         # relocated
        cgs_abs_fps_conv.bu        # relocated
        cgs_grav_fps_conv.bu       # relocated
        cgs_si_conv.bu             # relocated
        gaussian_cgs_si_conv.bu    # relocated
        grav_fps_si_conv.bu        # relocated
    tensors.bu                # PhysicalProperties/TensorTools
    crystal.bu                # PhysicalProperties/Crystalography
    waves.bu                  # WettechTools/waves
    materials/
      ag.bu au.bu kdp.bu rdp.bu    # PhysicalProperties/Datasheets
  pde/
    grid.bu                   # FDM/Grid
    scheme.bu                 # FDM/Schemes, BDF
    fdm.bu                    # FDM/Explicit, Stationary*
  optics/
    rays.bu                   # GeometricalOptics/RayTracing
    wavefront.bu              # GeometricalOptics/Wavefront
    tomography.bu             # GeometricalOptics/Tomography
    imaging.bu                # GeometricalOptics/ImageTools
  chem/
    kinetics.bu               # ChemicalEngineering/ReactionKinetics
  data/
    heap.bu                   # WettechTools/BinaryHeap
  io/
    matlab.bu                 # WettechTools/ToMatlab
    comsol.bu                 # WettechTools/ComsolPostprocessing
    freefem.bu                # FreeFemLink
    zip.bu                    # WettechTools/zipio (needs a runtime fragment)
```

Two properties of this shape are deliberate. Filenames are unchanged for every
relocated file, so no `module X;` declaration and no `import X;` in any test or
benchmark is touched by this phase. And the depth stays at two levels except
for `physics/units/conv/` and `physics/materials/`, which mirrors the Wolfram
two-level convention the sources already use - and which becomes the dotted
path each module answers to under 3-12.

## Resolved gates

The reasoning belongs to `design_visions_and_plans.md`; what follows is the
outcome and where each one is implemented.

| Gate | Resolution | Implemented by |
| --- | --- | --- |
| **A** - does a module's name follow its folder? | **A2** - dotted paths. `import physics.units.si_units;` loads `physics/units/si_units.bu`, which declares `module physics.units.si_units;`. F7 (colliding basenames) and F8 (a migration cost that only grows) carried it. | `BUCHAR/3-12` |
| **B** - how is the library root found? | **B4** - an ordered root list: repeatable `-I`/`--module-path`, then `BUCLE_MODULE_PATH`, then `--languages-dir`, then the compiler's installation, then the working directory. Closes F1. | `BUCLE/MODPATH-1` |
| **C** - how are subdirectories enumerated? | **C1** - the tree is the authority. No index file, no compiled-in subdirectory list. | this phase, then simplified away by 3-12 |
| **D** - is the taxonomy right? | **D1** - `math`, `physics`, `pde`, `optics`, `chem`, `data`, `io`. Subjects, because F3 means a folder name is read at every import line. | this phase |
| **E** - do the bridges get their own folder? | **E2** - `physics/units/conv/`. | this phase |

Under C1 this phase searches each root recursively, first match wins, and
rejects two files sharing one basename with a source-located error on the
`import`. That last part is not optional: today's single flat directory cannot
hold two files with one name and a tree can, so C1 without the ambiguity error
would be strictly worse than the status quo. 3-12 then replaces the walk with a
direct join and the diagnostic becomes unreachable.

## Work

1. Relocate the 15 files into `math/` and `physics/units/[conv/]`, preserving
   history. No file content changes: every `module X;` and every `import X;` is
   already correct, and stays correct until 3-12 gives them paths.
2. Replace the single-candidate lookup in
   `languages/buchar/sem/src/module_resolution_pass.cpp` with: the importing
   file's directory first, then a recursive search of the existing root,
   reporting an ambiguous basename as a source-located error on the `import`.
   The root stays `fs::current_path() / "languages" / "buchar" / "stdlib"`;
   MODPATH-1 is what changes where roots come from.
3. Correct the stale "dots cannot occur in BUCHAR identifiers" clause in
   `module_owned_link_name`'s comment to rest on the length prefixes. 3-12 is
   what makes the clause false, but the comment is wrong about *why* the
   property holds today, so the fix belongs wherever it is cheapest.
4. Documentation: `docs/languages/buchar/grammar/includes_and_modules.md`,
   `docs/languages/buchar/runtime/units_and_linkage.md` (its flat file list),
   `docs/languages/buchar/overview/source_map.md` (the `stdlib` row), and the
   skip text in
   `tests/buchar/cases/compile/t59_import_not_found/harness.skip`, which states
   the search rule verbatim. The working-directory caveat in
   `docs/howto/enable_external_direct_solvers.md` stays true until MODPATH-1
   and is that phase's to remove.
5. The BUCHAR-7 standing constraints in `docs/todo.md` name
   `stdlib/linalg.bu` and `stdlib/sparse.bu`; both paths move here.
6. New cases: a module resolved from a subdirectory; an ambiguous basename
   rejected with a source-located diagnostic; and a source-directory module
   shadowing a stdlib module of the same name, which is existing behaviour that
   nothing asserts today.

## Validation

- `python tests/harness/test.py run buchar compile --strategy parity --jobs auto --build dev`
  in full: the resolution pass runs in both modes, and the 61 importing case
  directories are the regression surface for the move.
- `python tests/harness/test.py run buchar frontend --strategy parity --build dev`
  - unchanged, and the gate that catches a stray grammar edit.
- `python tests/providers/check_direct_providers.py` and
  `python benchmarks/buchar/linear_solve/run.py`: both compile programs that
  `import sparse;` from the repository root, so both prove the relocated file is
  still found.
- Stable-tree hardcoded run, `python tests/docs/validate_agent_docs.py`, and
  `git diff --check`.

No PASCALLI or BUBAS run is required: this phase touches only BUCHAR's own
resolution pass and no shared infrastructure. MODPATH-1, which adds a
`sem::Context` field, is where that obligation appears.

## Out of scope

Writing any new stdlib module; converting any Wolfram package; dotted module
paths (`BUCHAR/3-12`); root discovery and `-I`/`--module-path`
(`BUCLE/MODPATH-1`); dropping the now-redundant `_conv` filename suffix, which
is cosmetic and belongs with 3-12 if it happens at all; and a compression
runtime fragment for `io/zip.bu`.
