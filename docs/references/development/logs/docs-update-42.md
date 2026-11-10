<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-42 - a decision record with computed homes, generated status pages, and a front door

**Commit:** `019d09cf` (2026-11-10)

**Kind:** other-maintenance

**Features:** none

An unscheduled revision before outside reviewers read the repository. It did
three things.

**The decision record.** `docs/visions.md` held two documents with opposite
lifecycles: a vision, which must be edited to stay true, and some 150 resolved
gates, which must never be rewritten. The vision had gone stale and
contradicted itself on where the Symbolic VM runs. Its principles moved to
`docs/design_principles.md`, restated without status markers and corrected to
the code. Its records moved to eighteen topic homes under `docs/decisions/`,
and the per-language `design_visions_and_plans.md` files became
`docs/languages/<lang>/decisions.md`. The maintainer required a new record's
destination to be unambiguous (DG-UPDATE-42-A), so a record names its
**governing path**, the path a later change would edit to reverse it, and its
home is the longest-prefix match in a routing table in the new
`decision_record_contract.md`. `decision_routes.py` implements the table and
checks DR1-DR7; the validator runs it, and `generate_phase_index.py` now also
writes `out/docs/decision_index.md`. Every one of the 148 gate headings
`docs/visions.md` defined is in a home, routed during the move. Open gates in
`docs/todo.md` carry a forecast **Route** column.

**The status pages.** The three hand-written `implementation_status.md`
pages had decayed by addition: PASCALLI's named todo items `L8` and `B1` as
open work, and BUCHAR's said its harness compared no deep goldens. The
maintainer chose a curated catalogue checked against its evidence
(DG-UPDATE-42-B). Each language has `<lang>_features.json` under its
`authoring/`, every entry has a status that its cited cases must prove, and
`render_feature_status.py`, run by `render_snippet_docs.py`, writes the page.
The catalogues were seeded from the guide masters, one entry per section with
snippets: 159 BUCHAR, 44 PASCALLI and 28 BUBAS entries, including the limits and
plans taken from the limits pages and the queue. BUCHAR's guide cites mostly
parse-only fragments (199 of 359 snippets), so each such section was given a
compile-pass case: a search by the guide's own backticked vocabulary proposed
one, and a review replaced the spurious matches, mostly with book cases. The
maintainer also asked that phases be categorised (DT11): each queue entry and
log carries a **Kind**, and a `feature-implementation` log names the catalogue
entries it changed.

**Accuracy and the front door.** P6 was corrected to what the harness does
(DG-UPDATE-42-C). Pages naming the pre-rename `buchar::` namespaces, a moved
BUBAS runtime, a missing grammar extension, a `.5` limit the lexer no longer
has, and a toolchain "nothing reads yet" were corrected. The mirror-repository
how-to was deleted, and the migration-era build checklist became
`build_the_llvm_mingw_sdk.md`, the only page that says how to build the SDK the
presets require. `README.md` gained *How it works*, a bglab section, the
SDK prerequisite, reading paths for users and for contributors, and one
statement of whether contributions are open. `docs/readme.md` is regrouped by
what a reader came to do. New pages: `docs/glossary.md`,
`docs/development_model.md`, `docs/cli/bootstrap.md`.

## Files changed

- Decision record: `docs/design_principles.md`, `docs/decisions/readme.md` and
  eighteen homes `docs/decisions/*.md` (new); `docs/visions.md` (deleted);
  `docs/languages/{buchar,pascalli,bubas}/decisions.md` (renamed from
  `design_visions_and_plans.md`, retitled, records moved in, four location
  pointers repaired).
- Contracts: `docs/references/development/decision_record_contract.md` and
  `feature_catalogue_contract.md` (new); `work_tracking_contract.md` (DT3,
  DT4, DT11, validator table, working steps).
- Policy: `AGENTS.md`, `CLAUDE.md`, `GEMINI.md` (layer table, gate protocol
  step 5, phase kind, catalogue obligation, principles page, P6);
  `docs/references/development/agent_session_bootstrap_router.md` (discovery,
  status-page sentence, two new routes).
- Tooling: `tests/docs/decision_routes.py`, `tests/docs/render_feature_status.py`
  (new); `tests/docs/validate_agent_docs.py` (DR checks, DT11);
  `tests/docs/generate_phase_index.py` (decision index);
  `tests/docs/render_snippet_docs.py` (renders the status pages).
- Catalogues and pages: `docs/languages/*/authoring/*_features.json` (new);
  `docs/languages/*/overview/implementation_status.md` (now generated).
- Queue: `docs/todo.md` (Route columns, Kind lines, the references to the old
  design documents; this phase's entry added and removed).
- Accuracy: `docs/cli/lex.md`, `docs/howto/embed_a_lexer_in_cpp.md`,
  `docs/howto/token_naming_and_printing.md`,
  `docs/references/frontend/{lexer_engine_api,lexer_engine_config,bucle_grammar}.md`,
  `docs/references/development/ini_api.md`,
  `docs/references/architecture/{dynamic_vs_hardcoded_modes,semantic_and_lowering_wiring,dynamic_and_hardcoded_parser_architecture,generated_outputs_policy,compiler_pipeline_overview}.md`,
  the BUBAS runtime pages
  (`docs/languages/bubas/overview/{pipeline_overview,generated_and_handmade_files}.md`,
  `docs/languages/bubas/runtime/runtime_helpers.md`,
  `docs/languages/pascalli_vs_bubas_operational_differences.md`,
  `docs/languages/source_of_truth_hierarchy.md`),
  `docs/concepts/lexer_engine.md`, `docs/editors/vscode.md`,
  `docs/languages/pascalli/tests/known_limitations.md`,
  `docs/references/development/llvm_mingw_toolchain_setup.md`,
  `docs/references/development/python_tooling_reference.md`,
  `docs/references/development/readme.md`, `docs/references/readme.md`,
  `docs/cli/readme.md`, `PROVENANCE.md`.
- How-tos: `docs/howto/import_from_codex_mirror.md` (deleted);
  `docs/howto/how_to_build_buchar.md` renamed to `build_the_llvm_mingw_sdk.md`
  and its migration-era steps replaced; `docs/howto/build_buchar.md` links it.
- Front door: `README.md`, `ROADMAP.md`, `AI_USAGE.md`, `CONTRIBUTING.md` (one
  link), `docs/readme.md`; `docs/glossary.md`, `docs/development_model.md`,
  `docs/cli/bootstrap.md` (new).
- References to the moved records: the language readmes,
  `buchar/implementation_constraints.md`, `buchar/language_contract.md`,
  `language_ai_guide_authoring.md`, `engineering_constraints.md`,
  `windows_sandbox_setup.md`, `third_party/llvm-libc/README.md`, and the
  phase specifications `buchar-benchmark.md`, `buchar-install.md`,
  `bucle-diag-code.md`, `other-ip-1.md`, `other-sign-1-g2-identity.md`,
  `other-sign-2.md`.
- This record and its specification, `logs/docs-update-42.spec.md`.

## Generated files regenerated

- `docs/languages/*/overview/implementation_status.md`, with
  `python tests/docs/render_snippet_docs.py`. No other generated page changed.
- `out/docs/phase_index.md` and the new `out/docs/decision_index.md`, with
  `python tests/docs/generate_phase_index.py`.
- No language product requires regeneration: no grammar, JSON or emitter
  changed.

## Validated

- `python tests/docs/validate_agent_docs.py`: passed, including DR1-DR7 and
  DT11. Negative control: a queue entry with an invalid **Kind** fails DT11.
- `python tests/docs/decision_routes.py --check`: 286 gate codes in 21 homes;
  `--self-test`: 8 routing cases.
- The 148 gate headings of `docs/visions.md` at the phase's start compared with
  the homes: identical.
- `python tests/docs/render_snippet_docs.py --check`: passed;
  `--self-test`: every control behaved.
  `python tests/docs/render_feature_status.py --self-test`: 8 negative
  controls refused.
- `python -m unittest test_render_snippet_docs` from `tests/docs/`: 13 tests
  passed.
- `python tests/docs/check_doc_closure.py`: every reference in 260 shipped
  pages resolves; `--self-test` passed.
- `python tests/docs/check_shipped_commands.py`: passed.
- `python tests/docs/check_license_headers.py`: six problems, all of them the
  six files this phase deleted or renamed, which Git still lists until the
  deletions are staged. No new file fails.
- `python tests/docs/scan_doc_constructs.py`: **fails** on raw HTML `<grammar>`
  at `docs/howto/learn_grammars_with_bglab.md:662`. That page and its master
  are untouched by this phase, so the failure predates it.
- `git diff --check`: clean.
- No build or harness run: no source, grammar, JSON or generated product the
  compiler reads changed. The status pages cite cases but run none.

## Remaining risk

- **A parallel branch that adds a record to `docs/visions.md`** conflicts with
  its deletion at integration. The record must be re-routed there with
  `decision_routes.py`.
- **Evidence picks are reviewed, not proven apt.** Each cited case compiles
  and runs, which the renderer checks. Whether it exercises the feature named
  was judged by reading. The weakest picks are the process and socket sections
  (`t1150_child_process_absent` for starting a child, `t1112` and `t1113` for
  sockets and the served film), where no case runs a real child or a real
  peer.
- **DR3's judgement** names each governing path; the validator checks only
  that a record sits where its path routes. Records moved from the language
  files carry no **Governs** line and are not route-checked.
- **`CONTRIBUTING.md`** still says code contributions need a signed agreement,
  without saying that the agreements are drafts and pull requests are not yet
  accepted. `README.md` and `ROADMAP.md` now say so. The legal wording is the
  maintainer's.
- **`bucle --help`** prints `Unknown command: --help` before its usage and
  exits 2, as do the cut CLIs, while `docs/cli/readme.md` recommends it.
  Recorded as `CLI/HELP-FIX-1`.
- The `scan_doc_constructs.py` failure above is pre-existing and unowned.
