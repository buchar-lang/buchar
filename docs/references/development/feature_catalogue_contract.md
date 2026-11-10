<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Feature Catalogue Contract

This page governs each language's feature catalogue and the status page
generated from it. A status names the evidence that proves it, and the renderer
refuses a status its evidence does not prove, so the page cannot claim more
than the test cases show. It is enforced by
`tests/docs/render_feature_status.py`, which `render_snippet_docs.py` runs.

Related references:

* [Work Tracking Contract](work_tracking_contract.md), DT11 - which phases
  must update a catalogue
* [Language AI Guide Authoring](language_ai_guide_authoring.md) - the guide
  master each catalogue mirrors
* Resolved as `DG-UPDATE-42-B` in
  [`docs/decisions/documentation.md`](../../decisions/documentation.md)

## The two files

| File | Edited how |
| --- | --- |
| `docs/languages/<lang>/authoring/<lang>_features.json` | By hand, in the phase that changes a feature |
| `docs/languages/<lang>/overview/implementation_status.md` | Never. `python tests/docs/render_snippet_docs.py` writes it, and `--check` fails while it is stale. |

The page has three sections, each from its own authority:

* **How the language is built.** Derived from the tree: the layers that
  `languages/<lang>/manifest.json` enables, the cut CLI, the harness adapters,
  and whether deep goldens exist.
* **What it supports.** The catalogue, one table per group.
* **What it does not do.** The catalogue's `partial`, `syntax-only`, `absent`
  and `planned` entries, each linked to the page that states the limit to a
  user.

The page carries no run result, no timing and no count, because those move with
every new case. That is what keeps a tracked page from conflicting on every
merge. The harness proves that an evidence case passes; the renderer proves only
that it exists, is active, and has the outcome class the status needs.

## Rules

**FC1 - One catalogue per language, mirroring its guide.** Each feature names
the guide section that teaches it, in its `guide` field, as `Group` or
`Group/Section` exactly as the guide master headings spell them. Every guide
section that cites a snippet is named by at least one feature, so the guide and
the catalogue cannot drift apart unnoticed. A feature the guide does not teach,
such as an absent one, names no section.

**FC2 - A status is proven by its evidence.** Evidence is the main source of a
harness case. Its class is the renderer's own case classification:
`compile-pass`, `runtime-error`, `compile-error`, or `frontend-pass`.

| Status | Requires | Means |
| --- | --- | --- |
| `supported` | a `compile-pass` or `runtime-error` case | compiles in both modes and runs as its goldens say |
| `partial` | the same, and a `limit` | works, within a stated limit |
| `syntax-only` | a `frontend-pass` case, no stronger one, and a `limit` | parsed and checked, with no runtime meaning yet |
| `refused` | a `compile-error` case; `decision` names the gate when one decided it | deliberately rejected, with a located diagnostic |
| `planned` | a `phase` or `gate` that is still open | scheduled or decided-to-decide, not built |
| `absent` | a `limit`, and no evidence | not provided, and not scheduled |

**FC3 - Evidence is live.** Every cited case exists, carries no
`harness.skip`, and lies under `tests/<lang>/cases/`.

**FC4 - A limit is a link a reader can follow.** `limit` is a path relative to
`docs/languages/<lang>/`, with an anchor that a heading of that page produces.
The page is the one that states the limit to a user: BUCHAR's
`user/current_limits.md`, a `tests/known_limitations.md`, or the generated
guide where it already says a construct is syntax only.

**FC5 - A plan cannot outlive its phase.** A `phase` must be named in
`docs/todo.md`, its queue or its deferred table. A `gate` must be open: named
in `docs/todo.md` or a phase specification, and defined by no decision record.
When the phase closes or the gate resolves, the render fails until the entry
moves on, so the step that closes the work forces the status update.

**FC6 - Identifiers are stable.** An `id` is lowercase words joined by `-`,
with groups separated by `.`, and is unique in its catalogue. A phase log names
features by `<lang>:<id>` (DT11) and is never rewritten (DT5), so an id is never
renamed. A feature whose meaning changes gets a new id.

## The catalogue

```json
{
  "language": "buchar",
  "groups": [
    {"title": "Collections", "features": [
      {"id": "collections.dynarray-resize", "title": "Resizing a dynamic array",
       "status": "supported", "guide": "Data types/Runtime-sized dynamic array and resize",
       "evidence": ["tests/buchar/cases/compile/rbe_09_arrays_and_views/main.bu"]},
      {"id": "collections.bracket-slices", "title": "Python-style bracket slices",
       "status": "absent", "limit": "user/current_limits.md#views-and-slicing"},
      {"id": "calls.keyword-arguments", "title": "Keyword arguments",
       "status": "planned", "gate": "DG-5-D"}
    ]}
  ]
}
```

Fields other than `id`, `title`, `status`, `guide`, `evidence`, `limit`,
`phase`, `gate` and `decision` are refused. Group order and feature order are
the page's order.

## Working a phase

* **Feature implementation.** Add or flip the entry, cite the case the phase
  added, render, and name the entry in the log's **Features** line (DT11).
* **Fix.** When the fix changes what a cited case proves, the render fails.
  Update the entry, and name it in **Features**.
* **Other maintenance.** Nothing, unless a render fails.

```powershell
python tests/docs/render_snippet_docs.py           # writes the guides and the status pages
python tests/docs/render_snippet_docs.py --check   # what the validator runs
python tests/docs/render_feature_status.py --self-test
```
