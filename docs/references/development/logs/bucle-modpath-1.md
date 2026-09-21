<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/MODPATH-1 - module search roots and `-I`/`--module-path`

**Commit:** `fb23ee6d` (2026-09-12)

An imported module is now looked for beside the importing file, then under an
ordered root list: every `-I`/`--module-path` occurrence, then
`BUCLE_MODULE_PATH`, then `--languages-dir`, then the compiler's installation,
then the working directory (DG-7-4-B = B4). Before, the only library root was
`fs::current_path()/languages/buchar/stdlib`, so `import math.sparse;` failed
from any other directory with a message that named no path. `module not found`
now lists every directory it tried, in order, which is what separates a
misspelled module from a root that was never on the list.

**The language line falls where LA1 puts it.** Core owns the list: a neutral
`sem::Context::moduleSearchRoots` of `ModuleSearchRoot{kind, path}`, built once
in `compile_engine.cpp` from `CompileOptions` and the environment. The language
owns its subpath: BUCHAR's resolver completes a `LanguagesBase` entry with
`buchar/stdlib`. PASCALLI can adopt the same field with no second mechanism.

**A base is a directory of language folders, not the directory above one.** The
specification described completing a base as `<base>/languages/buchar/stdlib`.
`--languages-dir` already means "root of language folders" (the harness passes
`<repo>/languages`), so the language appends `buchar/stdlib`, and core passes the
installation and working-directory entries as `<dir>/languages`. The table's
behaviour is unchanged; only where the `languages` segment is joined differs.

**P2 is honoured at all four sites.** The field reaches the hardcoded
`PassManager`, the dynamic pre-pass context (where `resolve-uses` actually runs),
and `result.sem`, and survives `interpretSemanticPackage`'s reset through both
the save and the restore arm. `preserveContextFields` in `buchar_sem.json` was
left alone: it lists products the bridge must keep, it lists no input
(`sourceFilePath` is absent too), and no code reads it.

**Dynamic mode still depends on the working directory, for a different
reason.** From a directory with no `languages/` beneath it, dynamic compilation
fails before resolution: it cannot open `buchar_sem.json` through its
manifest-relative path. That dependency is not module resolution and is not
changed here. The checker's dynamic lanes therefore run from the repository
root, and still prove the roots reach the dynamic pipeline, because the probe
libraries live outside the standard library.

`t1052_module_path_stdlib_import` already was the corpus case the
specification asked for: the BUCHAR harness passes neither `-I` nor
`--languages-dir`, so it resolves the standard library through the
working-directory root alone. No new `tNNN` was added.

## Files changed

- `include/bucle/compiler/sem/context.hpp` - `ModuleSearchRootKind`,
  `ModuleSearchRoot`, `Context::moduleSearchRoots`.
- `include/bucle/compiler/sem/execution.hpp`, `src/compiler/sem/execution.cpp` -
  option field; set on the hardcoded context, the dynamic pre-pass context, and
  `result.sem`.
- `src/compiler/sem/interpreter.cpp` - save and restore across the reset.
- `include/bucle/cli/cmd/compile_engine.hpp`, `src/cli/cmd/compile_engine.cpp` -
  `CompileOptions::module_paths`; `module_search_roots` builds the ordered,
  absolute list.
- `include/bucle/cli/cmd/run_engine.hpp`, `src/cli/cmd/run_engine.cpp` - the JIT
  route forwards `module_paths`.
- `include/bucle/util/manifest_utils.hpp`, `src/util/manifest_utils.cpp` -
  `split_path_list`, now also the body of `split_path_list_env`.
- `src/tools/bucle/commands/compile_command.cpp`, `run_command.cpp`,
  `languages/buchar/tools/buchar/commands/compile_command.cpp`, `run_command.cpp`
  - `-I`/`--module-path`, repeatable.
- `languages/buchar/sem/src/module_resolution_pass.cpp` - the root list replaces
  the `current_path()` root; duplicates are tried once; `module not found` names
  the directories searched.
- `tests/buchar/cases/compile/t1056_module_path_leaf_not_found/expected.error.txt`
  - the diagnostic now carries the searched list; updated through the
  parity-enforcing `update --force`.
- `tests/buchar/check_module_path.py` - new environment checker, 17 lanes.
- `docs/cli/compile.md` (new *Module search roots* section, with the cxxopts
  comma limit and the environment-variable way around it), `docs/cli/run.md`,
  `docs/howto/enable_external_direct_solvers.md` (both working-directory
  caveats), `docs/languages/buchar/grammar/includes_and_modules.md`,
  `docs/languages/buchar/overview/language_ai_guide.md`, `examples/README.md`,
  `tests/examples/check_examples.py` (docstring).
- `docs/todo.md` - phase removed; release-path row, wave 2 column A, and the M
  and D class members cleared. `docs/references/phases/bucle-modpath-1.md`
  deleted: no successor inherits it.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli`, and `bubas` before the first Dev build.
No canonical grammar or JSON changed, so nothing is submitted.
`phase_index.md` regenerated.

## Validated

- Dev and Stable preset builds: both succeed, no errors or warnings in either
  log.
- `tests/buchar/check_module_path.py --build dev` and `--build stable`: 17/17
  lanes each - `-I` through `compile --emit exe` and `run` in both modes,
  `--module-path` spelling, `BUCLE_MODULE_PATH` in both modes and in list order,
  first `-I` wins in either order, `-I` outranks the environment, one `-I`
  carrying a separator list, no standard library from an unrelated directory
  without flags, `--languages-dir` supplying it, and `module not found` naming
  every root in order in both modes. Its first run failed the four dynamic lanes
  on the manifest dependency above; fixed in the checker, not the compiler.
- BUCHAR compile `--strategy parity --jobs auto --build dev`: 1046 passed, 0
  failed.
- BUCHAR compile `--strategy hardcoded --filter t105 --build stable`: 11 passed,
  including `t1052` and `t1056`.
- PASCALLI compile parity: 107 passed. BUBAS compile parity: 18 passed.
- `tests/providers/check_direct_providers.py --build dev`: all lanes passed; the
  two SuperLU lanes SKIP visibly because no adapter is built on this machine.
- `benchmarks/buchar/linear_solve/run.py --build dev`: 68 measurements, 0
  failed.
- `tests/examples/check_examples.py --build dev`: 26 passed.
- `bucle run --language buchar` on `t1052` from the repository root with no
  flags: expected output, exit 0.
- `validate_agent_docs.py`: OK after regenerating `phase_index.md` (it was
  already stale on the baseline, before any tracking edit). `git diff --check`:
  clean.

## Remaining risk

- **A `module not found` golden now names the installation root**, as
  `<build>\bin\Release\languages\buchar\stdlib`. It holds under both presets
  because the harness normalizes the build directory, but a developer shell
  that exports `BUCLE_MODULE_PATH` adds entries to the list and fails `t1056`.
- **Installation root is inert.** Nothing installs `stdlib` beside the
  executable; that is packaging work, out of scope.
- **A comma in an `-I` path splits it silently** (cxxopts' vector delimiter);
  documented, with `BUCLE_MODULE_PATH` as the way around it.
- **Deviation:** the base-directory join described above; no new corpus case,
  since `t1052` already covers the working-directory root.
  
