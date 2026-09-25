<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HELP-1 - the rendered documentation corpus

**Commit:** `bb7021d1` (2026-09-25)

Specification: `docs/references/development/logs/bucle-help-1.spec.md`.

## What this phase became

It was specified as `bu_help.exe`, a viewer that would render the installed
Markdown to HTML on demand and serve it on loopback. It shipped as a Python
tool that renders once at release, and no executable at all.

The reversal happened before any code was written and is the phase's most
consequential outcome, so it is recorded first. `DG-INSTALL-1-I` had chosen
read-time rendering because packaging-time HTML would "put a second copy of
every page in the image, with rewritten links, drifting from the canonical
text". Three facts retired that reasoning:

- **The corpus is already derived.** `buchar_ai_guide.md` opens with
  `<!-- Generated file. Do not edit directly. -->` and is half the shipped set
  by line count. "The image ships the canonical Markdown" was not true of its
  largest page. Canonical input, derived output and a staleness gate is this
  repository's central pattern, not a hazard it avoids.
- **A published documentation site was not considered.** It needs
  Markdown-to-HTML regardless, so the renderer is a cost paid whatever the
  installer does — and it supplies the discovery no local viewer could.
- **The read-time design's costs sat in other phases.** A second signed PE, a
  listening socket working against the SmartScreen reputation
  `DG-INSTALL-1-G` needs, and a parser this project would own.

What survived is the rule rather than the mechanism: rendering at release is
legitimate because the output is *derived and regenerated*, and three
constraints carry the original objection's force — the HTML is never
committed, a defect is fixed in the Markdown, and one generator feeds both
destinations.

## Decisions

Every gate resolved or withdrawn; option analysis in `docs/visions.md`.

| Gate | Outcome |
| --- | --- |
| `DG-INSTALL-1-I` | Reversed to render at release. `DG-INSTALL-1-A`'s amendment admitting `bu_help.exe` withdrawn with it |
| `DG-INSTALL-1-H` | Amended twice: the index page left the set, five pages joined, then four `bucle`-flavoured CLI pages and two provider-build pages left. 22 → 16 pages |
| -A | A pinned CommonMark package on the packaging machine. Nothing ships, so vendoring carries no `NOTICE`, licence-group or signing cost |
| -D | One `all.html`; the browser's own find searches the corpus offline |
| -F | A reference that does not resolve fails the render — by consequence, since with no server there is no other place to catch one |
| -G | Amended to **G3**: HTML, the canonical Markdown verbatim, and an agent payload. G1 (HTML only) was wrong: an agent reads Markdown, and the user copies it into their own project |
| -I | A BUCHAR lexer over the keyword table the compiler's own lexer uses |
| -J | The shipped set becomes `tests/docs/shipped_docs.py`, data with a stated reason per page |
| -K | Standalone documents plus a documented injection point for `DOCS/WEB-1`'s shell |
| -B, -C, -E | Withdrawn — transport, document root and binary-versus-subcommand all describe a program that no longer exists |

`DOCS/WEB-1` was raised as a separate phase: a project website, not a
documentation site, carrying presentation, discovery, the corpus, downloads
and news.

## Files changed

**New tooling** (`tests/docs/`, 2,328 lines): `shipped_docs.py`,
`check_doc_closure.py`, `check_shipped_commands.py`, `scan_doc_constructs.py`,
`render_html_docs.py`, `buchar_lexer.py`, `check_rendered_image.py`,
`requirements-docs.txt`, and `fixtures/` (two feature pages).

**New authored product** (`docs/authoring/`): `page.html`, `docs.css`, and
`for-ai/` with `AGENTS.md`, `index.md`, `README.md`, `bundle_header.md`. Placed
under `docs/` rather than beside the scripts because it is shipped material,
on the same principle as `docs/languages/buchar/authoring/`.

**New documentation**: `shipped_documentation_pipeline.md`,
`documentation_toolchain_setup.md` (both indexed in the development
references), `docs/howto/build_direct_solver_providers.md`, and
`docs/references/phases/docs-web-1.md`.

**Canonical repairs**, each for a defect a check found: two broken guide
anchors (via the authoring master); `compile.md` and `run.md` unlinked from
commands the shipped binary lacks; `buchar.md` gained a `buchar version`
section and had four table rows escaped; `licence.md` retitled; `performance.md`
and `getting_started_master.md` stripped of routes `buchar` does not expose;
`enable_external_direct_solvers.md` split by audience and its benchmark
passage rewritten; `finite_differences.md` re-attributed one invocation.

**Amended**: `visions.md`, `buchar-install.md`, `other-sign-1.md`, `todo.md`,
`docs/references/development/readme.md`.

## Generated files regenerated

`render_snippet_docs.py` after each master edit; `out/docs/markdown_constructs.md`;
`out/docs/phase_index.md`. The render itself produces 43 files, 2.4 MB, in
`out/docs/html/` — untracked, and never committed by design.

## Validated

All checks pass. The three corpus checks run on a bare Python with neither
pinned package installed, which is itself the proof that only the render needs
the environment.

| Check | Result |
| --- | --- |
| `shipped_docs.py` | 16 pages, 7,371 lines, 55 example sources |
| `check_doc_closure.py` | 6 controls; every reference resolves |
| `check_shipped_commands.py` | 12 controls; no example names a binary or repository path an installation lacks |
| `scan_doc_constructs.py` | 7 controls; 17 construct kinds, all classified |
| `render_html_docs.py --self-test` | 28 assertions over the fixture corpus |
| `check_rendered_image.py --stage` | 18 pages, 1,279 references and anchors; Markdown byte-identical to source; `CLAUDE.md` mirrors `AGENTS.md`; 46 index targets |
| Idempotence | second render byte-identical |
| `check_license_notices.py` | 89 checks, **unchanged** — nothing new ships |
| `validate_agent_docs.py`, `git diff --check`, `check_license_headers.py` | clean |

The fixture corpus covers every construct kind the shipped set uses, asserted
by diffing the two scans rather than by inspection. The output is fully
offline — no rendered page references an external URL. Dark mode pairs
`mark_on_dark.png` with the dark ground, satisfying
`graphics/logos/buchar/readme.md` on every page.

**No build was run and none was needed**: the phase touches no C++, no CMake
and no language tree. `check_license_notices.py` was run against the existing
stable tree to confirm the image gained nothing.

## What the checks found, and why there are five of them

Each check exists because the previous set passed something a reader would
have seen. This is the phase's transferable result.

- **49 unresolved references** in the shipped set, 40 from the index page
  alone — which shipped *as the repository's* index and linked the whole
  documentation tree. That became a gate amendment rather than 40 repairs.
- **Two constructs the specification's own list had missed** — fifteen indented
  code blocks and nine thematic breaks. The list was written by reading the
  corpus attentively and was still incomplete, which is the argument for a
  real CommonMark parser stated as a measurement.
- **A divergence between the closure check and the renderer** over links into
  `examples/`: the check accepted them, the renderer could not rewrite them.
  Neither could see it alone, because the defect was in the mapping.
- **402 dead anchors in `all.html`** — ids stripped to avoid duplicates,
  same-page links left pointing at them. Invisible to every Markdown-space
  check; found by resolving references where a reader would.
- **29 `bucle` invocations** across four pages for a binary that does not ship,
  and later `python benchmarks/... --build dev` for a directory no installation
  carries. Every other check ignores prose or strips fenced blocks, so the one
  place a runnable command appears was the one place nothing looked.
- **Four malformed table rows** — a `|` inside a code span still splits a cell.
  Valid Markdown, working links, a ragged table.
- **31 anchors the renderer emits denied by the closure check, and 22 it never
  emits believed in** — `headings()` slugged code-span headings after stripping
  the spans. Latent because nothing linked to such a heading; the agent index,
  written the same day, links to dozens.

Each of those was negative-tested by reintroducing the defect and confirming
the check names the real line.

## Remaining risk

- **`DG-INSTALL-1-H` and `shipped_docs.py` are the one pair nothing checks.**
  They agree, compared by hand. That is the arrangement `DG-HELP-1-J` removed
  everywhere else, left standing because a checker parsing a phase document
  couples a test to prose that DT5 eventually moves. Stating the set once in
  the module and having the gate cite it is the alternative.
- **`DG-INSTALL-1-E` should be reopened by `BUCHAR/INSTALL-2`.** It resolved
  *not shipped: the user builds it*, and the reason the provider how-to had to
  be split by audience is that this audience will not build one. The
  capability is documented and unreachable for them.
- **The agent index's synonyms are authored and unverifiable.** Its 46 targets
  are checked; a *missing* synonym cannot be. It is the one hand-maintained
  table this phase leaves, kept deliberately: colocated `<!-- index {...} -->`
  directives in the house style `render_snippet_docs.py` already uses are the
  successor, worth taking when the table outgrows one readable file.
- **The bundle is 306 KB**, a reference to grep rather than to hold whole. A
  shorter second bundle is a `BUNDLE_ORDER` change if use shows it matters.
- **The three corpus checks classify blocks with line-based heuristics** —
  fence, indent and context rules, exercised by 25 controls. They can be
  re-based on the renderer's token stream; a simplification, not a defect.
- **A pinned dependency is new for this toolchain.** Small, on one machine,
  reaching no user — but the release recipe now has a prerequisite, and
  `tests/docs/` was stdlib-only before this.
