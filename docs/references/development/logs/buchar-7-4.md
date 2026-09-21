<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-4 - structured stdlib layout

**Commit:** `7e35b241` (2026-09-11)

`languages/buchar/stdlib/` was one flat directory of 15 files, which is the
shape a growing library outgrows first. It is now a subject tree: `math/` for
`linalg.bu` and `sparse.bu`, `physics/units/` for the six unit systems, and
`physics/units/conv/` for the seven direct conversion bridges. Module lookup
searches the importing file's own directory, then the library root and every
subdirectory beneath it.

A module is still named by its bare filename, so **no `.bu` file changed at
all** - not a `module` declaration, not an `import`, not one of the 63 sources
across 61 case directories that import a stdlib module. All 15 files moved with
identical content, so the change is 15 renames plus one resolver function.

The survey behind the layout is what took the time, and four measurements made
the relocation safe to do mechanically: `stdlib` reaches no `CMakeLists.txt` and
no `cmake/*.cmake`; `manifest.json` and `generated_files.json` carry zero
`stdlib` records, so no `gen`/`submit` cycle is implicated; exactly one line in
the tree built the library path; and no `tests/**/expected*` file contains
`stdlib` or `__buchar.module`, so no golden could move. The one thing that did
need care was the 15 files' byte identity, verified against `HEAD` blob hashes
so the commit records renames rather than 2389 deletions and 2389 additions.

**The recursive scan collects every match rather than returning the first.** The
flat directory it replaced could not hold two files with one basename and a tree
can, so returning the first match would have introduced a silent dependence on
directory iteration order that did not exist before this phase. Two candidates
are now a source-located `ambiguous module: <name> matches <a>, <b>` on the
`import`, with the paths relative to the library root and `/`-separated - the
text must not name the directory it was recorded in (`BUCLE/HARN-6`) - and
sorted, because an iterator's order is unspecified and this text can reach a
golden.

The scan uses the `std::error_code` overloads throughout, and that is
load-bearing rather than defensive: the root legitimately does not exist
whenever `bucle` runs from a directory with no `languages/buchar/stdlib/`
beneath it, and in a compiler built without exceptions that case must arrive as
an empty result which becomes `module not found`. Verified by running from a
subdirectory: clean diagnostics, no throw. Making the root discoverable rather
than working-directory-relative is `BUCLE/MODPATH-1` and is deliberately not
here.

**DG-7-4-A..E resolved**, and their rationale is in
`docs/languages/buchar/design_visions_and_plans.md` under *Modules and the
standard library*: a module's name follows its folder (A2, implemented by
`BUCHAR/3-12`), the root is discovered (B4, `BUCLE/MODPATH-1`), the tree is the
authority for what a root contains (C1, here), folders name subjects (D1), and
the bridges get their own folder (E2). The gate that mattered was A: renaming
module identities costs one edit per importing file, a count that only grows
with new modules and invisibly with every program written outside this
repository, so it was taken now while it is 63 files.

`module_owned_link_name`'s comment justified the injectivity of
`__buchar.module.<len>.<module>.<len>.<role>.<len>.<name>` partly by "dots
cannot occur in BUCHAR identifiers". That is the wrong reason - the length
prefixes alone carry it, for any module string - and it becomes false under
`3-12`. Corrected to rest on the prefixes, which is also what makes a dotted
path need no new mangling.

## Files changed

- `languages/buchar/stdlib/` - 15 files relocated with identical content into
  `math/` (2), `physics/units/` (6), and `physics/units/conv/` (7).
- `languages/buchar/sem/src/module_resolution_pass.cpp` - added
  `find_library_module`, a sorted recursive scan of the library root using the
  `error_code` overloads; `resolve_module` now consults it after the source
  directory and refuses an ambiguous basename. Three includes added
  (`<algorithm>`, `<cstddef>`, `<system_error>`).
- `languages/buchar/lowering/src/lower_ops.cpp` - `module_owned_link_name`'s
  injectivity comment corrected.
- `docs/languages/buchar/grammar/includes_and_modules.md`,
  `docs/languages/buchar/runtime/units_and_linkage.md`,
  `docs/languages/buchar/overview/source_map.md` - the tree, the search order,
  and the ambiguity refusal.
- `tests/buchar/cases/compile/t59_import_not_found/harness.skip` - stated the
  old two-candidate search rule verbatim; now states the recursive one.
- `docs/todo.md` - `7-4` removed; the BUCHAR-7 standing constraint repointed at
  `stdlib/math/linalg.bu` and `stdlib/math/sparse.bu`.
- `docs/references/phases/buchar-7-4.md` - retained rather than deleted: `3-12`
  and `BUCLE/MODPATH-1` inherit its survey, its findings F1-F8, and the Wolfram
  package inventory that motivated the taxonomy.

## Generated files regenerated

`bucle gen` for all three languages before the first Dev build of the phase, per
the stale-products rule. `idempotence --language buchar` reports 66 indexed
files matching the stable tree, so regeneration changed nothing: the phase edits
handwritten sources only, and no canonical grammar or JSON input moved.

## Validated

- BUCHAR compile `--strategy parity --jobs auto --build dev`: **1034 passed, 0
  failed**. The 61 importing case directories are the real regression surface -
  each resolves a relocated module through the new scan - and parity matters
  because the pass runs in both modes.
- BUCHAR compile `--strategy hardcoded --deep --build dev`: 1034 passed. Deep is
  run as `hardcoded --deep` rather than `parity --deep` per the standing
  constraint in `todo.md`: `parity --deep` is red for 98 module-importing cases
  on a baseline predating this phase.
- BUCHAR compile `--strategy hardcoded --build stable`: 1034 passed, after
  rebuilding the Stable preset - the changed resolver is a submitted handwritten
  source, so Stable compiles it too.
- BUCHAR frontend parity: 2 passed. PASCALLI compile parity: 104 passed. BUBAS
  compile parity: 18 passed; BUBAS frontend parity: 16 passed. Run because all
  three languages were regenerated, not because this phase reaches them.
- `tests/providers/check_direct_providers.py --build dev`: all provider lanes
  passed, including *pack found from an unrelated working directory*.
- `benchmarks/buchar/linear_solve/run.py --build dev`: 84 measurements, 0
  failed. It compiles programs that `import sparse;` from the repository root,
  so it is the honest test that the relocated file is still found.
- `check_vocabulary_agreement.py` (470 symbols across 27 fragments) and
  `check_runtime_fragments.py`: both pass.
- Both new branches exercised by hand from a shell rather than only through a
  harness: a program importing `si_units` and `sparse` runs and prints
  `3 [meter]`; the same program run from a directory with no library root
  beneath it reports `module not found` with no throw; and two files planted
  under one basename produce
  `ambiguous module: dup74 matches math/tmpdup/dup74.bu, physics/tmpdup/dup74.bu`
  positioned on the `import`. The planted files were removed and the tree
  re-verified at 15.
- No compiler warning on either changed translation unit, forced by touching
  both and rebuilding.
- `validate_agent_docs.py` OK; `git diff --check` clean; all 15 relocated files
  confirmed byte-identical to their `HEAD` blobs.

## Remaining risk

**The ambiguity refusal has no automated case.** It was verified by hand, and it
cannot be reached from the compile corpus: the harness runs with the working
directory pinned to the repository root, so the only way to create a duplicate
basename is to plant files inside the shipped library. A checker that builds a
temporary tree belongs with `BUCLE/MODPATH-1`, which needs exactly that
machinery for its root-order cases; until then the arm is code that ran once
under observation rather than code a suite defends.

Two cases the specification listed are not here, for related reasons. A
subdirectory-resolution case is redundant - 61 case directories already do it,
and would fail if the scan were wrong. A source-directory-shadows-library case
is worth having and needs a reserved `tNNN`, which is the maintainer's to
assign; the behaviour it would assert is unchanged by this phase, since the
source directory is still consulted first.

Deviation from the specification: none otherwise. The working-directory caveat
in `docs/howto/enable_external_direct_solvers.md` is deliberately untouched - it
remains true until `BUCLE/MODPATH-1`.
