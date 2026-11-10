<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Development References

Development references are fast-orientation documents for contributors and
agent sessions.

## References

* [`agent_session_bootstrap_router.md`](./agent_session_bootstrap_router.md)
* [`live_repository_inventory.md`](./live_repository_inventory.md)
* [`ini_api.md`](./ini_api.md)
* [`session_bootstrap_reference.md`](./session_bootstrap_reference.md)
* [`reference_authoring_workflow.md`](./reference_authoring_workflow.md)
* [`common_entry_points.md`](./common_entry_points.md)
* [`debugging_pipeline_failures.md`](./debugging_pipeline_failures.md)
* [`regeneration_workflow.md`](./regeneration_workflow.md)
* [`validation_commands.md`](./validation_commands.md)
* [`python_tooling_reference.md`](./python_tooling_reference.md) — every
  tracked Python script: purpose, switches, when to run it, and whether that
  is mandatory
* [`python_tooling_at_situations.md`](./python_tooling_at_situations.md) —
  the command sequence for each recurring process: starting, closing and
  integrating a phase, and refreshing the installer image and the web export
* [`tooling/`](./tooling/tooling_00_index.md) — the same processes, and the
  installer build, as bare command sheets with one-line comments
* [`language_ai_guide_authoring.md`](./language_ai_guide_authoring.md)
* [`work_tracking_contract.md`](./work_tracking_contract.md)
* [`decision_record_contract.md`](./decision_record_contract.md) — where a
  decision gate is written when it opens and recorded when it closes
* [`feature_catalogue_contract.md`](./feature_catalogue_contract.md) — each
  language's feature catalogue and the status page generated from it
* [`engineering_constraints.md`](./engineering_constraints.md) — standing
  rules for core, runtime fragments, the harness and paths that closed phases
  measured and the code does not show
* [`release_constraints.md`](./release_constraints.md) — standing rules for
  the image, signing, clean-machine evidence and the legal set
* [`logs/`](./logs/) — one file per completed phase, `<part>-<code>.md`
* `out/docs/phase_index.md` — generated and untracked; build it with
  `python tests/docs/generate_phase_index.py`
* [`git_pipeline.md`](./git_pipeline.md)
* [`llvm_mingw_toolchain_setup.md`](./llvm_mingw_toolchain_setup.md)
* [`install_image_pipeline.md`](./install_image_pipeline.md) —
  what an installation contains, how to see the whole of it without building,
  and what to change when the image should differ
* [`shipped_documentation_pipeline.md`](./shipped_documentation_pipeline.md) —
  what an installation carries as documentation, where each piece comes from,
  and what to change when the shipped set should differ
* [`documentation_toolchain_setup.md`](./documentation_toolchain_setup.md) —
  the packaging machine's Python environment for the HTML render; needed only
  to cut a release, and by nothing else in the tree
* [`editors_toolchain_setup.md`](./editors_toolchain_setup.md) —
  Node.js and the pinned `@vscode/vsce` that package the VS Code `.vsix`, and
  the editors the adapter checks run under
* [`installer_from_scratch.md`](./installer_from_scratch.md) — from a source
  checkout to a built installer and the website export, step by step, then
  testing it on a fresh system
* [`windows_sandbox_setup.md`](./windows_sandbox_setup.md) — enabling Windows
  Sandbox, running the clean-machine installer gate, and installing by hand
* [`reading_of_small_floats_from_strings.md`](./reading_of_small_floats_from_strings.md)

## Fast Start

For compiler or language work, select one row in
[`agent_session_bootstrap_router.md`](./agent_session_bootstrap_router.md), run
its discovery command, and inspect only the resulting canonical files.

For current test inventories, highest test numbers, JSON node/pass/hook counts,
and generated-index contents, run
[`live_repository_inventory.md`](./live_repository_inventory.md). Do not copy
numeric snapshots into reference prose.

For generated language artifacts, read
[`regeneration_workflow.md`](./regeneration_workflow.md) before changing files
under `out/generated/` or submitting generated outputs into `languages/`.
