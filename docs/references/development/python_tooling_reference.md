<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Python Tooling Reference

Every tracked Python script in the repository: where it is, what it does, how
it is invoked, when it is run, and whether running it is mandatory. Use it to
find the right tool for a change, or to find out what an unfamiliar script is
for. To list the scripts the page should cover, run
`git ls-files '*.py'`. A tracked script missing here is a gap in this page.

Related references:

* [Python Tooling by Situation](python_tooling_at_situations.md) - the
  complete command sequence for each recurring process: starting and closing
  a phase, integrating it, and refreshing the installer image and the web
  export
* [Work Tracking Contract](work_tracking_contract.md)
* [Install Image Pipeline](install_image_pipeline.md)
* [Shipped Documentation Pipeline](shipped_documentation_pipeline.md)
* [`tests/harness/README.md`](../../../tests/harness/README.md)

## How to read this page

Every command runs from the repository root and needs Python 3.10 or newer.
Only the HTML documentation render needs anything beyond the standard library.
It needs the `out/venv-docs` environment described in
[Documentation Toolchain Setup](documentation_toolchain_setup.md).

| Obligation | Meaning |
| --- | --- |
| **Mandatory** | Repository policy (`AGENTS.md`, a contract document) requires it in the stated situation, or a documented gate fails without it |
| **Recommended** | The documented validation step for that kind of change; no gate enforces it |
| **Optional** | A diagnostic, maintenance or inspection aid |
| **Automatic** | The build, another script, or the agent harness runs it; nobody runs it by hand |

Most scripts are mandatory in one situation and optional in every other. The
*When to run* column states the situation, and the obligation applies to that
situation.

## Conventions the scripts share

### Choosing the compiler

Every script that needs a compiler gets it from
`tests/harness/bucle_locator.py`. It decides in this order:

1. an explicit `--build dev` or `--build stable` passed to the locator;
2. the first of `BUCLE`, `BUCLE_EXE`, `BUCHARDK`, `BUCHARDK_EXE` that is set,
   used as a path, unchanged;
3. `BUCLE_BUILD=dev` or `BUCLE_BUILD=stable`;
4. the one tree that is built, if only one is;
5. otherwise it refuses with exit code 2 and lists both trees. It never guesses.

The trees are `out/build/llvm-mingw-release-<dev|stable>-win/bin/Release/`.
Scripts handle `--build` in one of three ways, and the *Build* notes in the
tables below say which:

| Note | Behaviour |
| --- | --- |
| `--build` | Passed straight to the locator, so it outranks everything |
| `--build` (env) | Only sets `BUCLE_BUILD`, so a `BUCLE*` path variable still outranks it |
| env only | No switch. With both trees built, set `BUCLE_BUILD` first |

### Scratch output

Checkers write their programs and objects under `local/tmp/<checker>/`. They
clear that directory when they start and delete it on success, unless `--keep`
is given. Only the scripts in the next table write anywhere else.

### Scripts that write tracked files

Most checkers only read. These do not. After running one, review `git status`:

| Script | What it rewrites |
| --- | --- |
| `tests/harness/test.py update` | Goldens under `tests/<lang>/cases/` |
| `tests/harness/test.py idempotence`, and `diagnose` with no rows given | The Stable `languages/<lang>/` trees, through `bucle submit` |
| `tests/harness/python/check_regen_idempotence.py` | The same Stable trees |
| `tests/harness/python/check_gr0_submit_baseline.py` | The same Stable trees, plus a fixture language it removes afterwards |
| `tests/docs/render_snippet_docs.py` | Every generated page: the language AI guides, the user pages that have a master, the example pages, the benchmark pages, every page of the bglab set, and the three status pages |
| `tests/docs/sync_log_metadata.py` | Title and **Commit** lines of phase logs |
| `tests/examples/check_examples.py` | `examples/**/results/` |
| `benchmarks/cross_language/*/run.py --record`, `benchmarks/buchar/linear_solve/run.py --record` | `<benchmark>/results/<machine>.json` |
| `benchmarks/generate_content.py` | `<benchmark>/content/`: the figures and tables a benchmark page quotes |
| `tests/buchar/fixtures/bud/generate_bud_fixtures.py --write` | The committed `.bud` fixtures |
| `tests/packaging/check_install_image.py --write-baseline` | `tests/packaging/image_baseline_buchar.txt`; with `--product bglab`, `tests/packaging/image_baseline_bglab.txt` |
| `tests/runtime/check_program_target.py --write-baseline` | `tests/runtime/program_instruction_baseline.json` |
| `tests/runtime/harvest_runtime_abi.py --write-baseline` | `tests/runtime/runtime_abi_baseline.json` |
| `src/scripts/windows/graphics/build_icons.py` | `graphics/icons/` and `graphics/web/` |

## When to run what

Start here when you know what changed and want to know what to run. The
catalogue below gives each script's switches.

| Situation | Run | Obligation |
| --- | --- | --- |
| Starting a phase: choosing its code | `tests/docs/generate_phase_index.py` | Mandatory |
| Any change to `AGENTS.md`, `CLAUDE.md` or `GEMINI.md`, `docs/todo.md`, a phase log, or a language guide master | `tests/docs/validate_agent_docs.py` | Mandatory |
| Any other documentation edit | `tests/docs/validate_agent_docs.py`, then `git diff --check` | Recommended |
| Editing any master under `docs/languages/*/authoring/`, a harness case a guide cites, an example's `results/`, or a benchmark's `content/` | `tests/docs/render_snippet_docs.py`, then the validator | Mandatory |
| Re-recording the published benchmark results: once per release, on the reference machine, from a clean tree, with the Stable tree | every recorded benchmark's `run.py --build stable --record <machine>`, with `--trials 10` for the cross-language set, then `benchmarks/generate_content.py`, then `tests/docs/render_snippet_docs.py` | Mandatory before a release (DG-WEB-3-C); `check_release_current.py` refuses a record from a dirty tree or older than its benchmark's sources |
| Adding or changing a benchmark, its record, `driver.py` or `generate_content.py` | `benchmarks/generate_content.py --check`, `render_snippet_docs.py --check`, then the shipped-documentation checks | Mandatory: the validator renders every page in memory, and a page whose content no longer matches its record fails it |
| Changing `docs/authoring/for-ai/` or the bundle builder; preparing a release | the agent evaluation in `buchar-aieval`, the canonical checkout's sibling, from a staged image, per its `harness/README.md` | Recommended |
| Editing `tests/docs/render_snippet_docs.py` | `render_snippet_docs.py --self-test`, then `tests/docs/test_render_snippet_docs.py` | Recommended |
| Writing a phase log; after the maintainer commits it | `tests/docs/generate_phase_index.py`; then `tests/docs/sync_log_metadata.py` and the index again | Mandatory |
| Writing a document that quotes a command or a compiler diagnostic | `tests/runtime/check_reproducible_paths.py --tracked` | Mandatory |
| Adding a file, or a new kind of file | `tests/docs/check_license_headers.py` | Recommended |
| Adding or editing a `languages/buchar/stdlib/*.bu` module | `tests/docs/check_stdlib_provenance.py` | Recommended |
| Editing a shipped documentation page | `check_doc_closure.py`, `check_shipped_commands.py`, `scan_doc_constructs.py`, `render_html_docs.py --check`, `check_rendered_image.py --stage`, in that order | Recommended |
| Partial work on a language feature | `tests/harness/test.py run ... --strategy campaign` or `hardcoded` | Recommended |
| A new or changed case; closing a campaign or phase | `tests/harness/test.py run ... --strategy parity` (all six language suites when shared infrastructure changed) | Mandatory |
| Accepting goldens | `tests/harness/test.py update ...` | Mandatory, the only accepted way |
| A generator, template, manifest or language JSON contract change | `tests/harness/test.py idempotence --language <lang> --build dev` | Mandatory |
| Editing `tests/harness/**` | `python -m unittest discover -s tests/harness/selftest -p "test_*.py"` | Recommended |
| A runtime fragment, its compile flags or target, a `<lang>_rt_shared.h` or provider header, the CRT or platform allowlist, or the JIT symbol policy | `tests/runtime/check_runtime_fragments.py` | Mandatory |
| Adding a runtime symbol or changing its signature | `tests/runtime/harvest_runtime_abi.py --write-baseline`, then `check_runtime_abi.py` and `check_vocabulary_agreement.py` | Mandatory |
| Any BUCHAR change | `tests/runtime/check_vocabulary_agreement.py` | Recommended |
| Changing how a runtime fragment is compiled | `tests/runtime/check_reproducible_paths.py --build <tree>` | Mandatory |
| Runtime materialization or P5 ownership | `tests/runtime/check_runtime_ownership.py` | Recommended |
| Lowering, backend, target descriptor or link recipe | `tests/runtime/check_program_target.py` | Recommended |
| A file joins the target sysroot, `licenses/` or NOTICE | `tests/runtime/check_license_notices.py --build <tree>` | Mandatory |
| Adding or changing an example, or anything its output depends on | `tests/examples/check_examples.py` | Mandatory |
| An editor adapter, editor fixture, icon or diagnostic format | `tests/editors/check_buchar_syntax.py --build <tree>` | Recommended |
| A diagnostic code, a language's `diagnostics/<lang>_diagnostics.json`, or a call site that emits a code or a core key | `tests/diagnostics/check_diagnostic_codes.py` | Mandatory |
| A formatter (`<lang>_fmt.json` or its generator) | `tests/<lang>/fmt/run_fmt.py` | Recommended |
| A formatter, its generator or engine, or a grammar's expression levels | `tests/harness/check_fmt_roundtrip.py --build <tree>` | Recommended |
| `bglab`, the grammar parser, `#lexer` handling or the AST engine | `tests/bglab/run_bglab.py --build <tree>` | Recommended |
| `bglab`'s views, or a starter grammar under `examples/bglab/` | `tests/bglab/check_starters.py --build <tree>` | Recommended |
| The `.bg` extension's parse tree view, or `bglab`'s diagnostics or `html` page it reads | `tests/editors/check_bg_extension.py --build <tree>` | Recommended |
| Where either parser runs a grammar snippet: `CodeParser`, the parser emitter or its templates, a provider adapter | `tests/harness/check_snippet_trace_parity.py --build <tree>` | Recommended |
| The direct-solver provider registry, loader or pack layout | `tests/providers/check_direct_providers.py` | Mandatory |
| Changing what the install image contains | edit `tests/packaging/install_set.py`, reconfigure, re-stage, `check_install_image.py` | Recommended |
| A logo master SVG changes | `src/scripts/windows/graphics/build_icons.ps1` | Mandatory |
| Cutting a release (maintainer) | the benchmark records re-made and committed before the release commit is chosen; then `test.py idempotence`, `check_examples.py`, `benchmarks/generate_content.py --check` and `render_snippet_docs.py --check` on a clean tree; then `src/scripts/windows/packaging/release.py`, `web_export.py` bound to its record, the site import, and `tests/packaging/check_release_current.py`; plus the clean-machine and Sandbox runs. The full routine is [installer_from_scratch.md](installer_from_scratch.md) | Mandatory |

## Catalogue

### Test harness

`tests/harness/test.py` is the one front door for the language suites. Every
policy document names it, and every other harness entry point forwards to it
(see [Legacy compatibility shims](#legacy-compatibility-shims)). It prints the
compiler it resolved and passes that path to every child process as `BUCLE`.
Scratch output goes to `local/tmp/unified_harness/`.

Exit codes: 0 for a pass; 1 for a failure, or when no case was selected; 2 for
a usage or selection error, including an ambiguous build.

#### `test.py run`

```powershell
python tests/harness/test.py run <pascalli|bubas|buchar|all> <frontend|compile|all> `
  [--strategy <s>] [--case C]... [--filter F]... [--parity-case C]... `
  [--jobs N|auto] [--deep] [--execution exe|jit] [--lto thin|full] --build <dev|stable>
```

| Switch | Default | Meaning |
| --- | --- | --- |
| `language` | - | `pascalli`, `bubas`, `buchar`, or `all`. `all` refuses `--case`, `--filter` and `--parity-case` |
| `suite` | - | `frontend` (tokens, AST, diagnostics), `compile` (build, run, compare output), or `all` (frontend, then compile) |
| `--strategy parity` | yes | Hardcoded and dynamic, compared with each other. The gate before a campaign or phase closes |
| `--strategy hardcoded` | | Hardcoded only: the fast backward-consistency pass |
| `--strategy dynamic` | | Dynamic only: focused diagnosis of the dynamic pipeline |
| `--strategy campaign` | | The full suite hardcoded, plus dynamic and parity for each `--parity-case`. Needs at least one, and refuses `--case` and `--filter` |
| `--case NAME` | | Repeatable. Selects an exact case directory name or a suite-relative path. An unknown name is exit 2 |
| `--filter SUBSTR` | | Repeatable. Selects cases whose relative path contains the substring |
| `--parity-case NAME` | | Repeatable. Valid only with `campaign` |
| `--jobs N` or `auto` | `1` | Cases run in parallel. `auto` is the CPU count, at most 8. Output stays in discovery order |
| `--fail-fast` | off | Stop scheduling after the first failure |
| `--timings` | off | Print the per-phase timing table |
| `--deep` | off | Compile suite only. Also compare semantic tables, BIR and LLVM IR between the modes, and against `expected.sem.txt`, `expected.bir` and `expected.ll` |
| `--execution` | `exe` | `jit` runs each program through `bucle run`. Cases marked `exe_only` then report SKIP |
| `--lto` | none | Compile suite only. `thin` or `full`. Builds every program with LTO against the same goldens. The heap and fault lanes are skipped |
| `--stress-level N` | `1` | Repeat the whole selection N times and print a stress summary |
| `--show-progress` | off | A live progress line |
| `--build` | none | `dev` or `stable`. Required when both trees are built |

Case directories steer the run through marker files. `harness.skip` and a
leading `_` exclude a case. `expect_error`, `expect_runtime_error` and
`compile_only` set the expected outcome. `stdin.txt` and `args.json` feed the
program. `expect_heap_balance` adds a `--heaptrc` leak lane, and
`expect_alloc_fault` adds an allocation-failure sweep. BUCHAR also reads
`exe_only`, `compile_cwd`, `run_serial`, `fixtures/` and `expected.saved/`.

#### `test.py update`

```powershell
python tests/harness/test.py update <pascalli|bubas|buchar> <frontend|compile> `
  (--write-missing | --force) [--case C]... [--filter F]... [--deep] --build <dev|stable>
```

It runs both modes and writes the hardcoded output as the new golden. It writes
only when the outcome matches the case's markers, parity holds, and the heap
and fault lanes pass. One of `--write-missing` or `--force` is required:
`--write-missing` creates absent goldens only, and `--force` also overwrites
existing ones. Without `--force` an existing golden is kept, silently. `--deep`
also writes the semantic, BIR and LLVM goldens. `--case`, `--filter`,
`--jobs`, `--fail-fast`, `--timings`, `--show-progress` and `--build` behave
as they do for `run`. `language` and `suite` accept neither `all`.

#### `test.py diagnose` and `test.py idempotence`

| Command | Switches | Meaning |
| --- | --- | --- |
| `diagnose [row ...]` | rows: `pascalli-frontend`, `pascalli-compile`, `bubas-frontend`, `bubas-compile`, `buchar-frontend`, `buchar-compile`, `idempotence`; default all | Runs each row as a child `run ... --strategy parity --jobs auto --timings`, then prints a seconds-per-row table. The default set includes `idempotence`, so it rewrites the Stable trees |
| `idempotence` | `--language L`, repeatable; default all three | Runs `bucle gen` and `bucle submit` twice per language, requires the two cycles to be byte-identical, then requires every generated file to equal its submitted copy. Rewrites `languages/<lang>/` |

Both also take `--build` and `--show-progress`.

#### The rest of the harness

| Script | Purpose | Commands and switches | When to run | Obligation |
| --- | --- | --- | --- | --- |
| `tests/harness/python/check_regen_idempotence.py` | The generator idempotence and Dev/Stable equivalence check behind `test.py idempotence` | `--language <pascalli\|bubas\|buchar>`, repeatable, default all. Build: env only (`test.py` pins it through `BUCLE`) | After a generator, template, manifest or language JSON contract change. Run it through `test.py idempotence` | Mandatory in that situation ([Language Generation Contract](../architecture/language_generation_contract.md)) |
| `tests/harness/selftest/test_*.py` | Mock-based `unittest` tests of the harness: CLI parsing, scheduler ordering, locator rules, reporting, progress, the heap and fault lanes, the BUCHAR adapter. They need no compiler | `python -m unittest discover -s tests/harness/selftest -p "test_*.py"`, or run one file directly; standard `unittest` switches (`-v`, `-k`) | After editing `tests/harness/**` | Recommended |

### Generation and submit regression checks

These guard the generator and `bucle submit` machinery itself. Each one has a
narrow trigger and is referenced only from historical phase logs.

| Script | Purpose | Commands and switches | When to run | Obligation |
| --- | --- | --- | --- | --- |
| `tests/harness/python/check_gr0_configure_baseline.py` | Configures CMake by hand into `local/tmp/gr0_configure_baseline/`, all-Stable, all-Dev and two mixed selector sets. Confirms the semantic and lowering source selectors resolve independently. Needs no `bucle.exe` | `--build-stable`, `--build-dev`: also build the compilers in that temporary tree | After changing `BUCLE_LANG_<LANG>_*_SOURCE` wiring, the presets or the toolchain | Optional |
| `tests/harness/python/check_gr0_submit_baseline.py` | Runs a real `bucle submit` for every language and requires handwritten files to be unchanged. On a disposable fixture language, checks that submit refuses collisions, duplicates, missing sources, root escapes and unknown schema versions, and that `--clean` removes only obsolete locked files | none. Build: env only | After changing `bucle submit`, `generated_files.json` handling or the stable lock | Optional |
| `tests/harness/python/check_gr1_inventory.py` | Runs `bucle gen` twice per language and validates `generated_files.json`: its schema, unique records, existing sources, the expected artifact set, and byte-identical output across the two runs | none. Build: env only | After a generator or manifest artifact change. Its expected artifact set is hard-coded, so it must change when a manifest's artifacts do | Optional |
| `tests/harness/python/check_gr3_bootstrap.py` | Dry-runs `bucle bootstrap` for every language, then exercises create-if-absent on a disposable fixture | none. Build: env only | After changing `bucle bootstrap` or its scaffold templates | Optional |

### Documentation and work tracking

None of these needs a compiler, and none reads an environment variable.

| Script | Purpose | Commands and switches | When to run | Obligation |
| --- | --- | --- | --- | --- |
| `tests/docs/validate_agent_docs.py` | The documentation and agent-policy validator. Runs the work-tracking rules DT1, DT2, DT5, DT6, DT7, DT10 and DT11, the decision-record rules DR1-DR7 through `decision_routes.py`, and requires `CLAUDE.md` and `GEMINI.md` to hold only their import of `AGENTS.md`. Checks each language guide: snippet freshness, prose ceiling, keyword coverage, banned phrases. Also checks router routes and volatile count snapshots. Stops at the first error | none | After editing `AGENTS.md`/`CLAUDE.md`/`GEMINI.md`, `docs/todo.md`, a phase log or a guide master; at the end of every phase; after any documentation edit | Mandatory for the listed files and at phase end; Recommended otherwise |
| `tests/docs/generate_phase_index.py` | Builds the untracked `out/docs/phase_index.md` from commit subjects and `pending` logs: the codes in use per part, and the commit and log of each phase. Also writes `out/docs/decision_index.md`: every gate code with its home, and the open gates | `--check`: build in memory, write nothing | Before choosing a phase code; after writing or closing a phase log | Mandatory ([Work Tracking Contract](work_tracking_contract.md) DT7) |
| `tests/docs/decision_routes.py` | The one implementation of the decision record's routing table: the home a governing path routes to, and the DR1-DR7 checks | `<path>`: print its home; `--check`: run DR1-DR7; `--self-test` | Before recording a resolved gate; the validator runs `--check`'s rules on every run | Mandatory when recording a gate ([Decision Record Contract](decision_record_contract.md)) |
| `tests/docs/render_feature_status.py` | Validates each language's feature catalogue against its evidence cases (FC1-FC6) and renders `overview/implementation_status.md`. `render_snippet_docs.py` runs it, so its pages are written and `--check`ed with the rest | none: validate and report; `--self-test`: negative controls | After editing a `<lang>_features.json`; through `render_snippet_docs.py` otherwise | Mandatory through `render_snippet_docs.py` ([Feature Catalogue Contract](feature_catalogue_contract.md)) |
| `tests/docs/sync_log_metadata.py` | Repairs three fields in phase logs from Git: the code in the title, and the hash and date on the **Commit** line. Never touches the narrative or renames a file | `--check`: report only; `--show <matched\|unmatched\|both>`, default `unmatched` | After the maintainer commits a phase, to replace `pending`; whenever the validator reports stale log metadata | Mandatory when the validator fails DT5 on it |
| `tests/docs/render_snippet_docs.py` | Renders every master under `docs/languages/*/authoring/` into its generated page, in three kinds. A guide or user-page master (`*_master.md`) pulls every snippet from an active harness case and checks the declared outcome against the case's markers and golden. An example master (`examples/<bundle>/`) quotes one example's source, console and figures from its `results/`. A benchmark master (`benchmarks/<set>/`) quotes one benchmark's lane source, and the tables, figures and provenance `generate_content.py` drew from its record; it refuses a benchmark with no record, content its record no longer draws, and a lane the record does not name. It also renders every bglab master under `docs/bglab/authoring/` (DG-BGLAB-1-A, -B) into a page of the bglab set: `bglab-file` and `bglab-run` quote a `tests/bglab/cases/doc_*` case's files and its command with its goldens, refusing a run whose declared outcome is not the case's exit code, and a starter master quotes its starter's files and `results/` | `--check`: report stale output, write nothing; `--self-test`: run the example and benchmark kinds' negative controls | After editing a master, a case a guide cites, an example's `results/`, or a benchmark's `content/` | Mandatory (`AGENTS.md` LA7); the validator fails on stale output |
| `tests/docs/test_render_snippet_docs.py` | `unittest` cases for `render_snippet_docs.py`, run in a temporary repository | standard `unittest` switches | After changing `render_snippet_docs.py` | Optional |
| `tests/docs/check_license_headers.py` | Requires the SPDX copyright line, and the licence its directory takes, near the top of every file Git tracks or would track (staged or not). Refuses any file that is unclassified and not exempt | `--list`: print each file's classification; `--category <name>`: restrict `--list` | After adding a file, a new kind of file, or a new generator output | Recommended. It is the declared enforcement point, but nothing runs it automatically |
| `tests/docs/check_stdlib_provenance.py` | Requires a `# Derivation:` line in the leading comment block of every `languages/buchar/stdlib/` module | `--list`: print each module's record | After adding or editing a stdlib module | Recommended. It is the declared enforcement point, but nothing runs it automatically |
| `tests/docs/check_doc_closure.py` | Checks that every link, anchor and asset in the shipped Markdown set resolves inside that set | `--summary`: counts per kind; `--self-test`: run the controls | Step 1 of the shipped-docs checks | Recommended; `render_html_docs.py` runs it first anyway |
| `tests/docs/check_shipped_commands.py` | Flags a command in a shipped page that a reader's installation cannot run: a repository-only path, or the wrong executable name | `--self-test` | Step 2 of the shipped-docs checks | Recommended |
| `tests/docs/scan_doc_constructs.py` | Refuses any Markdown construct in the shipped set that the allowlist has not classified or has refused; checks that tables are well-formed | `--write`: also write `out/docs/markdown_constructs.md`; `--self-test` | Step 3 of the shipped-docs checks; before using a construct the corpus has never used | Recommended |
| `tests/docs/render_html_docs.py` | Renders the shipped documentation to `out/docs/html-buchar/`: pages, `all.html`, assets, the canonical Markdown, and the bundle for AI readers. Copies each benchmark figure a page shows from its `content/` into the rendered tree beside the page, and generates the benchmark set index. Refuses to render while any reference is unresolved. Run with `out\venv-docs\Scripts\python.exe` | `--out <dir>`, default `out/docs/html-buchar`; `--check`: render in memory; `--fixtures`: render the fixture corpus instead; `--self-test` | Before staging an image with the docs component; step 4 of the shipped-docs checks | Mandatory before such an image is staged; Recommended (`--check`) after a shipped-docs edit |
| `tests/docs/check_rendered_image.py` | Checks the rendered HTML in the image's layout: every link and anchor resolves, and the shipped Markdown is byte-identical to the repository | exactly one of `--stage` (with `--render <dir>`, default `out/docs/html-buchar`), `--preview` (stage into `out/docs/preview-buchar/`, check, and keep it for reading in a browser), or `--root <image>/docs` | Step 5 of the shipped-docs checks (`--stage`) | Recommended (`--stage`); Automatic (`--root`) inside the image audit |
| `tests/docs/shipped_docs.py` | The list of documentation that ships, as data (decision DG-INSTALL-1-H): the rendered pages, the example bundles, and the benchmark sets with the one rule for where a benchmark figure lands in the rendered tree. Imported by every shipped-docs check, by `install_set.py` and by `check_release_current.py` | `--list` (with `--what <pages\|examples\|all>`); `--reasons`; no switch: print the counts | Edit it to add or remove a shipped page. The command-line interface is for inspection only | Automatic as a library; Optional as a command |
| `tests/docs/buchar_lexer.py` | The Pygments lexer the HTML render uses for BUCHAR, built from the keyword and operator tables in `buchar_lexspec.cpp`. Also writes the standalone form the web export carries, and refuses it unless, loaded alone with Pygments, it lexes every shipped BUCHAR fence and example source as the renderer does and leaves nothing beside itself | no switch: print the keyword and operator sets; `--standalone <path>`: write and check the standalone lexer | Never directly | Automatic, via `render_html_docs.py` and `web_export.py` |
| `tests/docs/bg_lexer.py` | The Pygments lexer the HTML render uses for `bg` fences, the bglab grammars. Its keywords come from `syntax_specs.cpp`, and its tree-building opcodes, registers and modes from `ast_assembler_compiler.cpp` | no switch: print the derived word sets | Never directly | Automatic, via `render_html_docs.py` |

### Runtime, ABI and target audits

Each audit compiles small programs or links fragment bitcode, and checks a
property the language harness cannot see. Those that link fragments need
`clang` on `PATH`, and those that read objects need the `llvm-*` tools.

| Script | Purpose | Commands and switches | When to run | Obligation |
| --- | --- | --- | --- | --- |
| `tests/runtime/check_runtime_fragments.py` | The fragment/host boundary audit: JIT resolution of each fragment's externals; SIMD target and width; the CRT and platform surface of `program_runtime.obj`; a program module that asks the host for nothing; no FP contraction; private-header and provider-header rules; host-library attribution | `--keep`. Build: env only | After changing a fragment, its compile flags or target, a `<lang>_rt_shared.h` or provider ABI header, `ALLOWED_CRT`/`ALLOWED_PLATFORM`, or the JIT symbol policy | Mandatory then (`AGENTS.md` LA4 relies on it) |
| `tests/runtime/harvest_runtime_abi.py` | Compiles every compile case to LLVM IR and harvests the runtime symbols and their signatures into `local/tmp/runtime_abi/inventory.json`. Takes several minutes | `--out <dir>`; `--keep-ir`; `--check-baseline`: compare with the committed baseline; `--write-baseline`: overwrite it. Build: env only | `--write-baseline` after adding a runtime symbol or changing a signature. Diff the result and keep only your own rows (see `BUCLE/ABI-2` in `docs/todo.md`). `--check-baseline` after a runtime or lowering change | Mandatory (`--write-baseline`) for a new or changed symbol; Recommended (`--check-baseline`) otherwise |
| `tests/runtime/check_runtime_abi.py` | Validates every `*_abi.json` against an inventory: signatures agree, `ir` provenance is real, no emitted runtime symbol is undescribed. Needs no build | `--inventory <path>`, default `tests/runtime/runtime_abi_baseline.json` | After editing an `*_abi.json` or the baseline | Recommended; listed as a release gate |
| `tests/runtime/check_vocabulary_agreement.py` | Source-only audit of runtime facts that are agreed by hand: file and stream modes, delimiters, text element codes, variant tag order, each fragment's `provides` against its `*_abi.json`, host libraries against sysroot staging, and the math-builtin names of the two BUCHAR lowering steps that expand an `expr` | `--build <dev\|stable>`: accepted for uniformity and ignored | With every BUCHAR change; after adding or renaming a runtime symbol, `provides` entry, mode or delimiter word, variant alternative, or a math builtin an `expr` body may call | Recommended for every BUCHAR change; Mandatory for the listed additions |
| `tests/runtime/check_runtime_ownership.py` | Builds representative programs and reads their symbol tables: runtime functions and state are defined only in `program_runtime.obj`, with no duplicates and no local copies of state (`AGENTS.md` P5) | `--keep`. Build: env only | After changing runtime materialization, module/runtime ownership or runtime globals | Recommended |
| `tests/runtime/check_program_target.py` | Compiles every compile case at `-O 2` and audits the executables: imported DLLs, no instruction above `x86-64-v3`, one CPU baseline everywhere, the link line, a `.pdata` entry for every function that is not a frameless leaf. Takes several minutes | `--jobs <N\|auto>`, default `auto` (twice the CPU count); `--language <l>`; `--filter <s>`, repeatable; `--verbose`; `--keep`; `--lto <thin\|full>`; `--write-baseline`: re-record the instruction vocabulary, only after reading the diff. Build: env only | After a lowering, backend, target-descriptor or link-recipe change; before a release | Recommended; listed as a release gate |
| `tests/runtime/check_reproducible_paths.py` | Refuses any trace of this machine's own paths (worktrees, build tree, user profile), in any of four spellings | exactly one of `--build <dev\|stable>`, `--image <dir>`, `--tracked` | `--build` after changing how a fragment is compiled; `--tracked` after writing a document that quotes a command or diagnostic | Mandatory in those two situations (`docs/todo.md`); Automatic (`--image`) inside the image audit |
| `tests/runtime/check_license_notices.py` | Checks a build tree or an image: NOTICE's promised files are present, every sysroot component is named in the compiled-program notice, third-party texts are genuine, and SPDX identifiers match `LICENSES/` | `--build <dev\|stable>` (env), or `--image <dir>`; not both | When a file joins the sysroot, `licenses/` or NOTICE | Mandatory then; Automatic (`--image`) inside the image audit |
| `tests/runtime/check_clean_machine.py` | Copies the compiler out of the build tree and runs it with toolchain variables removed and `PATH` cut to system directories. Checks relocation, every emit kind, a non-ASCII working path, and sysroot diagnostics | `--compiler <exe>`; `--fixture <main.bu>`; `--out <dir>`; `--keep`; `--clean-machine`: also assert that no host tool exists, which is only true inside Windows Sandbox. Build: env only | Before a release, once inside Windows Sandbox with `--clean-machine`; after changes to linking, packaging or sysroot lookup | Mandatory before a release; Recommended otherwise |
| `tests/runtime/check_dynamic_loader.py` | Drives the dynamic-library fragment against fixture DLLs: refusals, distinct failure kinds, retain and close balance, dependency search | `--keep`. Build: env only | After changing `bucle_dynlib_rt` | Recommended |
| `tests/runtime/check_program_allocator.py` | Drives the program allocator's fragment: every block it hands out is accepted back, and a C runtime block or a static pointer given to `free` or `realloc` ends in its runtime diagnostic | `--build`, `--keep` | After changing `bucle_pool_rt.c` | Recommended |
| `tests/runtime/check_child_process.py` | Drives the child-process fragment: console inheritance, argument quoting, separate capture of the two output streams, failure kinds, no leaked handles or files | `--build`, `--keep` | After changing `bucle_proc_rt.c` or `bucle_args_rt.c` | Recommended |
| `tests/runtime/check_language_process.py` | Starts a child process from a BUCHAR, PASCALLI and BUBAS program, and checks each language's surface | `--build`, `--keep` | After changing a language's child-process surface | Recommended |
| `tests/runtime/check_loopback_socket.py` | Drives the socket fragment from a Python client: loopback-only binding, non-blocking accept, `WOULD_BLOCK` against `CLOSED`, large payloads | `--build`, `--keep` | After changing `bucle_net_rt.c` | Recommended |
| `tests/runtime/check_buchar_socket.py` | The same properties from a compiled BUCHAR program, including `-lws2_32` on its own link line | `--build`, `--keep` | After changing the BUCHAR socket surface | Recommended |
| `tests/runtime/check_buchar_serve.py` | Runs an `io.plot.serve` program and drives it over HTTP: token, port, revision tracking, and the refusals (wrong token, forged Host, cross-origin, POST, oversize) | `--build`, `--keep` | After changing `io.plot.serve` or the socket surface under it | Recommended |
| `tests/runtime/check_buchar_flush.py` | Reads a running BUCHAR program's stdout pipe byte for byte, ahead of time and under `bucle run` in both modes: `write` adds no line end, `flush()` delivers while the program waits, and an unflushed write does not | `--build`, `--keep` | After changing `write`, `flush`, the print lowering, or the console fragment | Recommended |

### Direct-solver providers

| Script | Purpose | Commands and switches | When to run | Obligation |
| --- | --- | --- | --- | --- |
| `tests/providers/check_direct_providers.py` | Audits the external direct-solver provider registry with fixture DLLs: discovery and refusals, ABI and lifecycle, policy, heap hygiene, and the SuperLU lanes, which show a visible SKIP when no adapter is built | `--build <dev\|stable>` (env) | After changing the provider registry, loader or pack layout | Mandatory then (`docs/todo.md`) |
| `tests/providers/check_onemkl_provider.py` | Builds the oneMKL PARDISO adapter, checks what it exports and imports, stages a pack and runs the conformance driver against it. Skips cleanly when no Intel SDK is present. Needs no build tree | `--onemkl-root <dir>` (fallback `BUCHAR_ONEMKL_ROOT`); `--keep` | After changing the oneMKL adapter, `stage_pack.py` or the provider ABI header, on a machine with the SDK | Recommended |
| `providers/onemkl/stage_pack.py` | Builds an application-local oneMKL provider pack: the adapter, the Intel DLLs it needs, `provider.json`, licences, and an index entry. Downloads nothing | `--onemkl-root <dir>`, `--adapter <dll>`, `--out <appdir>`, all required; `--kernels <redistributable\|minimal>`, default `redistributable` | After building the adapter, whenever a program or deployment should use oneMKL | Mandatory to use the oneMKL backend; Automatic inside the two checkers that need a pack |
| `providers/onemkl/runtime_files.py` | The single list of Intel files a oneMKL pack needs. Generates the installer's Pascal fragment | `--iss <file>`: write the Inno Setup code; no switch: print the list | Never by hand | Automatic at configure time; Optional as a report |

### Language-specific checks

| Script | Purpose | Commands and switches | When to run | Obligation |
| --- | --- | --- | --- | --- |
| `tests/examples/check_examples.py` | Builds every `examples/**/main.<ext>` and runs it: plain, once per `configs/*.txt`, and in present mode. Every run must exit 0. Rewrites `results/` and refuses a write outside it | `--build <dev\|stable>` (env); `--filter <s>` | After adding or changing an example, or anything that changes an example's output | Mandatory then (`examples/README.md`, DG-EX-C); Recommended after a broad BUCHAR change |
| `tests/editors/check_buchar_syntax.py` | Checks the hand-written editor adapters for drift: VS Code, Pulsar, Notepad++, KSyntaxHighlighting, Vim, Emacs. Also checks that extension icons equal the `graphics/web/` artwork, that the shared fixtures parse, and that the `$buchar` problem matcher captures a real diagnostic | `--build <dev\|stable>`, **required** | After changing `editors/`, the shared fixtures, icons, or the compiler's diagnostic format | Recommended |
| `tests/diagnostics/check_diagnostic_codes.py` | Audits each language's diagnostic-code registry, `languages/<lang>/diagnostics/<lang>_diagnostics.json`, against the sources: its shape; every code a language emits is listed and not retired; every active code is emitted; no language uses another's code and core uses none; every `core_key` is emitted by core and registered by the language with `registerDiagnosticKeyCode`; a code is `documented` exactly when its error page has a master under `docs/languages/<lang>/authoring/errors/`. Needs no build | `--list`: print every registry; `--self-test`: run the negative controls | After assigning, retiring or moving a code, or editing a registry | Mandatory then (`BUCLE/DIAG-CODE-1`; nothing in the compiler reads the registry) |
| `tests/buchar/fmt/run_fmt.py` | Formats every `tests/buchar/fmt/*.bu` through both `bucle fmt` and `buchar fmt` and compares the output with `<file>.fmt.golden` | none. Build: env only | After changing `buchar_fmt.json` or the formatter | Recommended |
| `tests/bubas/fmt/run_fmt.py` | The same for BUBAS, through `bucle fmt --language bubas` | none. Build: env only | After a BUBAS formatter change | Recommended |
| `tests/pascalli/fmt/run_fmt.py` | The same for PASCALLI | none. Build: env only | After a PASCALLI formatter change | Recommended |
| `tests/bglab/run_bglab.py` | Runs every `tests/bglab/cases/<case>/` through `bglab`, the grammar lab, from the case directory, and compares its exit code, standard output and standard error with `case.json` and the `expected.*.txt` goldens | `--build <dev\|stable>`, **required**; `--case <name>`, repeatable; `--write-missing`: write only absent goldens | After changing `bglab`, the grammar parser, `#lexer` handling, the AST engine or the generic node | Recommended |
| `tests/bglab/check_starters.py` | Runs `bglab check`, `check --sets`, `parse`, `--flatten`, `--ast` against each schema a starter holds, `--tree svg` and `--tree html` over every starter under `examples/bglab/` from its directory, and compares the output with its `results/` | `--build <dev\|stable>`, **required**; `--write`: regenerate every `results/` | After changing `bglab`'s views or a starter grammar | Recommended |
| `tests/editors/check_bg_extension.py` | Runs the `.bg` VS Code extension's parse tree helpers (`bglab.js`) under Node against what `bglab` writes: the `// bglab-sample:` comment, diagnostics parsed from real refusals, the page made ready for a webview, and that a node's `data-line`/`data-col` extent selects exactly the token the page shows, through UTF-8, CRLF and a byte-order mark. Without Node it prints a `[SKIP]` line | `--build <dev\|stable>`, **required** | After changing the extension's parse tree view, or `bglab`'s diagnostics or `--tree html` | Recommended |
| `tests/harness/check_snippet_trace_parity.py` | Runs `bucle parse --trace-snippets` in hardcoded and dynamic mode over every `main.*` of every BUCHAR, PASCALLI and BUBAS case, compile and frontend, and compares the two traces: the same grammar snippets, run in the same order, named by the same rule and grammar position. The frontend parity run compares the traces of its own cases; this sweeps the compile corpus too | `--build <dev\|stable>`, **required**; `--language <lang>`, repeatable; `--jobs N` | After changing where either parser runs a snippet, the parser emitter or its templates, or a provider adapter | Recommended |
| `tests/harness/check_fmt_roundtrip.py` | Formats every BUCHAR, PASCALLI and BUBAS source in the repository - tracked, or new and not ignored - reparses it and compares the AST dump with the original's, then formats the output again and requires identical bytes. Token kinds and, for PASCALLI and BUBAS, identifier case are not compared; a source the parser refuses is a `[SKIP]`. Writes only under `local/tmp/fmt_roundtrip/`, emptied first and removed after a clean run | `--build <dev\|stable>`, **required**; `--language <lang>`, repeatable; `--jobs N` | After changing a formatter, its generator or engine, or a grammar's expression levels | Recommended |
| `tests/harness/check_driver_usage.py` | Runs `bucle`, `buchar`, `pascalli`, `bubas` and `bglab` from one tree: `--help` and `-h` print the usage on standard output and exit 0; a bare invocation prints the banner and usage on standard error and exits 0; an unknown command is refused on standard error with exit 2; each compile driver's `compile --help` and `run --help` list `-I, --module-path`. A driver the tree lacks is a visible SKIP | `--build <dev\|stable>` | After changing a driver's `main`, the cut-CLI templates, or the usage screen | Recommended |
| `tests/buchar/check_module_path.py` | Audits where imports are searched for, from a working directory with no stdlib: `-I`, `--module-path`, `BUCLE_MODULE_PATH`, `--languages-dir`, precedence, the "module not found" search list, and `-I`/`--module-path` through `buchar compile` and `buchar run` | `--build <dev\|stable>` | After changing module search roots or import resolution, or the cut CLIs' `compile` or `run` options | Recommended |
| `tests/buchar/check_bud_fast_path.py` | Reads emitted IR to confirm that `.bud` save and load use the bulk entry points for dense arrays and the walking entry points for records and collections | `--build <dev\|stable>`; `--keep` | After changing `.bud` transfer selection, lowering, or the bulk and walk entry points | Recommended |
| `tests/buchar/fixtures/bud/generate_bud_fixtures.py` | An independent implementation of the `.bud` format specification. Writes valid and malformed fixtures, checks the committed copies for drift, and verifies any `.bud` file | exactly one of `--write`, `--check`, `--verify <file>`; `--out <dir>`, default its own directory | After changing the `.bud` specification or adding fixtures (`--write`); `--check` and `--verify` after a `.bud` runtime change. Compile cases keep their own copies, and nothing checks them against this directory | Recommended |

### Packaging and release

Cutting a release belongs to the maintainer. An agent runs only the audits,
and never with `--write-baseline` unless asked.

| Script | Purpose | Commands and switches | When to run | Obligation |
| --- | --- | --- | --- | --- |
| `src/scripts/windows/packaging/release.py` | Cuts a release from a finished build: stage, audit, package, verify signatures, make one download per editor from the image's `editors/` and compare each with `editors/` in the tree (`editor_packages.py`), record checksums - by base name, so a flat GitHub release verifies (DG-IP-5-B) - and a release record, and optionally write the winget manifest - for BUCHAR and then for bglab, each with its own image, packages and record; the winget manifest is BUCHAR's, and bglab's one editor download, the `.bg` extension, goes to `editors-bglab/` (DG-BGLAB-1-C) | `--build <dev\|stable>`, required; `--trust <release\|development\|none>`, required to cut; `--print-version`, prints the version the tree names its images, packages and export with (`<major>.<minor>.<release>`, DG-INSTALL-9-A) and cuts nothing; `--subject <text>`; `--product <buchar\|bglab\|all>`, default `all`; `--prefix <dir>`, with one product, default `out/install/<version>-buchar` or `out/install/<version>-bglab`; `--replace-image`; `--installer-url <https-url>`; `--allow-unpublishable` | To cut a release | Mandatory for a release (maintainer) |
| `src/scripts/windows/packaging/web_export.py` | Writes the website's only input, `out/web-export/<version>/`: the documentation rendered again (the benchmark pages and their figures among it), the shipped example bundles, the identity and licences, the standalone BUCHAR lexer under `tools/`, the release record's files including its editor downloads under `buchar/release/editors/`, bglab's subtree under `bglab/` (its pages rendered, its starters, and, when its record is given, that record, its checksums and its editor download under `bglab/release/editors-bglab/`), and a format-2 `manifest.json` of hashes with the commit, the dirty state and each product's trust and publishable. Each product's pages, examples and release files are under `buchar/` or `bglab/`; the identity, the lexer and the manifest are shared at the root. Refuses a record cut from another commit, one that lists no editor download, a download that no longer has its recorded hash, and a bglab record of another version or commit | `--build <dev\|stable>`, required; `--release-record <record.json>`, once per product, each record naming its own; `--out <dir>`, default `out/web-export`; `--replace`; `--docs-python <exe>`, default `out/venv-docs` | After every release cut, before `buchar-lang` imports; it never runs on its own, so a skipped run leaves the website on an older commit | Mandatory for a release (maintainer) |
| `src/scripts/windows/packaging/winget_manifest.py` | Writes the three winget YAML files from a release record. Refuses a URL that is not https or does not match the installer, and a record that is not publishable | `--release <record.json>` and `--installer-url <url>`, required; `--allow-unpublishable` | Normally through `release.py --installer-url`; standalone to regenerate a manifest | Automatic inside `release.py`; Optional standalone |
| `tests/packaging/install_set.py` | The inventory of the install image: components, members, destinations, conditions. Generates the CMake `install()` rules at configure time | `--cmake <file>`; `--list` (with `--component <name>`); `--inventory`; `--product <buchar\|bglab>`, default `buchar`; no switch: an overview that also names missing inputs | Edit it to change what ships, then reconfigure: `cmake --install` does not regenerate the rules | Automatic at configure time; Optional as a report |
| `tests/packaging/check_install_image.py` | Audits a staged image: every component present, the path set equal to `image_baseline_buchar.txt`, a probe program that works when relocated, from a non-ASCII path, and read-only; for BUCHAR, `buchar explain` on every error page and `buchar examples` copying, listing and refusing as DG-INSTALL-6-A decided. Then runs the rendered-docs, licence-notice and reproducible-path checks, and writes a SHA-256 manifest | `--image <dir>`, required; `--product <buchar\|bglab>`, default `buchar` - bglab's probe parses its first starter, and its baseline is `image_baseline_bglab.txt`; `--manifest <path>`; `--keep`; `--write-baseline`, only after reviewing the diff | After `cmake --install`, and after any change to what ships | Automatic as a release gate; Recommended after an image change |
| `tests/packaging/check_signatures.py` | Requires every `.exe` and `.dll` in an image, and the installer, to be Authenticode-signed, unmodified since signing, with an RFC 3161 timestamp, the pinned certificate thumbprint and the expected subject | `--image <dir>` and/or `--installer <exe>`; `--trust <release\|development>`, default `release`; `--subject <text>`; `--thumbprint <sha1>`; `--manifest <path>`. `BUCHAR_SIGNTOOL` names `signtool.exe` | Inside a signed release; by hand over an installed prefix to check the uninstaller | Automatic inside `release.py`; Mandatory for a signed release |
| `tests/packaging/test_editor_packages.py` | `unittest` cases for `editor_packages.py`: one zip per adapter in the `EDITORS` inventory, each with `editors/LICENSE` and an install note naming a section of `installed_editor_support.md`; reproducible bytes; a stale adapter file, Pulsar grammar or `.vsix` reported; a missing input refused. Stages a fake image under `out/test/` | standard `unittest` switches | After changing `editor_packages.py` or the editors inventory | Optional |
| `tests/packaging/check_release_current.py` | Proves that the release record, the web export and the site's import were all made from `HEAD` on a clean tree: the packages match the record, each checksum file is its record's hashes by base name and no two files of the two products share a name (DG-IP-5-B), a winget manifest beside the record names this installer at `web_export.py`'s URL rule (DG-IP-5-C), the record's editor downloads equal `editors/` and the export carries them unchanged, the export matches its manifest, carries this record and holds the examples the tree holds now, every benchmark record was made from a clean tree and no benchmark source or driver changed since, every `content/` is what its record draws and the export's figures are that content, bglab's record matches its packages, its `.bg` extension download equals `editors/` and the export's `bglab/` carries it, with the record and the starters the tree holds, and the import is this export. Reads files only. Before a release is cut it still serves as a check of an export written to `local/`: the record and release checks then fail, as they should, and the example and figure checks are the evidence | `--build <dev\|stable>`, required; `--export-root <dir>`, default `out/web-export`; `--site <buchar-lang-worktree>`, without which the import check is a `[skip]` | Last step of a release, after the site import | Mandatory for a release (maintainer) |
| `tests/packaging/check_sandbox_install.py` | Installs, uses and uninstalls each built installer inside one Windows Sandbox session, one product after another, and optionally on this host under a throwaway prefix per product. With no lane able to run, reports SKIP, never a pass. `--manual` instead opens a sandbox to click through, with `out/package/` mapped read-only. Everything it writes is under `out/sandbox/` | `--product <buchar\|bglab\|all>`, default `all`; the gate is `<product>_sandbox_gate.ps1`; `--installer <exe>` with one product, default the newest `<product>-*-setup.exe` under `out/package/`; `--host-lane`; `--no-sandbox`; `--onemkl` (host lane, BUCHAR); `--keep`; `--manual [--offline]` | After a change to the image or the installer; at release time for the uninstaller-signature check | Recommended; required at release (maintainer) |

### Build steps

CMake runs these. They are listed so that a build log naming one is not a
mystery. Never run them by hand. Fix the input, and the next build reruns them.

| Script | Purpose | Commands and switches | Run by | Obligation |
| --- | --- | --- | --- | --- |
| `src/gen/embed_templates.py` | Embeds every `src/gen/templates/**/*.tpl` as a string constant in one generated header | `<templates_dir> <output_hpp>` | The `bucle_gen_templates` target, whenever a `.tpl` changes | Automatic |
| `src/gen/gen_runtime_abi.py` | Generates `<owner>_rt_abi.h` and `<owner>_rt_decls.hpp` from each `*_abi.json` | `<out_dir> <abi.json>...` | The `bucle_runtime_abi` target; every fragment compile depends on it | Automatic |
| `src/gen/embed_bitcode.py` | Embeds one runtime fragment's bitcode in a C++ header, so the fragment travels inside the compiler | `<input.bc> <output.hpp> <symbol> <namespace>` | `bucle_add_runtime_fragment()`, once per fragment | Automatic |
| `tests/packaging/install_set.py --cmake`, `providers/onemkl/runtime_files.py --iss` | See [Packaging and release](#packaging-and-release) and [Direct-solver providers](#direct-solver-providers) | | Configure time; a failure fails configure | Automatic |

### Benchmark records and content

A benchmark page publishes one machine's timings, and timings are never
reproduced byte for byte, so the reproducible artefact is the **record**, not
the run (DG-WEB-3-C, R1). The chain from a run to the website is:

```text
<benchmark>/run.py --record <machine>   ->  <benchmark>/results/<machine>.json   (tracked)
benchmarks/generate_content.py          ->  <benchmark>/content/*.md, *.svg      (tracked)
tests/docs/render_snippet_docs.py       ->  docs/languages/buchar/benchmarks/<set>/<name>.md
tests/docs/render_html_docs.py          ->  the page, with its figures copied beside it
src/scripts/windows/packaging/web_export.py -> out/web-export/<version>/buchar/docs/...
tests/packaging/check_release_current.py    proves every link of the chain current
```

A run with a failed or wrong lane is never recorded. A record keeps the commit
and whether the tree was dirty (records and content excepted), the BUCHAR tree,
the C++ compiler, both with versions and flags, Python and NumPy, the CPU, the
OS, the date, the trials and the sizes. The release routine re-records every
benchmark on the reference machine from a clean tree with the Stable tree,
before the release commit is chosen; the records, their content and the pages
are then committed like any other change. Two sets are recorded:
`cross_language` (every folder under `benchmarks/cross_language/` with a
`results/`) and `buchar` (`benchmarks/buchar/linear_solve/`).

| Script | Purpose | Commands and switches | When to run | Obligation |
| --- | --- | --- | --- | --- |
| `benchmarks/generate_content.py` | Draws every recorded benchmark's `content/` from its record alone, byte for byte: `results.md` and `provenance.md`, `ratio.svg` (each lane relative to C++, a reference row drawn apart) and `seconds.svg`, plus a paired figure where `PAIRS` names one (`heat2d`'s `units.svg`, `symbolic_jacobian`'s `symbolic.svg`); for the solver kind (`linear_solve`) a table per mode and `iterative.svg`, `direct.svg`, `accuracy.svg`, `quality.svg`. Refuses a benchmark holding two records, a record of another format, and a lane with no colour. Needs no compiler and nothing beyond the standard library. Imported by `render_snippet_docs.py` and `check_release_current.py` | `--check`: regenerate in memory and report missing, stale and unexpected files | After any `--record`; after changing a record, `generate_content.py`, or a benchmark's lane names; `--check` before a release | Mandatory after a record changes (the validator then fails on the stale page); Mandatory (`--check`) before a release |
| `benchmarks/cross_language/chudnovsky/pi.py`, `pi_reference.py`; `dijkstra/dijkstra.py`, `dijkstra_reference.py`; `heat2d/heat.py`, `heat_reference.py`; `interpreter/interpreter.py`; `knucleotide/knucleotide.py`, `knucleotide_reference.py`; `lu/lu.py`, `lu_reference.py`; `mandelbrot/mandelbrot.py`, `mandelbrot_reference.py`; `matmul/matmul.py`, `matmul_reference.py`; `nbody/nbody.py`; `spectralnorm/spectralnorm.py`, `spectralnorm_reference.py`; `symbolic_jacobian/jacobian.py` | A benchmark's Python lane (`<name>.py`), ranked with the other lanes, and its reference row (`<name>_reference.py`), a tuned library that is the source of truth for correctness and never ranked. A benchmark with no reference row uses its C++ lane as the oracle. The `heat2d`, `spectralnorm`, `mandelbrot`, `matmul` and `lu` references need NumPy | the program protocol: `<size> <trials>`; prints `seconds <smallest trial>`, then the result tokens | Never directly | Automatic, via that benchmark's `run.py` |

### Agent evaluation

Whether a fresh agent writes BUCHAR from the shipped `docs/for-ai/` files
alone is measured in `buchar-aieval`, a private repository beside the
canonical checkout (`DG-AIEVAL-TRANSFER-A`). It reads a staged image and
nothing in this tree, its runs are the maintainer's, and its
`harness/README.md` is the protocol. No script here belongs to it.

### Artwork, benchmarks, profiling and the agent hook

| Script | Purpose | Commands and switches | When to run | Obligation |
| --- | --- | --- | --- | --- |
| `src/scripts/windows/graphics/build_icons.py` | Rasterises the logo SVG masters with Inkscape and composes every icon, favicon and web image with Pillow. It does not write the VS Code extensions' `icon.png`, which are hand copies that `check_buchar_syntax.py` compares with `graphics/web/` | `--repo-root <dir>`, `--inkscape <exe>`, `--work <dir>`, all required. Run it through `build_icons.ps1 [-Python <path>] [-Inkscape <path>] [-WorkDir <dir>]`, which defaults to the `out/venv-graphics` interpreter, refuses a Pillow other than the one `requirements-graphics.txt` pins, finds Inkscape, and defaults the work directory to `out/graphics` | After changing a master SVG (see `docs/graphics.md`) | Mandatory then |
| `benchmarks/buchar/linear_solve/run.py` | Benchmarks the BUCHAR linear solvers, iterative and direct, across sizes and backends, and prints a timing table | `--build <dev\|stable>`; `--mode <speed\|accuracy\|quality>`, default `speed`; `--sizes 40,80`; `--lanes <list>`; `--iterations 50`; `--max-iterations <N>`, the accuracy-mode cap; `--restart 30`; `--trials 7`; `--repeats <N>`; `--min-seconds 1e-4`; `--max-repeats 4096`; `--tolerance 1e-8`; `--onemkl`; `-O <0-3>`, default 2; `--json <path>`; `--record <machine>`, every mode in one invocation into the tracked `results/<machine>.json`, refusing `--mode`, `--lanes` and `--repeats`. The SuperLU lanes need the SuperLU pack built (`build_superlu_provider.ps1`); `--onemkl` stages a oneMKL pack under `local/tmp/benchmarks/linear_solve/` and needs Intel's SDK, and its lane is published marked optional (DG-WEB-4-A) | To measure solver performance; with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `benchmarks/cross_language/chudnovsky/run.py` | Builds and runs pi by the Chudnovsky series as the same program in BUCHAR, C++ and Python (`pi.bu`, `pi.cpp`, `pi.py`), checks every lane's digits against `pi_reference.py` over Python's `int`, and prints a timing table | `--build <dev\|stable>`; `--digits 1000,10000,100000`; `--trials 3`; `--python-max-digits 10000`; `-O <0-3>`, default 2; `--cxx <compiler>`; `--timeout 1800`; `--json <path>`; `--record <machine>`: keep the run as the tracked `results/<machine>.json` | To compare BUCHAR code generation with C++ and Python (see its `README.md`); with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `benchmarks/cross_language/heat2d/run.py` | Builds and runs the 2-D explicit heat stencil as the same program in BUCHAR, BUCHAR with typed quantities, C++ and Python (`heat.bu`, `heat_units.bu`, `heat.cpp`, `heat.py`), checks every lane's values to a relative 1e-9 against `heat_reference.py` over NumPy, and prints a timing table. Requires NumPy | `--build <dev\|stable>`; `--sizes 100,300,1000`; `--trials 3`; `--python-max-size 300`; `-O <0-3>`, default 2; `--cxx <compiler>`; `--timeout 1800`; `--json <path>`; `--record <machine>`: keep the run as the tracked `results/<machine>.json` | To compare BUCHAR floating-point loops over a 2-D array with C++ and Python, and to measure what units cost at run time (see its `README.md`); with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `benchmarks/cross_language/knucleotide/run.py` | Generates the fasta sequence, then builds and runs k-mer counting as the same program in BUCHAR, C++ and Python (`knucleotide.bu`, `knucleotide.cpp`, `knucleotide.py`), checks every lane's report exactly against `knucleotide_reference.py` over `collections.Counter`, and prints a timing table | `--build <dev\|stable>`; `--lengths 100000,1000000`; `--trials 3`; `--python-max-length 1000000`; `-O <0-3>`, default 2; `--cxx <compiler>`; `--timeout 1800`; `--json <path>`; `--record <machine>`: keep the run as the tracked `results/<machine>.json` | To compare BUCHAR's string-keyed `assoc` with C++ and Python (see its `README.md`); with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `benchmarks/cross_language/spectralnorm/run.py` | Builds and runs the Benchmarks Game's spectral-norm as the same program in BUCHAR, C++ and Python (`spectralnorm.bu`, `spectralnorm.cpp`, `spectralnorm.py`), checks every lane's answer to a relative 1e-12 against `spectralnorm_reference.py` over NumPy - itself checked against the published answers - and prints a timing table. Requires NumPy | `--build <dev\|stable>`; `--sizes 100,1000,5500`; `--trials 3`; `--python-max-size 1000`; `-O <0-3>`, default 2; `--cxx <compiler>`; `--timeout 1800`; `--json <path>`; `--record <machine>`: keep the run as the tracked `results/<machine>.json` | To compare a BUCHAR floating-point loop behind a call per element with C++ and Python (see its `README.md`); with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `benchmarks/cross_language/nbody/run.py` | Builds and runs the Benchmarks Game's n-body as the same program in BUCHAR, C++ and Python (`nbody.bu`, `nbody.cpp`, `nbody.py`); there is no reference row, so the C++ lane is the oracle, checked against the published energies where a size has them, and every other lane is checked against it to a relative 1e-12 | `--build <dev\|stable>`; `--steps 1000,1000000,50000000`; `--trials 3`; `--python-max-steps 1000000`; `-O <0-3>`, default 2; `--cxx <compiler>`; `--timeout 1800`; `--json <path>`; `--record <machine>`: keep the run as the tracked `results/<machine>.json` | To compare BUCHAR record fields in an array of records with C++ and Python (see its `README.md`); with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `benchmarks/cross_language/interpreter/run.py` | Builds and runs a stack-machine bytecode interpreter summing the primes below n as the same program in BUCHAR, C++ and Python (`interpreter.bu`, `interpreter.cpp`, `interpreter.py`); there is no reference row, so the C++ lane is the oracle, checked against the published sums, and every other lane is checked against it exactly | `--build <dev\|stable>`; `--sizes 10000,100000,1000000`; `--trials 3`; `--python-max-size 100000`; `-O <0-3>`, default 2; `--cxx <compiler>`; `--timeout 1800`; `--json <path>`; `--record <machine>`: keep the run as the tracked `results/<machine>.json` | To compare BUCHAR's `match` over an `enum` with C++'s `switch` and Python's `match` (see its `README.md`); with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `benchmarks/cross_language/mandelbrot/run.py` | Builds and runs the Benchmarks Game's mandelbrot, without its bit packing, as the same program in BUCHAR, C++ and Python (`mandelbrot.bu`, `mandelbrot.cpp`, `mandelbrot.py`), plus a second C++ lane without the guards `std::complex` carries (`mandelbrot_unguarded.cpp`, built with `-fcx-limited-range`), checks every lane's two counts exactly against `mandelbrot_reference.py` over NumPy, and prints a timing table. Requires NumPy | `--build <dev\|stable>`; `--sizes 200,1000,4000`; `--trials 3`; `--python-max-size 1000`; `-O <0-3>`, default 2; `--cxx <compiler>`; `--timeout 1800`; `--json <path>`; `--record <machine>`: keep the run as the tracked `results/<machine>.json` | To compare BUCHAR `complex` arithmetic with C++'s, with and without its guards, and Python's (see its `README.md`); with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `benchmarks/cross_language/matmul/run.py` | Builds and runs the dense product of two n x n matrices as the same i-k-j triple loop in BUCHAR, C++ and Python (`matmul.bu`, `matmul.cpp`, `matmul.py`), plus a second BUCHAR lane that writes `a * b` (`matmul_operator.bu`), checks every lane's checksum exactly against `matmul_reference.py`'s NumPy `a @ b`, and prints a timing table. Requires NumPy | `--build <dev\|stable>`; `--sizes 100,300,1000`; `--trials 3`; `--python-max-size 300`; `-O <0-3>`, default 2; `--cxx <compiler>`; `--timeout 1800`; `--json <path>`; `--record <machine>`: keep the run as the tracked `results/<machine>.json` | To compare a BUCHAR loop over `matrix[float, n, n]` with C++'s and Python's, and with BUCHAR's own product (see its `README.md`); with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `benchmarks/cross_language/lu/run.py` | Builds and runs LU factorisation without pivoting of a diagonally dominant n x n matrix as the same program in BUCHAR, C++ and Python (`lu.bu`, `lu.cpp`, `lu.py`), checks every lane's checksum exactly against `lu_reference.py`'s NumPy rank-1 updates, and prints a timing table. Requires NumPy | `--build <dev\|stable>`; `--sizes 100,300,1000`; `--trials 3`; `--python-max-size 300`; `-O <0-3>`, default 2; `--cxx <compiler>`; `--timeout 1800`; `--json <path>`; `--record <machine>`: keep the run as the tracked `results/<machine>.json` | To compare a BUCHAR triangular loop nest over `matrix[float, n, n]` with C++'s and Python's (see its `README.md`); with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `benchmarks/cross_language/dijkstra/run.py` | Builds and runs Dijkstra's algorithm over a hand-written binary heap and a breadth-first search over a growing queue, on an n x n grid with generated weights, as the same program in BUCHAR, C++ and Python (`dijkstra.bu`, `dijkstra.cpp`, `dijkstra.py`), checks every lane's two sums exactly against `dijkstra_reference.py` over `heapq` and `collections.deque`, itself checked against the depth sum's closed form, and prints a timing table | `--build <dev\|stable>`; `--sizes 100,500,2000`; `--trials 3`; `--python-max-size 500`; `-O <0-3>`, default 2; `--cxx <compiler>`; `--timeout 1800`; `--json <path>`; `--record <machine>`: keep the run as the tracked `results/<machine>.json` | To compare a BUCHAR heap over `dynarray[int, ..]` and a `list[int]` queue with C++'s and Python's (see its `README.md`); with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `benchmarks/cross_language/symbolic_jacobian/run.py` | Builds and runs Newton's method for Burden and Faires' three-unknown system from every point of a side^3 lattice as the same program in BUCHAR, C++ and Python, with a second BUCHAR lane: `jacobian_symbolic.bu` derives its Jacobian with `@d` while compiling, `jacobian_hand.bu`, `jacobian.cpp` and `jacobian.py` write it out; there is no reference row, so the C++ lane is the oracle, checked against the published root, and every other lane is checked against it - the converged count exactly, the sum of the roots to a relative 1e-9 | `--build <dev\|stable>`; `--sides 22,47,100`; `--trials 3`; `--python-max-side 47`; `-O <0-3>`, default 2; `--cxx <compiler>`; `--timeout 1800`; `--json <path>`; `--record <machine>`: keep the run as the tracked `results/<machine>.json` | To measure whether a Jacobian derived by `@d` runs as fast as one written by hand, and to compare both with C++ and Python (see its `README.md`); with `--record`, to re-make the record its page is drawn from (see [Benchmark records and content](#benchmark-records-and-content)) | Optional; `--record` Mandatory before a release |
| `src/scripts/windows/profiling/sample_profile.py` | A sampling profiler for a Windows x64 program: suspends its main thread every half millisecond, walks the stack with dbghelp, and prints self, inclusive and caller-to-leaf shares by function, naming exe frames through `llvm-nm` and DLL frames from their export tables. Callers above a function without an unwind entry read `<caller lost>`; since `BUCLE/UNWIND-1` no BUCLE-emitted function that calls or reserves stack lacks one | `--build <dev\|stable>` (picks the toolchain that reads the symbols); `--llvm-bin <dir>`; `--interval 0.5` (ms); `--top 25`; `--annotate <name>` (per-instruction shares of one function); `--json <path>`; then `-- <program.exe> [arguments]` | To find where a compiled program spends its time | Optional |
| `.claude/hooks/block_git_refwrites.py` | A pre-tool-use hook for Claude Code. It denies Bash commands carrying a Git verb that writes refs, history or remotes, or destroys work, and lets the read-only forms through. It is a backstop, not the whole policy: `git add` and creating a branch without a flag pass it, though `AGENTS.md` reserves both for the maintainer | reads the tool-call JSON on standard input | Run by `.claude/settings.json` before every matching Bash call | Automatic |

### Legacy compatibility shims

Each one only rewrites its arguments into a `tests/harness/test.py` command.
They predate the unified harness and stay so that old notes still work. Use
`test.py` instead. None of them passes `--build` on, so with both trees built,
set `BUCLE_BUILD` before calling one.

| Script | Forwards to | Notes |
| --- | --- | --- |
| `tests/harness/python/test.py` | `run <pascalli\|bubas> <suite> --strategy parity`, or `update` with `--update` | `<frontend\|sem\|compile\|all>`; `sem` means `compile`; always adds `--deep` for PASCALLI compile. Switches: `--update`, `--write-missing`, `--force`, `--filter`, `--path` |
| `tests/harness/python/run.py` | `run pascalli frontend --strategy parity [--filter <arg>]` | One optional positional filter. `run_run.bat` calls it |
| `tests/harness/python/run_sem.py` | `run pascalli compile --strategy parity --deep [--filter <arg>]` | `--deep` is always on |
| `tests/harness/python/update_golden.py` | `update pascalli frontend [--case <basename>]` | `--write-missing`, `--force`; one of them is required. `run_update_golden.bat` calls it |
| `tests/harness/python/update_golden_sem.py` | `update pascalli compile --deep [--case <basename>]` | Also rewrites the semantic, BIR and LLVM goldens |
| `tests/harness/python/run_bubas_compile.py` | `run bubas compile --strategy parity`, or `update ... --force` with `--write-golden` | One optional positional filter |
| `tests/harness/python/run_bubas_frontend.py` | `run bubas frontend --strategy parity`, or `update` with `--update` | `--write-missing`, `--force` |
| `tests/harness/python/diagnose_timings.py` | `diagnose <rows>` | `--suite <alias>`, repeatable; accepts the old row names, `pascalli-sem` and `buchar` among them |
| `tests/buchar/harness/run_compile.py` | `run buchar compile --strategy parity`, or `update ... --force` with `--write-golden` | One optional positional filter; `--timings` |
| `tests/bubas/harness/run_compile.py` | `tests/harness/python/test.py bubas compile` | Two shims deep. `--write-golden` does not work: no `--force` or `--write-missing` reaches `update`, which then refuses |
| `tests/bubas/harness/run_parse.py` | `tests/harness/python/test.py bubas frontend` | One run per positional filter. It reads `sys.argv` raw, so `--help` is taken as a filter |
| `tests/bubas/harness/update_golden.py` | `tests/harness/python/test.py bubas frontend --update` | `--write-missing`; without it, `--force` is assumed |

### Library modules

These are imported by the scripts above and are never run directly.

| Module | Role |
| --- | --- |
| `tests/harness/bucle_locator.py` | The one authority for which compiler a test uses. See [Choosing the compiler](#choosing-the-compiler) |
| `tests/harness/bucle_harness/cli.py` | Argument parsing and dispatch for `test.py` |
| `tests/harness/bucle_harness/commands/diagnose.py` | `test.py diagnose` |
| `tests/harness/bucle_harness/legacy.py` | Runs `check_regen_idempotence.py` for `test.py idempotence` |
| `tests/harness/bucle_harness/scheduler.py` | Parallel runs in a fixed order; exclusive cases run serially after the parallel batch |
| `tests/harness/bucle_harness/model.py`, `reporting.py`, `progress.py`, `process.py` | Run records, the summary, the progress line, and process and path helpers |
| `tests/harness/bucle_harness/deep.py`, `heap.py`, `fault.py` | The `--deep` layer, the `expect_heap_balance` lane, and the `expect_alloc_fault` sweep |
| `tests/harness/bucle_harness/languages/*.py` | One adapter per language and suite. `behavior.py` serves PASCALLI and BUBAS compile, configured by `pascalli.py` and `bubas.py`; `frontend.py` serves all three frontends, configured by `pascalli_frontend.py`, `bubas_frontend.py` and `buchar_frontend.py`; and `buchar.py` is BUCHAR compile |
| `src/scripts/windows/packaging/editor_packages.py` | Makes a release's editor downloads from the staged image's `editors/` and compares them with `editors/` in the tree. Imported by `release.py`, `web_export.py` and `check_release_current.py`; tested by `tests/packaging/test_editor_packages.py` |
| `tests/harness/bucle_harness/__init__.py`, `commands/__init__.py`, `languages/__init__.py` | Package markers |
| `tests/harness/python/harness_common.py` | The older helper set the `check_*` scripts under `tests/harness/python/` import |
| `benchmarks/cross_language/driver.py` | What every cross-language benchmark's `run.py` shares: the common options, building the BUCHAR and C++ lanes - a C++ lane with flags of its own beside the shared ones - running a program at a size, checking it against the reference or an oracle lane, the table, the JSON, and the record with its provenance. `benchmarks/buchar/linear_solve/run.py` borrows its provenance helpers. See `benchmarks/cross_language/README.md` |
