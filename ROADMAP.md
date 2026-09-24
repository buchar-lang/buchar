<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Roadmap

What works today, what is known to be missing, and what order the missing
things are being done in. No dates: this is one maintainer's project, and a
date would be a guess presented as a commitment.

The working queue that drives day-to-day development is not published. This
page is derived from it and is the public statement; where the two ever
disagree, this one is stale and an issue is the way to say so.

## Where the project is

**Pre-release.** Everything below compiles, runs and is covered by tests in
this repository, and none of it has been released as a binary yet. The first
milestone is a BUCHAR compiler release: a `buchar.exe` with its runtime,
standard library and documentation, installable on a Windows machine that has
no development toolchain on it. Work that does not serve that milestone is
deliberately not being scheduled.

Two consequences are worth stating plainly. Until there is a release, the way
to use BUCHAR is to build it from this repository - see
[`README.md`](README.md). And until there is a release, nothing here is
promised to be stable: the language surface, the diagnostics and the file
formats can still change, and a change that improves the language will be
preferred to one that preserves an unreleased spelling.

## What works today

The claims below are the ones the test corpus makes. Every language feature
named here has active cases with recorded expected output, and every program in
[`examples/`](examples/) is required to compile and run by a checker of its own.
The
authoritative syntax reference is
[`docs/languages/buchar/overview/buchar_ai_guide.md`](docs/languages/buchar/overview/buchar_ai_guide.md),
which is generated from those cases rather than written beside them.

### The compiler

- Native x64 Windows executables through LLVM, and in-memory execution of the
  same program through the LLVM JIT without writing an object file.
- Two compilation modes over one language description - one interpreting the
  description, one compiled from generated C++ - checked against each other
  case by case. A feature is accepted only when both agree.
- Separately compiled modules with cycle detection, and a standard library
  found without options.
- Optimisation levels, link-time optimisation, and a heap-leak diagnostic that
  reports each unfreed allocation with a backtrace.
- A compiler that can name itself and does not name its builder. `--version`
  states the version, the commit it was built from and the LLVM behind it; the
  binary carries no path from the machine that produced it, so two builds of
  one commit from two directories agree byte for byte.

### BUCHAR, the language

- Declarations (`let`, `var`, `expr`), type inference, functions with `ref` and
  `own` parameter modes, tuple returns, function values, and `match`.
- Signed and unsigned integers at four widths each, floats, complex, `bool`,
  `char`, strings and fixed-capacity strings, records, enums, variants, and
  type aliases.
- Static arrays, dynamic arrays, lists, sets, associative maps, non-owning
  strided views, vectors and matrices, and sparse arrays and matrices.
- Automatic reference counting for every heap-owning value, with the balance
  checked by the test suite rather than assumed.
- Physical dimensions in the type system: base and derived dimensions, unit
  systems (SI, CGS, Gaussian CGS, absolute and gravitational FPS) with
  conversions between them, prefixes, and dimension checking through arithmetic,
  powers, and the mathematical functions. A dimension error is a compile error
  with a source location, never a run-time surprise.
- A symbolic virtual machine that runs while the compiler runs:
  differentiation, simplification, series, substitution, solving, integration,
  factoring, replayable `derive` recipes, and rendering to text or LaTeX. Its
  results are folded into the program as ordinary values, so nothing symbolic
  survives into the executable.
- Numerical work: dense and sparse linear algebra, iterative and direct sparse
  solvers with reusable factorisations, and an optional adapter for an external
  direct solver.
- Text and binary file formats, including a self-describing byte-exact binary
  format, record streams, and row-at-a-time text.

### The other two languages

PASCALLI is a Pascal-shaped language and BUBAS a ZX-Spectrum-flavoured Tiny
BASIC. Both compile and run, and both exist to keep the shared infrastructure
general - a facility that only ever served BUCHAR would not be infrastructure.
Neither is a shipping product, and completing either as a language is not on
the release path.

## What is known to be missing

### Before the first release

- **The install suite.** An installable image, a portable archive and a Windows
  installer, validated on a machine with no toolchain, together with the
  documentation set a BUCHAR author reads and the editor support that should
  arrive with it. This is the substance of the release and most of the
  remaining work.
- **Magnitude builtins over a dimensioned quantity.** `abs`, `abs2` and `norm`
  do not yet accept a dimensioned quantity, although `min` and `max` do.
- **Exact rational constants in the symbolic VM.** Numeric quotients fold to
  floating point as they are formed, so a result that is exactly `1/(3h)` is
  reported as `0.3333333333333333 / h` and exact verification is not possible.

### After the first release

These are recorded, specified where a finding needed writing down, and
deliberately not scheduled until a release exists.

- **Language surface.** A conversion-initializer shorthand, typed `with`
  bindings, first-class lazy selections, and adopting insertion for collection
  elements.
- **Interchange formats.** Self-describing rank-N dense text, sparse
  coordinate text, Matrix Market and NPY, and a decision about HDF5. The
  existing text and binary formats name these in their own diagnostics, so
  users are already pointed at the gap.
- **Diagnostics.** A non-fatal diagnostic channel - warnings, in other words -
  which the compiler does not have today: a diagnostic is either fatal or
  absent.
- **Debug information.** Source-level debug information for a debugger. A
  compiled BUCHAR program is currently debuggable only at the machine level.
- **Performance.** Linear-time traversal of stored entries in a compressed
  sparse row, and the transparent-address lowering work it belongs to. This is
  recovery of speed, not of correctness.
- **PASCALLI and BUBAS completeness.** Nested procedures with static links, and
  error recovery.
- **Two parity gaps in the compiler's own infrastructure.** A syntax-only check
  that behaves differently in the two compilation modes, and two modes that
  differ on whether to continue after a failing pass - which changes the set of
  diagnostics one program produces. Both are written up with the measurement
  that found them; the second has no test covering it yet, and writing one is
  part of the work.

## How the work is run

Every change lands on its own branch, against a written specification, and
leaves a dated log under
[`docs/references/development/logs/`](docs/references/development/logs/) saying
what it built and what it validated. Architectural decisions are written down -
the options, the trade-offs, the choice and the reasons - before they are
implemented, and the rejected options are kept. If you want to know why
something is the way it is, that record is the answer, and
[`docs/visions.md`](docs/visions.md) is where the reasoning lives.

Contribution is not open yet: the contribution terms are still being settled.
Until they are, an issue describing a defect or a question is welcome and a
pull request cannot be accepted.
