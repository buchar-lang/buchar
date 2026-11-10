<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-42 - a decision record with computed homes, an accurate tree, and a front door

Specification of a closed phase, kept beside its log.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

## What is asked

Three things, in this order, so that outside reviewers meet a tree that is
accurate and navigable before `OTHER/IP-1` publishes it.

* **W1 - the decision record.** `docs/visions.md` holds two documents, a vision
  and a decision log. Split them, give every resolved gate one home computed by
  a routing rule, and contract the rule where `AGENTS.md` and the bootstrap
  router reach it.
* **W2 - accuracy.** Repair the statements that the code has outrun.
* **W3 - the front door.** Make `README.md` and the documentation map carry a
  reader from "what is this" to "how does it work" to "where do I start".

## Gates

### DG-UPDATE-42-A - where a resolved decision gate is recorded

Resolved by the maintainer on 2026-11-10: **(A) split by purpose, and route
every record by a computed rule.** A short `docs/design_principles.md` holds the
principles. Topic homes under `docs/decisions/` hold cross-cutting records, and
`docs/languages/<lang>/decisions.md` holds language records. A routing table
maps a record's governing path to its home by longest prefix. The contract is
`docs/references/development/decision_record_contract.md`. Rejected: (B) one
renamed file, (C) one file per gate, and (D) a preamble only. W1 writes this
record into `docs/decisions/process.md` as the contract's first record.

### DG-UPDATE-42-B - how the `implementation_status.md` pages stay current

Resolved by the maintainer on 2026-11-10: **S2**, with phases given a kind
(`feature-implementation`, `fix`, `other-maintenance`, DT11). Recorded in
`docs/decisions/documentation.md`; the analysis that led to it follows. S3
(tagging every case) and S4 (S1 joined with the limits pages) were set aside:
S4's join is part of both options below.

**What the pages are today.** They are hand-written prose that grows by
addition, so nothing reports when a line stops being true. The PASCALLI page
still names todo items `L8` and `B1` and phases `L2`-`L9b`, and none of these
exists in `docs/todo.md` any more. The BUCHAR page says its harness compares no
sem/BIR/LLVM goldens, which stopped being true. No tool reads any of the three,
none ships, and the router already forbids treating them as evidence.

**What the tree already proves.** Every case a master cites is checked by
`render_snippet_docs.py` without a build. The case must exist and be active, and
its markers must agree with the declared outcome: `frontend-pass`,
`compile-pass`, `compile-error` or `runtime-error`. The harness proves the
outcome itself. Measured at the phase's start:

| Master | `frontend-pass` | `compile-pass` | `compile-error` | `runtime-error` |
| --- | --- | --- | --- | --- |
| BUCHAR guide, 143 `###` sections | 199 | 27 | 125 | 8 |
| PASCALLI guide, 42 sections | 3 | 45 | 5 | 5 |
| BUBAS guide, 27 sections | 3 | 26 | - | - |

The BUCHAR masters cite 472 distinct compile cases between them: the guide, the
essentials, 52 book pages and 109 error pages. The guide's evidence was chosen
to show syntax in short fragments. Most of its snippets therefore prove that a
construct *parses*, not that it *compiles and runs*.

#### Principles common to S1 and S2

1. **The page states evidence, never belief.** Every positive claim links a
   case the harness runs. A sentence that no tool can check is not on the page.
2. **Generated, never edited.** The page carries the generated-file notice and
   is written by `render_snippet_docs.py`, the command every documentation
   change already runs. `--check` fails when the page is stale.
3. **Build-independent.** Like the renderer, the page proves only that the
   evidence exists, is active, and has the class claimed. It carries no run
   result, no timing, and no count that an ordinary case addition moves (the
   router's "never copy live counts"). That is what lets it be tracked without
   conflicting on every merge, and stay readable on the forge.
4. **Evidence has a strength order.** `compile-pass` is strongest: it compiles
   in both modes, runs, and matches its stdout golden. `runtime-error` follows,
   then `compile-error`, which proves a rule rather than a capability. Last is
   `frontend-pass`, which proves only that the code parses. A feature's status
   is the strongest class among its evidence, and the page says which class
   that is.
5. **Three sections, three authorities.**
   * **A - how the language is built.** Derived from the tree: the layers that
     `languages/<lang>/manifest.json` enables (grammar, AST, semantics,
     lowering, formatter), whether the cut CLI exists
     (`languages/<lang>/tools/<lang>/`), which harness adapters exist (frontend
     and compile), and whether deep goldens exist. It shows presence, not
     counts. This replaces the hand-written *Completed Areas* tables.
   * **B - what the language supports.** S1 or S2.
   * **C - what it does not do.** The existing limits pages
     (`buchar/user/current_limits.md`, which ships, and each language's
     `tests/known_limitations.md`), linked by section. They stay hand-written,
     because a limit is a statement to a user, not a test outcome.
6. **Same path.** The output stays at
   `docs/languages/<lang>/overview/implementation_status.md`, so inbound links
   survive. The router's prohibition becomes "an index of evidence; the harness
   is the authority".
7. **Not shipped.** It is a repository page, so LA7 does not bind it and it may
   name phase and gate codes.

#### S1 - derived from the masters, no new authored data

* **Feature list.** The guide master's `##` headings become groups and its
  `###` headings become features: 143 for BUCHAR, 42 for PASCALLI, 27 for BUBAS.
* **Evidence.** The snippets inside each section, validated by the existing
  `_case_outcome`.
* **Status.** The strongest class present (principle 4). A section with prose
  and no snippet is listed as *documented, no evidence*.
* **Row.** Group, feature, strongest class, and up to three evidence links. It
  links to the guide section that teaches the feature.
* **Over time.** A phase that adds a construct adds its guide snippet, as it
  does today, and the page follows on the next render. A cited case that is
  deleted, or flipped from pass to error, already fails the render. The status
  page therefore cannot go stale without the guide going stale too.
* **What it cannot say.** *Partial*, *planned* or *absent*: those stay in
  section C only. It cannot show a feature the guide does not teach. For
  BUCHAR, most rows would read "parses", because the guide shows fragments. The
  only cure inside S1 is an optional `"evidence"` field on the `snippet`
  directive, naming compile cases that prove the snippet's feature without
  being displayed. Those cases would have to be found and cited section by
  section.
* **Cost.** A small renderer pass and no new authoring. PASCALLI and BUBAS read
  well at once. BUCHAR reads well only after the guide gains compile evidence.

#### S2 - a curated catalogue, checked against the cases

* **Input.** `docs/languages/<lang>/authoring/<lang>_features.json`: an
  authoring master beside the guide's, edited by hand and rendered like the
  rest.

  ```json
  {
    "language": "buchar",
    "groups": [
      {"id": "collections", "title": "Collections", "features": [
        {"id": "dynarray.resize", "title": "Resizing a dynarray",
         "status": "supported",
         "evidence": ["tests/buchar/cases/compile/<case>/main.bu"],
         "guide": "Data types"},
        {"id": "slice.general", "title": "General bracket slices",
         "status": "absent",
         "limit": "user/current_limits.md#views-and-slicing"},
        {"id": "call.keyword-arguments", "title": "Keyword arguments",
         "status": "planned", "gate": "DG-5-D"}
      ]}
    ]
  }
  ```

* **Statuses and what each must prove.** The renderer refuses an entry that
  breaks its rule, so a status cannot be typed without its evidence.

  | Status | Requires |
  | --- | --- |
  | `supported` | at least one `compile-pass` or `runtime-error` case. `frontend-pass` alone is refused. |
  | `partial` | the same, plus a `limit` anchor that resolves in a limits page |
  | `refused` | at least one `compile-error` case, plus the gate code of the decision that refused the construct |
  | `planned` | a `phase` or `gate` that is open in `docs/todo.md`, its deferred list, or a phase specification |
  | `absent` | a `limit` anchor and nothing else |

  Every `id` is unique, and every cited case exists and carries no
  `harness.skip`.

* **Over time.** These rules are what keep it current.
  * A phase that lands a feature flips its entry to `supported`, citing the
    case it added, in the same change as the goldens.
  * **A `planned` entry cannot outlive its phase.** When the phase leaves
    `todo.md`, the render fails until the entry moves on. The step that closes
    a phase therefore forces the status update.
  * A regression that turns a cited case into `expect_error` fails the render.
  * A gate that refuses a construct produces a `refused` entry that links the
    record.
  * Optionally, the render reports any guide `###` section that no feature's
    `guide` field names, so the guide and the catalogue cannot drift apart
    silently.
* **What it costs.** The first catalogue is authored work. It is seeded
  mechanically from S1: one entry per guide section, carrying that section's
  snippets as evidence. It is then curated. BUCHAR's parse-only entries are
  upgraded to compile cases, and the limits pages' sections become `partial` or
  `absent` entries. Afterwards, every feature phase edits one more file, and
  two such phases touch the same JSON. This is the model of libc++'s status
  CSVs and MDN's browser-compatibility data, and close to Rust declaring its
  feature list in source.

#### How the two compare

| Question | S1 | S2 |
| --- | --- | --- |
| New authored data | none | one catalogue per language |
| Can say *partial*, *planned*, *refused*, *absent* | no (section C only) | yes, each checked |
| BUCHAR's parse-only evidence | shown as such, or cured by citing cases in the guide | cured while curating |
| What forces an update | a guide change or a broken citation | also a phase closing, and a gate refusing a construct |
| Merge cost | none beyond the guide's | one more shared JSON per feature phase |
| Migrates to the other | S1 is S2's seed | S2 contains S1's check |

### DG-UPDATE-42-C - P6's statement of which artefacts each harness compares

Resolved by the maintainer on 2026-11-10: **correct the rule**, recorded in
`docs/decisions/process.md`. `AGENTS.md` P6 said that PASCALLI checks sem/BIR/LLVM/stdout, and not to
attribute that set to BUBAS or BUCHAR. Today `tests/buchar` carries 31-32 and
`tests/bubas` 33 each of `expected.sem.txt`, `expected.bir` and `expected.ll`,
and the BUCHAR adapter runs `--deep`.

## W1 - the decision record

| File | Change |
| --- | --- |
| `docs/references/development/decision_record_contract.md` | New, drafted at the phase's start. Its draft banner goes when the validator checks it. |
| `docs/design_principles.md` | New, about 150 lines. It holds *Core philosophy*, *The four-machine architecture* restated as principles with no status markers, *Wide language range*, and *C++ as a generated artefact*. *BUCHAR and the Symbolic VM* is corrected to the code: `symbolic-eliminate` before the semantic package, `symbolic-render` after it. *The BIR ML question* becomes a short *Open directions* section. |
| `docs/decisions/readme.md` | New. What a record is, how to read one, how to find a code, and a link to the contract's routing table. |
| `docs/decisions/{frontend,semantics,lowering,backend,runtime,generation,formatter,cli,bglab,harness,build,release,website,editors,documentation,legal,process,repository}.md` | New homes. Each takes its records from `docs/visions.md` per the map below, keeps the `##` principle paragraphs that introduce a group of gates, and gives every moved record a **Governs** line. `generation.md` and `repository.md` may start with no records. |
| `docs/visions.md` | Deleted when empty, after every section has moved. The maintainer stages the deletion. |
| `docs/languages/{buchar,pascalli,bubas}/design_visions_and_plans.md` | Renamed to `decisions.md` with an ordinary file move, not `git mv`. Content is unchanged, apart from the records moved in from `visions.md`. The apparent dead link at BUCHAR line 4505 is inline code split across two lines, not a link, and stays. |
| `AGENTS.md`, `CLAUDE.md`, `GEMINI.md` | Add a layer-table row for *Decision gates and records* pointing to the contract. *Decision-gate protocol* gains step 5: when a gate resolves, record it in its computed home. *Work tracking and completion*: "moves to the owning design document" becomes "is recorded in its routed home". `docs/visions.md` becomes `docs/design_principles.md`. P6 per DG-UPDATE-42-C. Run `validate_agent_docs.py` afterwards. |
| `docs/references/development/agent_session_bootstrap_router.md` | Universal first step: `rg` searches `docs/todo.md docs/decisions docs/languages/*/decisions.md`. "Read `docs/visions.md` only for design intent" becomes principles plus the decision index. A new route, *Opening or resolving a decision gate*, gives the contract and the `decision_routes.py` command. The *Architecture or design* route's discover command is updated. |
| `docs/references/development/work_tracking_contract.md` | DT4 points at the contract and no longer restates destinations. The DT3 table's "owning design document" row is updated the same way. |
| `docs/todo.md` | The "Looking for" table row and the two gate-table preambles are updated. Both gate tables gain a `Route` column (DR4). |
| `tests/docs/decision_routes.py` | New. Parses the routing table between the contract's `decision-routes` markers, provides `route(path)`, and has a CLI that prints the home. It is the one implementation, as `generate_phase_index.log_name` is for logs. |
| `tests/docs/validate_agent_docs.py` | Add the DR1-DR7 checks from the contract's validator table. Fenced code is skipped. |
| `tests/docs/generate_phase_index.py` | Also writes `out/docs/decision_index.md`: every code with its home and anchor, phase, date and status, plus the open gates from `todo.md` and `docs/references/phases/`. |
| Live referrers of `docs/visions.md` | `AI_USAGE.md`, `CONTRIBUTING.md`, `PROVENANCE.md`, `ROADMAP.md`, `third_party/llvm-libc/README.md`, `engineering_constraints.md`, `llvm_mingw_toolchain_setup.md`, `windows_sandbox_setup.md`, and the phase specifications `buchar-install.md`, `bucle-diag-code.md`, `other-ip-1.md`, `other-sign-1-g2-identity.md`, `other-sign-2.md`. Each reference is retargeted to the record's home, or to the principles page where the citation is to design intent. |
| Live referrers of `design_visions_and_plans.md` | The readmes of the three languages, `buchar/implementation_constraints.md`, `buchar/language_contract.md`, `language_ai_guide_authoring.md`, `buchar-benchmark.md`. |
| Phase logs | **Untouched** (DT5). The 121 that cite `docs/visions.md` do so as code text, not as links, so nothing dangles. The decision index is how such a citation is followed today. |

### Where each part of `docs/visions.md` goes

The home is given by DR3 per record during the move. This table is the
forecast, by line range in the file as it stands at the phase's start.
Forecasts marked `?` are where DR3 needs reading the record to decide.

| Lines | Content | Home |
| --- | --- | --- |
| 13-17, 31-86, 853-898 | Philosophy, four machines, Symbolic VM placement, BIR ML, wide language range, generated C++ | `design_principles.md` |
| 19-29 | Repeated validation | `harness.md` |
| 88-409 | Middle end and purity (`BUCLE/OPT-1`), DG-6-8-A, DG-OPT-2..6 | `backend.md` (DG-OPT-3-A `runtime.md`?) |
| 410-444 | DG-LOWER-4-A | `lowering.md` |
| 445-604 | DG-SYNERR-6..8, DG-PARSER-2-A..E | `frontend.md` |
| 605-852 | BucleString, DG-ARC-UPGRADE-1, DG-STR-APPEND-1-A, DG-STR-PLUS-A/D, DG-ARRAY-BOUNDS-A | `runtime.md`; DG-STR-APPEND-1-B goes to the PASCALLI home |
| 900-1068 | DG-FMT-* | `formatter.md` (records governing `languages/buchar/fmt/` go to the BUCHAR home?) |
| 1069-1088 | Dimensional polymorphism, withdrawn | BUCHAR home, *Withdrawn directions* |
| 1089-1145 | DG-RT-L/M/N | `runtime.md` |
| 1146-1208 | Test verdicts, DG-HARN-A/B | `harness.md` |
| 1209-1279 | DG-LA4-A | `runtime.md` |
| 1280-1307 | Validation commands, DG-UPDATE-6-A/B | `harness.md`; 6-A goes to the PASCALLI home, 6-B to `build.md` |
| 1308-1328 | DG-UPDATE-25-A/C | BUCHAR home |
| 1329-1444 | DG-TC-A..C, DG-TC-D, DG-RT-O | `build.md`; TC-D and RT-O go to `backend.md` |
| 1445-1520 | DG-7-23-A/B | `runtime.md` |
| 1521-1574 | DG-CALLBIND-A | `semantics.md` |
| 1575-1631 | DG-CMDLN-A..D | `runtime.md`; CMDLN-C goes to the BUBAS home |
| 1632-2503 | DG-INSTALL-*, development certificate, DG-SIGN-1-F | `release.md`; INSTALL-1-I goes to `documentation.md`, INSTALL-1-J to `editors.md` |
| 2504-2637 | DG-HELP-1-* | `documentation.md` |
| 2638-2670 | DG-TASKS-1-A..D | `editors.md` |
| 2671-3300 | DG-WEB-*, DG-AIEVAL-* | `website.md` |
| 3301-3320 | DG-EDITORS-A | `editors.md` |
| 3321-3931 | DG-LICENCE-A..I | `legal.md` |
| 3932-4159 | DG-SIGN-1-A..E | `release.md` |
| 4160-4284 | DG-REPRO-A/B | `build.md` |
| 4285-4579 | DG-1-42-A/B, `BUCLE/LOWER-1`, `BUCLE/LOWER-2`, DG-1-52-B/C, DG-1-66-A, DG-1-60-F | `lowering.md` |
| 4580-4664 | DG-DIAG-CODE-*, core type spelling | `semantics.md`? |
| 4665-4730 | DG-BANNER-1-* | `cli.md` |
| 4731-5058, 5178-5249 | DG-BUCLE-LAB-*, DG-BGLAB-1-* | `bglab.md` (LAB-3-A/B go to `editors.md`?) |
| 5059-5106 | DG-BUCLE-LEXER-1-* | `frontend.md` |
| 5107-5177 | DG-BUCLE-LAB-5-A/B | `release.md`, `website.md` |

Two records carry phase codes as headings (`BUCLE/LOWER-1`, `BUCLE/LOWER-2`).
They keep them, because logs cite them. The decision index lists them under
those names.

## W2 - accuracy

| File | Change |
| --- | --- |
| `docs/cli/lex.md`, `docs/howto/embed_a_lexer_in_cpp.md`, `docs/howto/token_naming_and_printing.md`, `docs/references/frontend/{lexer_engine_api,lexer_engine_config,bucle_grammar,ast_node_factory_api}.md` | `buchar::` becomes `bucle::`. Each named API is checked against its current header. |
| `docs/references/development/ini_api.md` | Retarget to `include/bucle/util/ini_wrapper.hpp`, `include/bucle/compiler/frontend/lexer/lexer_specs_ini.hpp` and their sources. Re-check the API surface it lists. |
| `docs/references/architecture/{dynamic_vs_hardcoded_modes,semantic_and_lowering_wiring}.md` | `buchar::lowering::Context` becomes the current type. |
| `docs/languages/bubas/overview/pipeline_overview.md`, `docs/languages/bubas/runtime/runtime_helpers.md`, `docs/languages/bubas/overview/generated_and_handmade_files.md`, `docs/languages/pascalli_vs_bubas_operational_differences.md`, `docs/languages/source_of_truth_hierarchy.md`, `docs/references/architecture/semantic_and_lowering_wiring.md` | `languages/bubas/runtime/bubas_runtime.cpp` becomes `languages/bubas/lowering/src/bubas_runtime.cpp`. |
| `docs/references/architecture/dynamic_and_hardcoded_parser_architecture.md` | The `syntax_kernel.hpp` path. |
| `docs/references/architecture/generated_outputs_policy.md` | The link to the missing concepts page: retarget it or drop it. |
| `docs/editors/vscode.md` | `examples/example.bu`. |
| `docs/references/development/python_tooling_reference.md` | `docs/for-ai` and `languages/__init__.py`. |
| `docs/concepts/lexer_engine.md` | Verify "identifiers are ASCII (upgrade planned)" against the lexer, and state what is true. |
| `docs/howto/import_from_codex_mirror.md` | Delete. The worktree pipeline replaced the mirror workflow. Inbound links are removed. |
| `docs/howto/build_buchar.md`, `docs/howto/how_to_build_buchar.md` | Merge into `build_buchar.md` and delete the other file. Retarget inbound links. |
| `docs/cli/bootstrap.md` | New, for `bucle bootstrap`. It is listed in `docs/cli/readme.md`. |
| `docs/references/architecture/compiler_pipeline_overview.md` | Add the Symbolic VM stages, generation and submit, runtime fragments and the middle end, and link the technology pages. |
| `docs/references/readme.md` | List `bud_format_reference.md`, `fmt_system_reference.md` and `dynamic_and_hardcoded_parser_architecture.md`. |
| `docs/languages/*/overview/implementation_status.md` | Replaced by the generated page DG-UPDATE-42-B chooses. The renderer, the master (S2 only), and the router line that forbids the pages move with it. |

## W3 - the front door

| File | Change |
| --- | --- |
| `README.md` | Add **How it works**: a pipeline diagram (grammar to parsers, AST, Symbolic VM, semantic passes, BIR, LLVM, executable or JIT), the two modes and their parity, where the canonical inputs live, and that the submitted generated C++ is never edited by hand. It links the four `docs/technology/` pages. Add a short **bglab** section. The directory table gains `providers/`, `benchmarks/` and `third_party/`, and says where the CLI, generator and harness live. **Building** says up front that the build is Windows-only on a self-built LLVM-MinGW SDK, and links the toolchain page. **Where to start reading** sends humans to Getting Started, By Example, and Coming from Python/MATLAB/Fortran, with the AI guide named as the exhaustive reference. **Contributing** is aligned with ROADMAP. |
| `ROADMAP.md`, `CONTRIBUTING.md`, `README.md` | One statement of whether pull requests are accepted today. The maintainer decides the wording, because the agreements are drafts pending legal review. |
| `docs/readme.md` | Regroup by audience: *Use BUCHAR*, *Understand the compiler* (technology, architecture, principles), *Extend it* (add a language, bglab, references), *Develop this repository* (policy, contracts, router, inventory, decision record). The CLI list becomes complete. The `todo.md` pointer is worded so that it survives DG-IP-G withholding the file. |
| `docs/glossary.md` | New. BIR, Tier A/B/C, hardcoded/dynamic, Dev/Stable, cut CLI, fused CLI, generate/submit, parity, golden, runtime fragment, phase, gate code, home. Linked from README and the map. |
| `docs/development_model.md` | New, one page. Maintainer and agents, worktrees and phase branches, phases, decision gates and the record, logs and the index. `AI_USAGE.md` and README's *Authorship* paragraph link it rather than the logs folder. |

## Validation

```powershell
python tests/docs/decision_routes.py --self-test
python tests/docs/validate_agent_docs.py
python tests/docs/render_snippet_docs.py --check
python tests/docs/check_doc_closure.py
python tests/docs/generate_phase_index.py
git diff --check
```

The decision index must list every code that `docs/visions.md` defined at the
phase's start: 148 headings. Count it before and after.

## Remaining risk

* **A parallel branch that adds a record to `docs/visions.md`** conflicts with
  its deletion. The maintainer re-routes such a record at integration. This
  phase should land in a package with no other phase that resolves a
  cross-cutting gate.
* **Shipped-set closure.** The technology pages ship. A new link from one of
  them to the glossary or the principles page fails `check_doc_closure.py` as
  `out-of-set` unless the target ships as well.
* **DR3's judgement.** The forecast table marks the records where reading them
  may change the home. The validator checks that a record sits where its
  **Governs** path routes, not that the path was well named.
