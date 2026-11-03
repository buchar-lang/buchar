<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/BGLAB-1 - bglab's documentation generated like BUCHAR's

Specification of a closed phase. Its record: `docs-bglab-1.md` beside this
file. Authoring rules: `docs/references/development/work_tracking_contract.md`.
Resolved gates: `docs/visions.md`, *bglab's documentation is generated like
BUCHAR's* (DG-BGLAB-1-A..E).

**Status: closed 2026-11-03.** Unscheduled before that day; the maintainer
opened it to give the `bucle/bglab` section of `buchar-lang.org` and the bglab
image one documentation corpus.

## Starting point

`CLI/BUCLE-LAB-5` gave bglab a documentation set of its own - the teaching
guide and the command reference - and the five starters. Both pages were
written by hand, so none of their outputs was checked: the guide's first
grammars matched no case, and the reference quoted output from cases whose
banner put the program on line 9. The starters' results were checked by
`tests/bglab/check_starters.py`, but no page showed them. The guide described
the `.bg` VS Code extension, which neither image carried.

## What the phase delivers

1. **The method.** `tests/docs/render_snippet_docs.py` renders bglab masters
   under `docs/bglab/authoring/` (DG-BGLAB-1-A). A master draws program text
   and output only from a `tests/bglab/cases/doc_*` case or from the starter
   its header names (DG-BGLAB-1-B), so `--check` fails a page whose output
   bglab no longer prints.
2. **The pages**, every one rendered from a master:

   | Group | Page |
   | --- | --- |
   | Get started | `docs/bglab/user/getting_started.md` |
   | Learn | `docs/howto/learn_grammars_with_bglab.md`, `docs/bglab/user/grammar_patterns.md` |
   | Starters | `docs/bglab/starters/<nn>_<name>.md`, one per starter |
   | Use | `docs/bglab/reference/grammar_language.md`, `docs/bglab/reference/tree_instructions.md`, `docs/bglab/user/when_bglab_refuses.md`, `docs/cli/bglab.md` |
   | Go deeper | `docs/bglab/technology/from_grammar_to_compiler.md` |

   The two existing pages keep their paths, and the groups keep the `learn`
   and `use` ids, because the site links both (DG-BUCLE-LAB-5-B).
3. **Five new starters** (DG-BGLAB-1-D): `06_dangling_else`,
   `07_own_lexer`, `08_tree_contract`, `09_identifier_or_call`,
   `10_tiny_imperative`. `check_starters.py` keeps a `--sets` report for every
   grammar and a `--ast` run for every schema a starter holds.
4. **The `.bg` extension in the bglab image** (DG-BGLAB-1-C): an optional
   component, an installer task that hands it to VS Code, and an editor
   download in bglab's release record and web export.
5. **The stale grammar reference** (DG-BGLAB-1-E):
   `docs/references/frontend/bucle_grammar.md` states the placeholders as the
   grammar parser reads them.

## Validation

Dev and Stable builds; `run_bglab.py` and `check_starters.py` on both;
`render_snippet_docs.py --check` and `--self-test`;
`render_html_docs.py --product bglab --check`;
`check_rendered_image.py --preview --product bglab`; `check_doc_closure.py`,
`check_shipped_commands.py`, `check_license_headers.py`,
`validate_agent_docs.py`; `release.py --build dev --trust none --product
bglab`, its image audit against the rewritten baseline; `web_export.py`; and
`check_release_current.py`'s structural checks.

## Constraints

- No compiler, parser or bglab source changes. A defect the pages expose is
  recorded, not fixed here: `[ ... ]+` accepts zero repetitions, so the
  reference teaches `a [ a ]` for one or more and does not document `+`.
- A page states only what bglab does: `LOG`, `LOGREG` and `ENDTOKEN` have no
  effect a bglab reader can see, so the instruction reference omits them.
