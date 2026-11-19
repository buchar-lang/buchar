<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Provenance

Where this code came from, and what can be checked rather than taken on trust.

A provenance statement is usually a paragraph asserting good intentions. This
one is mostly a set of pointers, because the repository already holds the
evidence and a pointer to evidence is worth more than an assertion. Each
section below names something a reader can open and verify.

Nothing here is a legal opinion. A pre-release audit of this repository was
carried out in September 2026; its findings shaped this page, and the sections
it could not close from inside the repository are named as such.

## 1. Authorship

**One author, from the first commit.** All 1,013 commits carry a single author
at one personal address, and the history begins on 2025-08-05. Every part of
this repository that is not the work of another author is held by Pavel Mokrý,
the natural person. [`COPYRIGHT`](COPYRIGHT) states it and explains why the
development-initiative name that appears through the history is not, and was
never, a holder of rights.

**AI tools were used throughout, and the history says so.** 182 commits carry a
`Co-Authored-By` trailer naming an assistant. [`AI_USAGE.md`](AI_USAGE.md) is
the policy and explains what that trailer does and does not mean, which matters
because its ordinary reading is not the one intended.

## 2. The decision record, which is contemporaneous

This is the part of the record that cannot be reconstructed after the fact, and
therefore the part worth most.

- **Architectural decisions were written before they were implemented.**
  The [decision record](docs/decisions/readme.md), one home per subject and
  per language, carries them as decision gates: the question, the options
  considered, the one chosen, the reasons, and the options rejected with why.
  They were written to decide, not to justify.
- **Every completed phase left a dated log**, one file per phase under
  [`docs/references/development/logs/`](docs/references/development/logs/),
  each naming its commit, what was built, what was validated, and what risk
  remained. A log is never rewritten after its phase closes; an old one is
  allowed to say what was believed at the time.
- **The review discipline is itself checked in**, at
  [`AGENTS.md`](AGENTS.md), and predates any decision to publish.

## 3. Third-party code, in full

Three vendored libraries, and the list is complete:

| Item | Where | Licence |
| --- | --- | --- |
| nlohmann/json | `third_party/nlohmann/json.hpp` | MIT, with its notice beside it |
| cxxopts | `third_party/cxxopts/cxxopts.hpp` | MIT, with its notice beside it |
| LLVM libc, the elementary functions, at `llvmorg-22.1.8` | `third_party/llvm-libc/` | Apache-2.0 WITH LLVM-exception, with its licence beside it |

Everything else a user receives arrives at build or link time rather than in
this tree. [`NOTICE`](NOTICE) states what a redistributed compiler binary
contains - LLVM, LLD, libc++, libunwind, the compiler-rt builtins and the
mingw-w64 runtime, all statically linked - and
[`NOTICE-COMPILED-PROGRAM.txt`](NOTICE-COMPILED-PROGRAM.txt) states the shorter
list a compiled program contains.
[`docs/legal/compiler-output.md`](docs/legal/compiler-output.md) explains why
the two lists differ. `tests/runtime/check_license_notices.py` verifies both
against the files a build actually stages, rather than against the intention
behind them.

**One part of LLVM is vendored, and it is named.** LLVM libc's double-precision
elementary functions - 158 files of its `src/` and `hdr/` trees, exactly the
closure the functions need - are copied unmodified into `third_party/llvm-libc/`,
whose `README.md` records the tag, the archive and its SHA-256, and how the file
set was chosen. They are compiled into every program as its runtime's
elementary functions and into the compiler for constant folding
(`BUCLE/RUNTIME-15-LIBM`, DG-7-23-A and -B in [`docs/decisions/runtime.md`](docs/decisions/runtime.md)).
Their licence is this project's own, so the promise
[`NOTICE-COMPILED-PROGRAM.txt`](NOTICE-COMPILED-PROGRAM.txt) makes is
unchanged. Otherwise, LLVM and LLD arrive through
`find_package(LLVM REQUIRED CONFIG)` and are used as libraries. Three places
where the code necessarily resembles LLVM's own documentation - the new
pass-manager construction, the three-line LLD driver invocation, and a
link-argument list derived from what `clang -###` emits - are API boilerplate
wholly determined by the interfaces they call, and each is recorded here rather
than hidden.

**No parser generator is involved.** There is no ANTLR, Tree-sitter, bison,
yacc, flex or lemon artefact, runtime or generated output anywhere in the tree.
The frontend notation is `.bg`, a register-machine-annotated recursive-descent
form with no counterpart in any existing generator's action syntax.

## 4. No C runtime or maths routine is reimplemented, and a test enforces it

This is a claim most compilers cannot make, and here it is mechanical rather
than asserted.

The 28 C runtime fragments reach the platform only through
`src/compiler/backend/runtime/fragments/bucle_rt_platform.h`, and
`tests/runtime/check_runtime_fragments.py` holds an explicit allowlist -
`ALLOWED_CRT`, 66 names - of the platform functions a fragment may call. A
fragment that calls anything else fails the check. There is no local `memcpy`,
no `dtoa`, no float formatter and no libm kernel anywhere in this repository;
floating-point output goes through the platform's `%.17g`.

Two published algorithms do appear, both by necessity and both labelled in the
source:

- **CRC-32**, IEEE 802.3 reflected, in `bucle_bud_rt.c`. The comment names
  RFC 1952 section 8 and the PNG specification's Annex D, which place their
  sample code in the public domain. It is the only sensible expression of the
  algorithm.
- **FNV-1a**, twice, as a five-line loop over the algorithm's two defining
  constants. FNV was placed in the public domain by its authors.

The native sparse direct solvers cite the published results they implement -
Gilbert and Peierls for the left-looking LU, and Davis's book and the
corresponding ACM TOMS algorithm for the Cholesky - and implement them
independently of the packages that also implement them. The Cholesky case was
audited in detail: where its earlier header named two LGPL-2.1+ packages, the
two implicated routines were rewritten from the published descriptions and the
citation now names publications rather than source packages.

## 5. The standard library states its own derivation

Every BUCHAR standard-library module carries a `# Derivation:` line in its
leading comment block, and `tests/docs/check_stdlib_provenance.py` refuses to
let one ship without it. The vocabulary is a three-relation allowlist, so a
module that means something the vocabulary has no word for fails and gets the
word added by someone who had to think about it:

- `original.` - nothing else was a source;
- `derived from ...` - a derivative work, with the source and its licence
  named on the spot;
- `independent of ...` - a prior work states the goal and contributed no code,
  and that prior work is named.

16 modules carry a record today. The rule exists because the opposite case was
found in this project's own tree: a file whose header named two LGPL packages,
written years before anyone asked where its code had come from, and by then
nobody could say. A sentence written while the file is being written costs
nothing and is the only artefact that ages well, because it is contemporaneous
rather than reconstructed.

## 6. Generated code needs no provenance claim of its own

92,064 lines of C++ in this repository are generated and submitted - roughly
half of the language implementations by volume. Asking "does the generated code
reproduce third-party code" is the obvious question, and for this repository it
collapses, which is worth stating because the position is a strong one.

All of it derives mechanically from three things:

- **42 templates** under `src/gen/templates/`, all project scaffolding, none
  longer than a page;
- **6,302 lines of emitters** in `src/gen/emit_*.cpp`;
- **the canonical grammar and JSON** under `languages/<lang>/`.

The emitters embed no code blobs: the largest number of raw string literals in
any one of them is six. So **auditing the generated tree means auditing the
templates, the emitters and the canonical inputs - about 7% of the volume - and
the output needs no independent provenance claim at all.** Regeneration is
verified to be idempotent, and both compilation modes - interpreting the
description, and running the generated C++ - are checked against each other
case by case.

## 7. Licence hygiene is checked, not trusted

Three checkers, all standard-library Python, all runnable offline:

| Check | What it verifies |
| --- | --- |
| `tests/docs/check_license_headers.py` | every publishable file carries the SPDX tags its directory's licence calls for |
| `tests/docs/check_stdlib_provenance.py` | every standard-library module carries a derivation record |
| `tests/runtime/check_license_notices.py` | the notices match the files a build actually stages |

Each holds an allowlist rather than a heuristic, so a file kind nobody has
thought about fails and is then classified deliberately.

## 8. What is not closed

Stated plainly, because a provenance page that claims to have closed everything
is the one not to believe.

- **The audit was a repository audit.** Every check was run offline against
  this tree and its history. Nothing was compared side by side against a
  network copy of a third-party project, so "no marker of it was found here" is
  what the findings say, and it is not the same as clearance.
- **The wording has not been reviewed by a lawyer.** The grant, the output
  exception and the trademark policy are drafts by a non-lawyer, and
  `docs/legal/` says so on each page that needs it. The contributor agreements
  are not published until a lawyer has reviewed them.
- **Employment.** The maintainer's position with each employer regarding the
  works named here has been settled in writing.
  [`CONTRIBUTING.md`](CONTRIBUTING.md) explains why the same question is put to
  contributors, and why the corporate form of the agreement is the one that
  matters most.
