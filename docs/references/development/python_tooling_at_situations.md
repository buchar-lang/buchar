<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Python Tooling by Situation

The complete sequence of Python tool commands for each recurring process in
this repository: starting a phase, closing it, integrating it, and refreshing
what the installer image and the web export carry. The
[Python Tooling Reference](python_tooling_reference.md) says what each script
does and which switches it takes; this page says which of them to run, in what
order, in each situation. Where the two disagree, the reference and the
contract it cites win, and this page is the one to correct.

Related references:

* [Python Tooling Reference](python_tooling_reference.md) - every script, its
  switches and its obligations
* [Tooling recall sheets](tooling/tooling_00_index.md) - each situation below,
  and the installer build, as bare commands with one-line comments
* [Work Tracking Contract](work_tracking_contract.md) - phase codes, `todo.md`
  and phase logs
* [Git Pipeline](git_pipeline.md) - branch roles and the merge stages
* [Validation Commands](validation_commands.md) - which harness command
  validates which change
* [Building the installer from scratch](installer_from_scratch.md) - the full
  release routine, of which situations 4 to 10 are parts

## How to read this page

Each command carries one of the reference's four obligations, abbreviated:

| Mark | Meaning |
| --- | --- |
| **[M]** | Mandatory: policy or a contract requires it, or a later gate fails without it |
| **[R]** | Recommended: the documented validation step; no gate enforces it |
| **[O]** | Optional: a diagnostic or inspection aid |
| **[M if ...]**, **[R if ...]** | The obligation applies only under the stated condition |

Every command runs from the root of the named worktree, in PowerShell, with
Python 3.10 or newer (3.13 for the HTML documentation render). Steps in Git,
CMake or `bucle gen` are shown only where the Python steps depend on them, and
are marked *(not Python)*.

**Who runs what.** An agent works only in its own phase worktree and never
writes Git refs (`AGENTS.md`, *Development and Git safety*). Situations 1 and 2
are the agent's. Situation 3 is the maintainer's, in the integration worktree.
Situations 4 to 10 have two halves: a **content half**, which changes tracked
files and is therefore phase work, done by an agent in a phase worktree; and a
**publication half**, which builds the image or the export from a clean commit
and is the maintainer's, in the worktree the release is cut from.

## Before any situation: name the compiler

Both trees are normally built, and every script that needs a compiler refuses
to guess between them. Pass `--build <dev|stable>` to every script that takes
it, and set the environment for the scripts that take only the environment:

```powershell
$env:BUCLE_BUILD = "dev"     # [M if both trees are built] for env-only scripts; "stable" when publishing
```

Phase work uses **Dev**. Publication uses **Stable**, because it compiles from
the submitted `languages/<lang>/` sources and needs no generated input.

---

## 1. Starting a phase on a fresh branch

*Who: the agent, in its own worktree, on the branch the maintainer created
from `integration`.*

Check the worktree before anything else *(not Python)*:

```powershell
git worktree list                        # identify this worktree; never assume a path
git status --short                       # must print nothing
git branch --show-current                # <agent>/<part>/<code>, never main or integration
git merge-base --is-ancestor integration HEAD; $?   # True: based on the current integration
```

If the worktree is dirty, detached, on `main` or `integration`, or not based
on `integration`, stop and report. Then regenerate and build Dev *(not Python;
`AGENTS.md`, Safety rule 6)*: a fresh branch carries an `out/generated/` from an
older baseline, and a Dev build from it is a compiler older than the branch.

```powershell
$bucle = "out/build/llvm-mingw-release-dev-win/bin/Release/bucle.exe"
foreach ($lang in "buchar", "pascalli", "bubas") { & $bucle gen --language $lang }
cmake --build --preset build-llvm-mingw-release-dev
```

Then the Python sequence:

```powershell
# 1  [M] Regenerate the phase index and read it (DT7). Confirm the branch's
#        code is not already in use for this part; read out/docs/phase_index.md.
python tests/docs/generate_phase_index.py

# 2  [M] Add the phase's capped entry to docs/todo.md (by hand), with its
#        **Kind:** feature-implementation | fix | other-maintenance (DT11), and
#        any gate it opens, with a forecast Route, in a gate table or the
#        specification (DR4). Then validate: editing todo.md makes the
#        validator mandatory.
python tests/docs/validate_agent_docs.py

# 3  [M if step 2 reports stale log metadata (DT5)] A phase the maintainer
#        committed since its log was written still says `pending`. Repair it,
#        then regenerate the index and validate again.
python tests/docs/sync_log_metadata.py --check    # what it would change
python tests/docs/sync_log_metadata.py
python tests/docs/generate_phase_index.py
python tests/docs/validate_agent_docs.py
```

Optional baselines, so that a failure inherited from `integration` is not later
mistaken for one the phase caused:

```powershell
# 4  [O] The suites the phase will touch, on the freshly built Dev tree.
python tests/harness/test.py run <lang> <frontend|compile> --strategy hardcoded --jobs auto --build dev

# 5  [O] Generated pages and benchmark content inherited current. Both are
#        read-only; the validator in step 2 already includes the first.
python tests/docs/render_snippet_docs.py --check
python benchmarks/generate_content.py --check
```

Do not run `test.py idempotence` as a baseline: it rewrites `languages/<lang>/`
through `bucle submit`, and leaves the fresh worktree dirty if the inherited
submission was stale.

---

## 2. Closing a phase: the agent's work is finished

*Who: the agent, in its own worktree, before reporting completion. The worktree
is left uncommitted for the maintainer.*

### 2a. Validation by what changed

Run every row that matches the phase. Start narrow, with `--case` or
`--filter`, and broaden to the full suite before reporting.

| What the phase changed | Command | Mark |
| --- | --- | --- |
| A language feature, during the campaign | `python tests/harness/test.py run <lang> <suite> --strategy campaign --parity-case <case> --jobs auto --build dev` | [R] |
| A new or changed case; closing the phase | `python tests/harness/test.py run <lang> <suite> --strategy parity --jobs auto --build dev` | [M] |
| Shared infrastructure (core, generator, lowering, backend, runtime) | all six suites: `python tests/harness/test.py run all all --strategy parity --jobs auto --build dev` | [M] |
| Semantic tables, BIR or LLVM IR are relevant | the same run with `--deep` | [R] |
| Goldens to accept | `python tests/harness/test.py update <lang> <suite> --case <case> --write-missing --build dev` (`--force` for an existing golden; `--deep` also writes the sem, BIR and LLVM goldens) | [M], the only accepted way |
| Generator, template, manifest or language JSON | `python tests/harness/test.py idempotence --language <lang> --build dev`; then `git status` | [M] |
| The cut-CLI tool layer (`src/gen/templates/tools/*.tpl`, `emit_tools.cpp`, a manifest's `tools` block) | `bucle gen --language <lang>`, `bucle submit --language <lang> --what tools`, then build **both** presets *(not Python)* and exercise the command with each tree's cut CLI. Both presets compile the cut CLI from the submitted `languages/<lang>/tools/`, so a Dev build alone runs the old one | [M] |
| The phase submitted to `languages/<lang>/` | build `build-llvm-mingw-release-stable` *(not Python)*, then the touched suites with `--build stable` | [R] |
| `tests/harness/**` | `python -m unittest discover -s tests/harness/selftest -p "test_*.py"` | [R] |
| Any BUCHAR change | `python tests/runtime/check_vocabulary_agreement.py` | [R]; [M] for a new runtime symbol, `provides` entry, mode, delimiter, variant alternative, or math builtin an `expr` body may call |
| A runtime fragment, its flags or target, a private or provider header, the CRT or platform allowlist, the JIT symbol policy | `python tests/runtime/check_runtime_fragments.py` | [M] |
| A new runtime symbol or a changed signature | `python tests/runtime/harvest_runtime_abi.py --write-baseline` (diff it, keep only your rows), then `check_runtime_abi.py` and `check_vocabulary_agreement.py` | [M] |
| How a fragment is compiled | `python tests/runtime/check_reproducible_paths.py --build dev` | [M] |
| Runtime materialization or P5 ownership | `python tests/runtime/check_runtime_ownership.py` | [R] |
| Lowering, backend, target descriptor or link recipe | `python tests/runtime/check_program_target.py` | [R] |
| A file joins the sysroot, `licenses/` or NOTICE | `python tests/runtime/check_license_notices.py --build dev` | [M] |
| A specific runtime surface (dynamic loader, child process, socket, `io.plot.serve`, module path, `.bud` transfer) | its checker under `tests/runtime/` or `tests/buchar/`, as the reference's catalogue lists | [R] |
| The direct-solver provider registry, loader or pack layout | `python tests/providers/check_direct_providers.py --build dev` | [M] |
| An example, or anything its output depends on | situation 4, content half | [M] |
| A guide or page master, or a case a guide cites | `python tests/docs/render_snippet_docs.py`, then `--check` | [M] |
| A language feature added or changed (a `feature-implementation` phase), or a case a feature catalogue cites | edit `docs/languages/<lang>/authoring/<lang>_features.json`, then `python tests/docs/render_snippet_docs.py` and `--check`, which regenerate and check the status page ([Feature Catalogue Contract](feature_catalogue_contract.md)) | [M] |
| A decision gate resolved | `python tests/docs/decision_routes.py <governing-path>` names the home; append the record there, then `python tests/docs/decision_routes.py --check` ([Decision Record Contract](decision_record_contract.md)) | [M] |
| A shipped documentation page | situation 5, content half | [R] |
| A benchmark, its record, `driver.py` or `generate_content.py` | situation 7 or 8, content half | [M] |
| `render_snippet_docs.py` itself | `python tests/docs/render_snippet_docs.py --self-test`; `python tests/docs/test_render_snippet_docs.py` | [R] |
| `render_feature_status.py` or `decision_routes.py` itself, or the routing table | `python tests/docs/render_feature_status.py --self-test`; `python tests/docs/decision_routes.py --self-test` | [R] |
| An editor adapter, fixture, icon or the diagnostic format | `python tests/editors/check_buchar_syntax.py --build dev` | [R] |
| A diagnostic code, a language's diagnostic registry, a call site emitting a code or core key, or an error page master (`docs/languages/<lang>/authoring/errors/`) | `python tests/diagnostics/check_diagnostic_codes.py` | [M] |
| A formatter | `python tests/<lang>/fmt/run_fmt.py` | [R] |
| A formatter, its generator or engine, or a grammar's expression levels | `python tests/harness/check_fmt_roundtrip.py --build dev` | [R] |
| `bglab`, the grammar parser, `#lexer` handling or the AST engine | `python tests/bglab/run_bglab.py --build dev` | [R] |
| `bglab`'s views, or a starter grammar under `examples/bglab/` | `python tests/bglab/check_starters.py --build dev` | [R] |
| The `.bg` extension's parse tree view, or `bglab`'s diagnostics or `html` page | `python tests/editors/check_bg_extension.py --build dev` | [R] |
| Where either parser runs a grammar snippet, the parser emitter or its templates, or a provider adapter | `python tests/harness/check_snippet_trace_parity.py --build dev` | [R] |
| A `languages/buchar/stdlib/*.bu` module | `python tests/docs/check_stdlib_provenance.py` | [R] |
| `editor_packages.py` or the editors inventory | `python tests/packaging/test_editor_packages.py` | [O] |
| What the install image contains | situation 4 or 5, publication half, as far as `check_install_image.py` | [R] |

### 2b. The closing sequence, every phase

```powershell
# 1  (by hand) Write docs/references/development/logs/<part>-<code>.md with
#    **Commit:** pending and the date, **Kind:**, and - for a
#    feature-implementation phase, or any phase that changed a catalogue entry -
#    **Features:** <lang>:<id>, ... (or `none` for a capability no catalogue
#    covers) (DT11). Record every gate the phase resolved in its home. Remove
#    the phase from docs/todo.md; move a closed specification beside the log
#    as <part>-<code>.spec.md.

# 2  [M] Regenerate the index: the new log must appear under its code.
python tests/docs/generate_phase_index.py

# 3  [M] The validator, at the end of every phase. It includes the
#        decision-record rules (DR1-DR7), the phase kinds (DT11) and the
#        render check of every generated page, the status pages among them.
python tests/docs/validate_agent_docs.py

# 4  [M if a document written by the phase quotes a command or a compiler
#        diagnostic] - a phase log usually does.
python tests/runtime/check_reproducible_paths.py --tracked

# 5  [R if the phase added a file or a new kind of file]
python tests/docs/check_license_headers.py

# 6  [R] (not Python) whitespace and line endings
git diff --check
```

Report the four completion fields: files changed, generated files
regenerated, validated (every command above that ran, with its result and
every failure), remaining risk.

### 2c. After the maintainer commits

The log still says `pending`. Whoever next works in that line of history - the
maintainer on `integration` (situation 3, step 8) or the next phase at its
start (situation 1, step 3) - runs:

```powershell
python tests/docs/sync_log_metadata.py    # [M] pending -> the commit's hash and date
python tests/docs/generate_phase_index.py # [M]
```

---

## 3. Merging a phase branch into the integration worktree

*Who: the maintainer, in the integration worktree (`git worktree list`). No
agent runs anything here.* Promotion rule G3: validation runs here, after the
merge and before `main` moves.

*(Not Python)* merge, regenerate, and build both trees:

```powershell
git merge --no-ff <agent>/<part>/<code>
$bucle = "out/build/llvm-mingw-release-dev-win/bin/Release/bucle.exe"
foreach ($lang in "buchar", "pascalli", "bubas") { & $bucle gen --language $lang }
cmake --build --preset build-llvm-mingw-release-dev
cmake --build --preset build-llvm-mingw-release-stable
```

Regenerating first matters here as in a fresh worktree: `out/generated/` is per
worktree, and the integration worktree's predates the merge.

```powershell
# 1  [M] (G3) The language harnesses. The merged phase's suites at least; all
#        six when it touched shared infrastructure or when two phases landed
#        since the last validation, because two phases that each passed alone
#        can fail together.
python tests/harness/test.py run all all --strategy parity --jobs auto --build dev

# 2  [R if the phase submitted to languages/<lang>/] Stable compiles from the
#        submitted sources, so it is the tree a release will use.
python tests/harness/test.py run <lang> <suite> --strategy hardcoded --jobs auto --build stable

# 3  [M if the merge needed a hand resolution in docs/todo.md, a log, a
#        decision home, a feature catalogue, AGENTS.md, CLAUDE.md or GEMINI.md;
#        R otherwise] The validator. It also renders every generated page in
#        memory, the status pages among them, so two phases that left a page
#        stale between them fail here; and it checks every decision record's
#        route and every phase kind.
python tests/docs/validate_agent_docs.py

# 4  [R] The submitted Stable sources match what the generator produces now.
#        Prints OK even when it rewrote files: `git status` is the verdict.
python tests/harness/test.py idempotence --build dev
git status --short

# 5  [R if the phase changed anything an example's output depends on]
#        Rewrites examples/**/results/; on a current tree byte for byte.
python tests/examples/check_examples.py --build dev
git status --short

# 6  [R] Benchmark content still what its records draw (read-only).
python benchmarks/generate_content.py --check

# 7  [O] Per-suite timings. Its default row set includes `idempotence`, so it
#        rewrites the Stable trees as step 4 does.
python tests/harness/test.py diagnose --build dev
```

**Resolving a conflict in a derived or routed file.** Never hand-merge a
generated page: take either side, then run `python tests/docs/render_snippet_docs.py`
and commit what it writes. That covers the status pages, whose two sides differ
only because two phases changed the catalogue. Merge the catalogue
`<lang>_features.json` itself by hand: it keeps one feature per line, so the
two phases' entries are separate lines. A conflict in a decision home is two
appended records; keep both. A record a phase branch added to a file that no
longer exists, such as the former `docs/visions.md`, is re-homed:
`python tests/docs/decision_routes.py <its governing path>` names the file.

A change left by step 4 or 5 means a merged phase did not commit a
regeneration. G3 says to fix forward with a commit on `integration`, and
`git reset --hard ORIG_HEAD` is the only sanctioned unwind, while `main` has
not moved.

After the merge commit, record the phase's hash in its log - the
`DOCS: record <part>/<code> ... commit hashes, regenerate index` commits in the
history are this step:

```powershell
# 8  [M] pending -> hash and date; then the indexes and the validator.
#        generate_phase_index.py writes out/docs/decision_index.md as well.
python tests/docs/sync_log_metadata.py --check
python tests/docs/sync_log_metadata.py
python tests/docs/generate_phase_index.py
python tests/docs/validate_agent_docs.py
```

Then promote *(not Python)*: `git merge --ff-only integration` in the
canonical worktree, and push both branches.

---

## Two shared tails

Situations 4 and 5 end by staging an image; situations 6 to 10 end by writing
the web export. Both tails are described once here.

### Tail I: stage and audit the installer image

*Who: the maintainer, in a clean worktree whose `HEAD` carries the change.*

```powershell
cmake --preset llvm-mingw-release-stable          # (not Python) regenerates the install rules; fixes commit and version
cmake --build --preset build-llvm-mingw-release-stable

# I0 [M] The version every folder below is named by, as that configure fixed
#        it: <major>.<minor>.<release> (DG-INSTALL-9-A). <version> below is $v.
$v = python src/scripts/windows/packaging/release.py --build stable --print-version

# I1 [M] The documentation the image installs is out/docs/html-buchar/, as last
#        rendered: render it now, after the content gates.
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py

# I2 [M] Nothing missing: no `missing:` line at the bottom.
python tests/packaging/install_set.py
python tests/packaging/install_set.py --list --component <docs|examples>   # [O] inspect members

# I3 [M for an image] Stage, audit (check_install_image.py, which itself runs
#        check_rendered_image.py --root, check_license_notices.py --image and
#        check_reproducible_paths.py --image, and runs `buchar explain` on
#        every error page from the non-ASCII copy), package, record - for
#        BUCHAR and then bglab (out/install/<version>-bglab).
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image

# I4 [M if the audit reports image_baseline_buchar.txt and every difference is a path
#        a merged phase added or removed on purpose] Re-record, review, and
#        commit it in a phase - then restart from a clean commit. Never from
#        an image built without oneMKL.
python tests/packaging/check_install_image.py --image out/install/<version>-buchar --write-baseline
git diff tests/packaging/image_baseline_buchar.txt
#        The same for bglab's image and image_baseline_bglab.txt:
python tests/packaging/check_install_image.py --product bglab --image out/install/<version>-bglab --write-baseline

# I5 [R] Install, use and uninstall in Windows Sandbox, every installer in
#        one session.
python tests/packaging/check_sandbox_install.py
```

Without `release.py`, `cmake --install` into a directory under `out/` followed
by `python tests/packaging/check_install_image.py --image <dir>` **[R]** audits
the same image without packaging it.

### Tail W: write and prove the web export

There is **no partial export**: `web_export.py` writes every section -
documentation, examples, release, identity - from the tree as it is, whichever
part prompted the refresh. So every refresh of the web export, situations 6 to
10, ends with the same commands, and each of them refreshes all the others'
content too. That is why each situation's content half must leave the whole
tree current, not only its own part.

*Publication - the maintainer, in a clean release worktree, after the
[freshness gates](#freshness-gates-on-the-release-commit) below:*

```powershell
# W1 [M for publication] A release record to bind to: tail I, step I3.

# W2 [M] Write the export, bound to the record. Renders the documentation again
#        with out\venv-docs and copies examples/ directly.
python src/scripts/windows/packaging/web_export.py --build stable `
    --release-record out/package/buchar-<version>-win-x64-release.json `
    --release-record out/package/bglab-<version>-win-x64-release.json --replace

# W3 (in the buchar-lang worktree, under its own README) import and verify.

# W4 [M] Everything is HEAD, clean: record, export, examples, benchmark
#        records and figures, editor downloads, and the site's import.
python tests/packaging/check_release_current.py --build stable --site <buchar-lang-worktree>
```

*Preview - an agent in a phase worktree, to see what the export would carry:*

```powershell
# [O] No record: `buchar/release/` is absent and BUCHAR is publishable: false.
python src/scripts/windows/packaging/web_export.py --build dev --out out/web-export --replace

# [O] The example and benchmark-figure checks are the evidence. The record,
#     release and editor-download checks fail, and must: no release was cut
#     and the tree is dirty.
python tests/packaging/check_release_current.py --build dev --export-root out/web-export
```

### Freshness gates on the release commit

Before either tail, on the clean commit to publish, prove that every committed
copy matches the tree and the compiler. Each must leave `git status` empty; a
change means the commit is not current, and the fix is a phase, not a release
step.

```powershell
python tests/harness/test.py idempotence --build stable    # [M] submitted sources
python tests/examples/check_examples.py --build stable     # [M] example results
python benchmarks/generate_content.py --check              # [M] benchmark content
python tests/docs/render_snippet_docs.py --check           # [M] generated pages
git status --short                                         # must print nothing
```

---

## 4. Refreshing the BUCHAR examples for the installer image

The image's `examples` component installs `examples/buchar/<bundle>/`, sources
and recorded `results/`, for the bundles `shipped_docs.EXAMPLE_BUNDLES` names;
each example also has a generated page in the `docs` component that quotes
those results.

### Content half, situation 4 (agent, phase worktree, Dev)

```powershell
# 1  [M] Build and run every example, plain, per configs/*.txt and in present
#        mode; rewrites results/. Iterate with --filter, then run everything.
python tests/examples/check_examples.py --build dev --filter <bundle>/<name>
python tests/examples/check_examples.py --build dev

# 2  [M] The example pages quote results/: re-render, then check.
python tests/docs/render_snippet_docs.py
python tests/docs/render_snippet_docs.py --check

# 3  [M if an example or a bundle is added or removed] edit
#        tests/docs/shipped_docs.py (RENDERED_PAGES; EXAMPLE_BUNDLES for a
#        bundle) and tests/packaging/image_baseline_buchar.txt by hand, then:
python tests/docs/shipped_docs.py --list --what examples                    # [O] confirm
python tests/docs/check_doc_closure.py                                      # [R]
python tests/docs/check_shipped_commands.py                                 # [R]
python tests/docs/scan_doc_constructs.py                                    # [R]
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check     # [R]

# 4  [R] New files carry their header; recorded consoles and pages carry no
#        path of this machine.
python tests/docs/check_license_headers.py
python tests/runtime/check_reproducible_paths.py --tracked

# 5  [M] Then situation 2b.
python tests/docs/validate_agent_docs.py
```

A new bundle, or a change to which examples ship, changes DG-INSTALL-1-H and is
a decision gate before it is an edit.

### Publication half, situation 4 (maintainer)

The [freshness gates](#freshness-gates-on-the-release-commit) - in particular
`check_examples.py --build stable`, which must leave `results/` byte-identical -
then [tail I](#tail-i-stage-and-audit-the-installer-image).

---

## 5. Refreshing the documentation for the installer image

The image's `docs` component installs `out/docs/html-buchar/`: every page
`shipped_docs.RENDERED_PAGES` names, rendered. Some pages are generated from a
master under `docs/languages/buchar/authoring/` (the AI guide, three user
pages, BUCHAR by Example, the error pages and their index, the example and the
benchmark pages); the rest are written by hand. A page of a family the
`DG-INSTALL-1-H` table already admits - a book, error, example or benchmark
page - joins the set without a new gate; any other page needs one.

### Content half, situation 5 (agent, phase worktree)

```powershell
# 1  [M if a master, or a harness case a guide cites, changed] Render and check.
#        A guide snippet's case must also pass parity (situation 2a).
python tests/docs/render_snippet_docs.py
python tests/docs/render_snippet_docs.py --check

# 2  [M if a page joins or leaves the shipped set] edit shipped_docs.py
#        (RENDERED_PAGES and REASON - a change to DG-INSTALL-1-H, so a gate
#        first) and image_baseline_buchar.txt.
python tests/docs/shipped_docs.py --list           # [O] the set, in reading order
python tests/docs/shipped_docs.py --reasons        # [O] why each page ships

# 2b [M if an error page is added] Its master is
#        docs/languages/<lang>/authoring/errors/<code>_master.md, drawing on a
#        compile-error case whose golden reports the code and a compile-pass
#        repair; the registry marks the code `"documented": true`; the page
#        joins RENDERED_PAGES and image_baseline_buchar.txt (its .html and its
#        docs/markdown/ .md). The index row is rendered from the registry.
python tests/diagnostics/check_diagnostic_codes.py

# 3  [R] The shipped-documentation checks, in this order.
python tests/docs/check_doc_closure.py
python tests/docs/check_shipped_commands.py
python tests/docs/scan_doc_constructs.py
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py
python tests/docs/check_rendered_image.py --stage
python tests/docs/check_rendered_image.py --preview      # [O] keep a copy to read in a browser

# 4  [R if the renderer, the corpus's constructs or the shell layout changed]
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --self-test
python tests/docs/scan_doc_constructs.py --write         # [O] out/docs/markdown_constructs.md

# 5  [M if a page quotes a command or a compiler diagnostic]
python tests/runtime/check_reproducible_paths.py --tracked

# 6  [M] Then situation 2b.
python tests/docs/validate_agent_docs.py
```

### Publication half, situation 5 (maintainer)

The [freshness gates](#freshness-gates-on-the-release-commit), then
[tail I](#tail-i-stage-and-audit-the-installer-image). Step I1 renders the
documentation the image will carry; skipping it installs whatever an earlier
render left in `out/docs/html-buchar/`.

---

## 6. Refreshing the BUCHAR examples for the web export

The export's `examples/` is copied straight from `examples/buchar/<bundle>/`,
and its `docs/` holds the example pages, rendered again. Both are therefore
exactly what the commit holds: refreshing the examples on the website means
committing current examples and exporting that commit.

1. **Content half** - [situation 4's content half](#content-half-situation-4-agent-phase-worktree-dev),
   unchanged.
2. **Freshness gates** on the release commit - `check_examples.py --build stable`
   **[M]** above all, since the export copies `results/` as committed.
3. **[Tail W](#tail-w-write-and-prove-the-web-export)**. Step W4 compares the
   exported bundles with `examples/` file by file and fails on any difference.

---

## 7. Refreshing the cross-language benchmarks for the web export

A benchmark page quotes figures and tables that `generate_content.py` draws
from the benchmark's record, `results/<machine>.json`. Timings cannot be
regenerated as example results are, so refreshing them means **recording
again**, on the reference machine (DG-WEB-3-C, R1). Requirements: NumPy, for
the references that use it; the C++ compiler, read from the BUCHAR tree's
`CMakeCache.txt` (`--cxx` names one when it cannot be read).

### Re-recording for a release (the recording half)

*On the reference machine, in a clean worktree at a commit that already holds
every benchmark source change, with the Stable tree built. The machine should
be otherwise idle.*

The machine name must be the one the existing records carry
(`Get-ChildItem benchmarks/cross_language/*/results`):
`generate_content.py` refuses a benchmark holding two records rather than
choose between them. Changing the reference machine is the maintainer's
decision, and means removing the old records.

```powershell
$machine = "<the existing record's name>"

# 1  [M] Record every benchmark that has a results/ folder, at its default
#        sizes, with 10 trials. Record them all before step 2: a record's `dirty` flag ignores
#        records and content, but not the pages step 3 rewrites.
Get-ChildItem benchmarks/cross_language -Directory |
  Where-Object { Test-Path (Join-Path $_.FullName "results") } |
  ForEach-Object { python "benchmarks/cross_language/$($_.Name)/run.py" --build stable --trials 10 --record $machine }

# 2  [M] Draw every content/ from the records, then confirm.
python benchmarks/generate_content.py
python benchmarks/generate_content.py --check

# 3  [M] Re-render the pages that quote the content, then confirm.
python tests/docs/render_snippet_docs.py
python tests/docs/render_snippet_docs.py --check

# 4  [R] The pages render and resolve.
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check

# 5  [M] The validator.
python tests/docs/validate_agent_docs.py
```

A run in which any lane is `WRONG` or `FAILED` writes no record; investigate it
as a defect, never by editing the record. The records, content and pages are a
change: a phase commits them, they are merged, and the release starts from the
commit that carries them. Prose on a page that interprets the numbers is the
author's to re-check; nothing checks it.

### Adding or changing a benchmark (the content half)

*Agent, phase worktree, Dev.* The campaign's phases (`BUCHAR/BENCHMARK-4` to
`-8`) each ran this sequence:

```powershell
# 1  [R] Iterate on the benchmark without recording: every lane must agree.
python benchmarks/cross_language/<name>/run.py --build dev --sizes <small>
python benchmarks/cross_language/<name>/run.py --build stable --sizes <small>   # [R] both trees agree

# 2  [M for a new page] Record it, so the page has something to draw. A record
#        made in an uncommitted worktree is dirty, and step W4 refuses it at
#        release until it is recorded again - by design.
python benchmarks/cross_language/<name>/run.py --build dev --trials 10 --record <machine>

# 3  [M] Content and pages.
python benchmarks/generate_content.py
python benchmarks/generate_content.py --check
python tests/docs/render_snippet_docs.py
python tests/docs/render_snippet_docs.py --check
python tests/docs/render_snippet_docs.py --self-test        # [R]
python tests/docs/test_render_snippet_docs.py               # [R]

# 4  [M for a new page] (by hand) its master under
#        docs/languages/buchar/authoring/benchmarks/cross_language/, its row in
#        the method master and in benchmarks/cross_language/README.md,
#        shipped_docs.py, the image_baseline_buchar.txt paths, and a row in the
#        Python Tooling Reference. Then the shipped-documentation checks:
python tests/docs/shipped_docs.py
python tests/docs/check_doc_closure.py
python tests/docs/check_shipped_commands.py
python tests/docs/scan_doc_constructs.py
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --self-test
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py
python tests/docs/check_rendered_image.py --stage
python tests/docs/check_license_headers.py

# 5  [R] A preview export (tail W, preview): the figures are exported unchanged.
python src/scripts/windows/packaging/web_export.py --build dev --out out/web-export --replace
python tests/packaging/check_release_current.py --build dev --export-root out/web-export

# 6  [O] Where a gap needs explaining rather than reporting.
python src/scripts/windows/profiling/sample_profile.py --build dev -- <program.exe> <size> <trials>

# 7  [M] Then situation 2b.
python tests/docs/validate_agent_docs.py
```

### Publication half, situation 7 (maintainer)

The re-recording half above, committed and merged; the
[freshness gates](#freshness-gates-on-the-release-commit), where
`generate_content.py --check` is the benchmark gate; then
[tail W](#tail-w-write-and-prove-the-web-export). Step W4 fails a record made
from a dirty tree, a record older than a change to its benchmark's sources or
to `driver.py`, content its record no longer draws, and an exported figure that
is not that content.

---

## 8. Refreshing the BUCHAR benchmarks for the web export

The `buchar` set has one benchmark, `benchmarks/buchar/linear_solve/`, on the
same record-to-page chain as situation 7. One `--record` runs the speed,
accuracy and quality modes together, and refuses `--mode`, `--lanes` and
`--repeats`, because the page shows every mode and lane.

Requirements beyond situation 7's: the SuperLU pack built for the tree it runs
on, and, for the oneMKL lane, Intel's oneMKL SDK. That lane is published marked
optional (DG-WEB-4-A); a record made without it drops the lane from the page.

```powershell
# 0  [M for the SuperLU lanes] (not Python) builds SuperLU and the adapter, and
#        reconfigures the preset.
powershell -File src/scripts/windows/providers/build_superlu_provider.ps1 -Build stable

# 0a [R] The providers work before an hour is spent recording them.
python tests/providers/check_direct_providers.py --build stable
python tests/providers/check_onemkl_provider.py --onemkl-root "<oneMKL root>"     # [R if --onemkl]

# 1  [M] Record, with the release's sizes and cap. --onemkl stages a pack
#        under local/tmp/benchmarks/linear_solve/ and reuses it.
python benchmarks/buchar/linear_solve/run.py --build stable --onemkl `
  --sizes 20,40,80,160 --max-iterations 2000 --record <machine>

# 2-5  [M] as in situation 7's re-recording half: generate_content.py and
#          --check, render_snippet_docs.py and --check, the validator.
python benchmarks/generate_content.py
python benchmarks/generate_content.py --check
python tests/docs/render_snippet_docs.py
python tests/docs/render_snippet_docs.py --check
python tests/docs/validate_agent_docs.py
```

To explore without recording **[O]**: `run.py --build dev --mode
<speed|accuracy|quality> --sizes 40,80 [--lanes <list>] [--json <path>]`.

Publication is situation 7's: the records committed and merged, the
[freshness gates](#freshness-gates-on-the-release-commit), then
[tail W](#tail-w-write-and-prove-the-web-export).

---

## 9. Refreshing the technology content for the web export

The four pages under `docs/technology/` - the front end, semantics and BIR, the
LLVM back end, the JIT - are written by hand, have no master, and ship as the
sidebar group *How BUCHAR is built* (DG-WEB-6-A). The site takes them from the
export like any other page. They describe architecture only, with no source
excerpt and no repository path, until `OTHER/IP-1` lands (DG-WEB-6-B); no
script checks that rule beyond `check_shipped_commands.py`'s commands, so it is
the author's.

### Content half, situation 9 (agent, phase worktree)

```powershell
# 1  [R] The shipped-documentation checks, in order.
python tests/docs/check_doc_closure.py
python tests/docs/check_shipped_commands.py
python tests/docs/scan_doc_constructs.py
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py
python tests/docs/check_rendered_image.py --stage

# 2  [M if a page quotes a command or a compiler diagnostic]
python tests/runtime/check_reproducible_paths.py --tracked

# 3  [M if a technology page is added or removed] shipped_docs.py
#        RENDERED_PAGES and REASON (a change to DG-INSTALL-1-H: gate first),
#        image_baseline_buchar.txt by hand, then step 1 again.

# 4  [R] A preview export to read the page in the site's layout.
python src/scripts/windows/packaging/web_export.py --build dev --out out/web-export --replace

# 5  [M] Then situation 2b.
python tests/docs/validate_agent_docs.py
```

A page that states what the compiler does should be checked against the
compiler at that commit, not against another page; nothing checks it later.

### Publication half, situation 9 (maintainer)

The [freshness gates](#freshness-gates-on-the-release-commit), then
[tail W](#tail-w-write-and-prove-the-web-export). The rendered documentation in
the export comes from W2's own render, never from `out/docs/html-buchar/`.

---

## 10. Refreshing the other web-export content

Everything else the export carries, by section:

| Export section | Its source | Refreshed by |
| --- | --- | --- |
| `buchar/docs/` - the user, reference, CLI, how-to and legal pages, and the AI guide | masters under `docs/languages/buchar/authoring/` for the AI guide and three user pages; the rest by hand | 10a |
| `identity/` - the web artwork and licences | `graphics/web/`; `licenses/` as the build stages it | 10b, 10c |
| `buchar/release/` - the release record, checksums, editor downloads, winget manifest | `release.py` | 10d |
| `bglab/` - bglab's pages, its starters, and its release record, checksums and `.bg` extension download, for the site's `bucle/bglab` section (DG-BUCLE-LAB-5-B, DG-BGLAB-1-C); the same shape as `buchar/` | the masters under `docs/bglab/authoring/`, `examples/bglab/`; `release.py` | 10a, tail W |
| `tools/buchar_lexer.py` - the renderer's BUCHAR lexer, standalone, for the site's own highlighting | `tests/docs/buchar_lexer.py --standalone` | tail W |
| `manifest.json` - format 2, each product's trust and publishable | `web_export.py` | tail W |

### 10a. User, reference, CLI and how-to pages, and the AI guide

```powershell
# 1  [M if a master changed, or a harness case a guide cites]
python tests/harness/test.py run buchar <frontend|compile> --strategy parity --case <case> --build dev   # [M] the cited case
python tests/docs/render_snippet_docs.py
python tests/docs/render_snippet_docs.py --check
```

Then situation 5's content half from its step 3. A guide master's rules -
snippet-first, no phase codes or internals, nothing the grammar does not accept -
are in [Language AI Guide Authoring](language_ai_guide_authoring.md); the
validator enforces the prose ceiling, keyword coverage and banned phrases.

### 10b. The web artwork

```powershell
# 1  [M after a master SVG changes] (through PowerShell) rasterises the
#        masters into graphics/icons/ and graphics/web/.
powershell -File src/scripts/windows/graphics/build_icons.ps1

# 2  [R] The VS Code extensions' icon.png are hand copies the script does not
#        write; this compares them with graphics/web/.
python tests/editors/check_buchar_syntax.py --build dev
```

### 10c. Licences

```powershell
# [M if a file joins the sysroot, licenses/ or NOTICE]
python tests/runtime/check_license_notices.py --build stable
# [R if a file was added]
python tests/docs/check_license_headers.py
```

### 10d. The release section and the editor downloads

*Maintainer only.* The `buchar/release/` section exists only when the export is
bound to a release record, and its editor downloads are made by `release.py`
from the staged image, never by `web_export.py` (DG-WEB-7-A).

```powershell
# 1  [M] (not Python) The two editor inputs nothing rebuilds on its own.
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1

# 2  [M] Cut the release: tail I, step I3. Its `editors` step fails when a
#        download differs from editors/ in the tree.
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image

# 3  [O] Regenerate the winget manifest from a publishable record (normally
#        release.py --installer-url does it).
python src/scripts/windows/packaging/winget_manifest.py --release <record.json> --installer-url <https-url>
```

`--trust none` is right for an unsigned build, whose record is not
publishable; a signed release uses `--trust release` on a tree configured with
the signing certificate, and `tests/packaging/check_signatures.py` then runs
inside it **[M]**.

### Publication half, situation 10 (maintainer)

The [freshness gates](#freshness-gates-on-the-release-commit), then
[tail W](#tail-w-write-and-prove-the-web-export). W4 is what proves that the
export's editor downloads are the record's and equal `editors/` as the tree
holds it now.
