<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-22 - the BUCHAR user documentation

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed, gates resolved.** The option analysis and rationale live in
`docs/languages/buchar/design_visions_and_plans.md` per DT4. This file keeps the
implementation outcomes.

## What is asked

BUCHAR's documentation describes the compiler thoroughly and the language for a
reader who already writes it. It does not yet serve the person the language
exists for: a programmer-physicist who wants to compute something. This phase
writes what that reader is missing and gives the user documentation a shape of
its own, separate from the compiler-developer tree it currently shares.

`BUCHAR/INSTALL-1` selects and ships a documentation set (DG-INSTALL-1-H). This
phase authors it. The two are sequenced, not overlapping: INSTALL-1's S1 waits
on this phase for the pages it installs.

## The reader

Writes numerical and physical models; reads a reference to find a signature, a
unit, or the reason a program was refused. Compiles and runs from a shell or
from VS Code. Does not generate language products, read the grammar, or care
which pipeline compiled the program. Comes from Python, MATLAB, or Fortran, so
static typing, explicit mutability, and compile-time dimensional analysis are
the unfamiliar parts - not loops and functions.

## What exists today

Checked against the tree on 2026-09-16.

**Written for this reader.** `overview/language_ai_guide.md` (3202 lines,
governed by the offline, snippet-first contract in
`docs/references/development/language_ai_guide_authoring.md`, so it already
serves a reader with no repository); `reference/linear_algebra.md` (1046);
`reference/finite_differences.md` (274); `buchar_style_contract.md` (136); and
the 35 programs of `examples/buchar/` in six bundles, each stating what it
computes and carrying its expected output as a trailing comment.

**Written for someone else.** `language_contract.md` is the design
specification, carrying labelled future forms and pointers to repository
process. `overview/implementation_status.md`, `tests/known_limitations.md`,
`runtime/units_and_linkage.md`, `runtime/builtin_procedures_and_functions.md`,
and `stdlib_module_tree.md` are developer-framed: they cite canonical JSON,
phase codes, `docs/todo.md`, and modules that do not exist yet. The `ast/`,
`grammar/`, `lowering/`, `semantics/`, and `tests/` subtrees are compiler
internals.

**The index is not an entry point.** `docs/languages/buchar/readme.md` is a flat
list of about 40 links, most of them internals, with no ordering by audience and
no first page to read.

## The gaps

| # | Missing | Why this reader needs it | Evidence it is missing |
| --- | --- | --- | --- |
| 1 | A first page: install, first program, compile and run, where the examples and references are | Nothing tells a newcomer what to do first | No getting-started page anywhere in `docs/` |
| 2 | A `buchar` CLI page | The shipped compiler is the `buchar` cut CLI | `docs/cli/` has `pascalli.md` and `bubas.md`; `compile.md`/`run.md` document `bucle --language` |
| 3 | A units and dimensions reference | The feature that distinguishes BUCHAR from Python, and its library surface is invisible | The stdlib carries 5 unit systems, 24 SI prefixes and 7 conversion bridges; the guide gives dimensions one section and lists none of them |
| 4 | A builtin lookup reference: signature, argument rules, dimension rule, failure | A reference is read by signature, not by narrative | `runtime/builtin_procedures_and_functions.md` is a bare name list citing `buchar_sem.json` |
| 5 | A diagnostics and pitfalls page | A refused program is where a new user stalls | No page in `docs/` catalogues a diagnostic |
| 6 | A statement of current limits, without roadmap | "Can I do X today?" | `implementation_status.md` and `known_limitations.md` both defer to `docs/todo.md` |
| 7 | An examples index for BUCHAR alone | The corpus is the fastest way in | `examples/README.md` also covers PASCALLI, BUBAS, and the test tree |
| 8 | A performance page: `-O`, `--lto`, `--cpu native`, what the runtime inlines | This reader's programs run for hours | Options are documented per-flag in `cli/compile.md`, with no guidance on choosing |
| 9 | A task-shaped symbolic guide: differentiate, expand, solve, compile-time tables, `@dimcheck` | The Symbolic VM is BUCHAR's second distinguishing feature | The guide covers the syntax; no page shows the workflow |
| 10 | A page for the reader arriving from Python, MATLAB, or Fortran | Shortens the unfamiliar part to the parts that are actually unfamiliar | No comparative page exists |

## Deliverables

**Tier 1 - the set `BUCHAR/INSTALL-1` ships.**

1. `getting_started.md` - install location and what is beside the compiler; a
   first program; `buchar run` and `buchar compile --emit exe`; where the
   stdlib, examples, and references are; how to import a module and add a
   module path; VS Code highlighting, linking `docs/editors/vscode.md`.
2. `docs/cli/buchar.md` - on the `pascalli.md` pattern: `lex`, `parse`,
   `compile`, `fmt`, and `run`, including every option the cut CLI exposes and
   the shared-CLI route for `--cpu native` and `-I`/`--module-path`.
3. `reference/units_and_dimensions.md` - the dimensional model as a user meets
   it: `basedim`, `unit`, `prefix`, `rules A -> B`, quantity literals and
   arithmetic, rebasing and `show` scopes, conversion selection, and a table of
   every importable unit system, prefix, and bridge with its import path.
4. `reference/builtins.md` - one row per builtin: signature, argument types,
   which dimension rule it carries (a dimensionless argument, or operands that
   must cancel), return type, and how it fails.
5. `diagnostics_and_pitfalls.md` - the refusals a new user meets, each with a
   minimal program, the message, and the repair. Seed set from the language's
   own traps: dimension mismatch, rank and extent mismatch, `or`/`and` binding
   tighter than comparison, a symbolic expression with formals used without an
   application, a structural argument that is not a literal, and mutation
   without `var`/`ref`.
6. `current_limits.md` - what BUCHAR does not do today, in the present tense,
   with no schedule: general slicing, multidimensional finite-difference
   meshes, supported `@solve` forms, compile-time structural arguments, and
   function values across a module boundary.
7. `examples/buchar/README.md` - the six bundles and 37 programs, by the
   question each answers.

**Tier 2 - beneficial, not release-blocking.**

8. `performance.md` - what `-O` levels change, when `--lto` pays, what
   `--cpu native` trades away, and the measurement loop.
9. `symbolic_workflows.md` - the Symbolic VM by task, drawn from the eight
   `examples/buchar/symbolic/` programs.
10. `coming_from_python_matlab_fortran.md` - the five differences that actually
    bite, each as a before/after snippet.

**Structural work.** Split `docs/languages/buchar/readme.md` into an
audience-ordered index: the user set first, the design contracts second, the
compiler-internal tree last, so the first link a reader meets is the first one
they should open.

## Resolved decisions

- **A1:** new narrative pages live in `docs/languages/buchar/user/`; references
  remain under `reference/`.
- **B1:** `overview/language_ai_guide.md` remains the single syntax authority.
- **C1:** getting started is short and routes into task-shaped references.
- **G2, replacing D1:** handwritten masters own prose and placement; active
  harness cases own BUCHAR snippets and outcomes; a deterministic renderer owns
  emitted Markdown. The migrated guide changes cosmetically only where mixed
  positive/negative blocks must be separated. Every existing guide snippet is
  migrated, and new snippet-bearing user pages use the same mechanism.

The migration audit found five pre-existing guide defects that could not become
passing authorities: `matrix` was used as an identifier although it is a
keyword; `assoc` was described as an unsupported BUD record although the
current semantic predicate accepts it; quoted `@text` mode was described as
invalid although it is accepted; and a symbolic equation declaration was
described as invalid although it is accepted. A callee substitution was also
described as an unchanged result although it is rejected. Those snippets are
corrected to current language behavior; all other rendered guide changes are
the generated notice and positive/negative fence separation.

## Sequencing

S0 resolves the gates. S1 writes Tier 1 in the order above, each page reviewed
against the reader. S2 restructures the index and repairs the links
`BUCHAR/INSTALL-1` needs closed inside the shipped set. S3 writes Tier 2. Tier 1
plus S2 unblocks `BUCHAR/INSTALL-1` S1.

## Validation

- `python tests/docs/validate_agent_docs.py` and `git diff --check`.
- Every generated snippet names an active frontend, compile-success,
  compile-error, or runtime-error case in its master directive. Positive and
  negative snippets occupy separate cases and validate with their declared
  outcome in the Dev build.
- Every relative link in the user set resolves, and no user page links into the
  compiler-internal tree.
- Each new reference is checked against canonical input rather than against
  another document: the units tables against `languages/buchar/stdlib/physics/`,
  the builtin rows against `languages/buchar/sem/buchar_sem.json`.

## Remaining risk

- The units and builtin references restate canonical data, so both can drift
  when the language grows. Whether that is worth a generator is a question this
  phase should answer with its own experience, not in advance.
- `language_ai_guide.md` reads as its name suggests; presenting it to users as
  the language guide is a naming question this phase inherits from
  `BUCHAR/INSTALL-1` and does not settle.
- The examples are not yet proven to compile from an installed tree rather than
  the repository; `BUCHAR/INSTALL-1` S2 covers that, and deliverable 7 assumes
  it.
