<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 2 - Phase close: the agent's work is finished

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
Set-Location <agent-worktree>
$env:BUCLE_BUILD = "dev"
```

## Validate by what changed (pick the matching lines)

```powershell
# language feature, during work
# <lang>: buchar | pascalli | bubas
# <suite>: frontend | compile
# <case>: case folder name or suite-relative path; list: Get-ChildItem tests/<lang>/cases/<suite> -Recurse -Directory -Name
python tests/harness/test.py run <lang> <suite> --strategy campaign --parity-case <case> --jobs auto --build dev  # [R]
# new/changed case, phase close
# <lang>: buchar | pascalli | bubas | all
# <suite>: frontend | compile | all
python tests/harness/test.py run <lang> <suite> --strategy parity --jobs auto --build dev  # [M]
# shared infrastructure: all six suites
python tests/harness/test.py run all all --strategy parity --jobs auto --build dev  # [M]
# sem/BIR/LLVM relevant: add --deep to the run above  # [R]
# accept goldens (only way); --force overwrites existing; --deep writes sem/BIR/LLVM goldens
# <lang>: buchar | pascalli | bubas
# <suite>: frontend | compile
# <case>: case folder name or suite-relative path; list: Get-ChildItem tests/<lang>/cases/<suite> -Recurse -Directory -Name
python tests/harness/test.py update <lang> <suite> --case <case> --write-missing --build dev  # [M]
# generator / template / manifest / language JSON
# <lang>: buchar | pascalli | bubas
python tests/harness/test.py idempotence --language <lang> --build dev; git status --short  # [M]
# cut-CLI tool layer (tools/*.tpl, emit_tools.cpp, manifest tools block): both presets build the cut CLI from the submitted tree
# <lang>: buchar | pascalli | bubas
$bucle = "out/build/llvm-mingw-release-dev-win/bin/Release/bucle.exe"
& $bucle gen --language <lang>; & $bucle submit --language <lang> --what tools  # [M]
cmake --build --preset build-llvm-mingw-release-dev; cmake --build --preset build-llvm-mingw-release-stable  # [M] then run the command from each tree
# phase submitted to languages/<lang>/
cmake --build --preset build-llvm-mingw-release-stable  # [R] Stable tree
# <lang>: buchar | pascalli | bubas | all
# <suite>: frontend | compile | all
python tests/harness/test.py run <lang> <suite> --strategy parity --jobs auto --build stable  # [R]
# tests/harness/** edited
python -m unittest discover -s tests/harness/selftest -p "test_*.py"  # [R]
# any BUCHAR change ([M] for new runtime symbol/provides/mode/delimiter/variant)
python tests/runtime/check_vocabulary_agreement.py  # [R]
# runtime fragment, flags, private/provider header, CRT/platform allowlist, JIT symbols
python tests/runtime/check_runtime_fragments.py  # [M]
# new runtime symbol or changed signature (diff the baseline, keep only your rows)
python tests/runtime/harvest_runtime_abi.py --write-baseline  # [M]
python tests/runtime/check_runtime_abi.py  # [M]
# fragment compile flags changed
python tests/runtime/check_reproducible_paths.py --build dev  # [M]
# runtime materialization / P5 ownership
python tests/runtime/check_runtime_ownership.py  # [R]
# lowering, backend, target, link recipe
python tests/runtime/check_program_target.py  # [R]
# file joins sysroot, licenses/ or NOTICE
python tests/runtime/check_license_notices.py --build dev  # [M]
# provider registry / loader / pack layout
python tests/providers/check_direct_providers.py --build dev  # [M]
# guide/page master, or a case a guide cites
python tests/docs/render_snippet_docs.py; python tests/docs/render_snippet_docs.py --check  # [M]
# feature added/changed (feature-implementation), or a case a catalogue cites
# <lang>: buchar | pascalli | bubas
code docs/languages/<lang>/authoring/<lang>_features.json  # (edit) add or flip the entry, cite its case
python tests/docs/render_snippet_docs.py; python tests/docs/render_snippet_docs.py --check  # [M] regenerates the status page
# decision gate resolved
# <governing-path>: the file or folder the chosen answer changes (DR3)
python tests/docs/decision_routes.py <governing-path>  # [M] the one home; append the record there
python tests/docs/decision_routes.py --check  # [M] DR1-DR7
# render_snippet_docs.py itself
python tests/docs/render_snippet_docs.py --self-test; python tests/docs/test_render_snippet_docs.py  # [R]
# render_feature_status.py, decision_routes.py, or the routing table
python tests/docs/render_feature_status.py --self-test; python tests/docs/decision_routes.py --self-test  # [R]
# editor adapter, fixture, icon, diagnostic format
python tests/editors/check_buchar_syntax.py --build dev  # [R]
# diagnostic code, registry, a call site emitting a code or core key, or an error page master
python tests/diagnostics/check_diagnostic_codes.py  # [M]
# formatter
# <lang>: buchar | pascalli | bubas
python tests/<lang>/fmt/run_fmt.py  # [R]
# stdlib module
python tests/docs/check_stdlib_provenance.py  # [R]
# editor_packages.py / editors inventory
python tests/packaging/test_editor_packages.py  # [O]
```

Examples changed -> sheet 4 content half. Shipped page changed -> sheet 5 content half.
Benchmark changed -> sheet 7 or 8 content half.

## Closing sequence (every phase)

```powershell
# (edit) write docs/references/development/logs/<part>-<code>.md with **Commit:** pending + date
#        and **Kind:** <kind>; feature-implementation also **Features:** <lang>:<id>, ... (or none)  (DT11)
# (edit) every gate the phase resolved is recorded in its home (sheet line above)
# (edit) remove the phase from docs/todo.md; move the spec beside the log as <part>-<code>.spec.md
python tests/docs/generate_phase_index.py  # [M] log appears under its code
python tests/docs/validate_agent_docs.py  # [M] end of every phase; includes DR1-DR7, DT11, status pages
python tests/runtime/check_reproducible_paths.py --tracked  # [M if a doc quotes a command/diagnostic]
python tests/docs/check_license_headers.py  # [R if files were added]
git diff --check  # [R] whitespace / line endings
git status --short  # review what is left for the maintainer
```

## Maintainer: seal the phase

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
git -C <agent-worktree> diff  # review unstaged work
git -C <agent-worktree> add -A  # stage everything
git -C <agent-worktree> diff --cached  # last look
git -C <agent-worktree> commit  # subject: <PART>/<CODE>: <summary>
# <phase>: <agent>/<PART>/<CODE>; agent: claude | codex; PART: BUCLE | BUCHAR | PASCALLI | BUBAS | DOCS | MSVSC | CLI | OTHER; CODE: from out/docs/phase_index.md
git -C <agent-worktree> push -u origin <phase>  # publish the phase branch
```

Then sheet 3. The `pending` -> hash repair happens there (step "record hashes").
