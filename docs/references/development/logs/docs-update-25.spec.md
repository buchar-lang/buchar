<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-25 - the language guide takes its language's name

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, gates resolved.** The BUCHAR rename and case reindexing are
implemented in the worktree. This follow-up converts the existing PASCALLI and
BUBAS guides to the same master-plus-harness-case pipeline before phase closure.

## What is asked

`docs/languages/buchar/overview/language_ai_guide.md` becomes
`buchar_ai_guide.md`. It is the document a BUCHAR author reads and the largest
single page the installer ships, and the name it has today says neither which
language it describes nor that a person is its reader.

`DG-INSTALL-1-H` deferred this deliberately: *"Renaming the canonical file
touches LA7, the authoring contract, and every inbound link; it is a separate
documentation phase if the name matters to users."* It does, so this is that
phase.

## What the repository already settles

Measured against the tree on 2026-09-24.

- **76 tracked files mention the name.** 60 of those mentions are in phase logs
  under `docs/references/development/logs/`.
- **Not one of the 60 is a Markdown link.** Every mention in a log is prose or
  an inline code span. This is the measurement that decides DG-UPDATE-25-B:
  the immutability DT5 places on a log narrative costs a rename nothing that a
  reader can click.
- **20 live links across 14 files point at the file**, including `README.md`
  and `ROADMAP.md`, which are the two pages a public repository is read
  through, and four `authoring/*_master.md` files whose rendered copies under
  `user/` carry the same link.
- **The validator hard-codes the name for all three languages.**
  `tests/docs/validate_agent_docs.py:331` builds
  `docs/languages/<language>/overview/language_ai_guide.md` in a loop over
  `pascalli`, `bubas` and `buchar`, and checks seven required sections, the
  subsection depth, the offline-dependency rule and the AG2 prose ceiling
  against it.
- **The BUCHAR guide is generated.**
  `docs/languages/buchar/authoring/language_ai_guide_master.md` carries a
  `snippet-doc` directive naming `../overview/language_ai_guide.md` as its
  output, and `tests/docs/render_snippet_docs.py` documents that path in its
  own header comment. The PASCALLI and BUBAS guides are handwritten.
- **The agent policy names the file.** `AGENTS.md` and its mirror `CLAUDE.md`
  name `language_ai_guide.md` in LA7 and in the fast-bootstrap route, and
  `docs/references/development/agent_session_bootstrap_router.md` and
  `language_ai_guide_authoring.md` name it again. `validate_agent_docs.py`
  enforces that the two policy files stay identical.
- **The BUCHAR guide is 3,543 lines and sits about six lines under the AG2
  prose ceiling** (`OTHER/LICENCE-4` measured 22.26 percent against a 23
  percent cap). Any explanatory line added by this phase belongs in a snippet
  comment, not in prose.
- **`tests/examples/check_examples.py` and
  `tests/harness/bucle_harness/languages/buchar.py` mention the name in
  comments only**, so neither changes behaviour.

## Constraints on this phase

- **A phase log is never rewritten** (DT5). The 60 mentions stay as they are:
  a log states what was true when it was written, and the file *was* called
  that.
- **The generated guide is not edited.** LA7 and the authoring contract put the
  change in the master and its `snippet-doc` directive;
  `render_snippet_docs.py` writes the output, and the validator rejects stale
  output.
- **`AGENTS.md` is canonical and `CLAUDE.md` is its identical mirror.** Both
  change in the same edit or the validator fails.
- **No page's prose is rewritten beyond the name.** A rename phase that also
  improves sentences is an opportunistic refactor and is forbidden by rule 4.
- **The validator fails fast**, one error per run, so a repair uncovers the
  next. Budget several passes rather than one.

## Stages

| Stage | Concept | Deliverable |
| --- | --- | --- |
| **U0 - Decisions** | Resolve DG-UPDATE-25-A and -C | Gates recorded |
| **U1 - The authority** | Rename the master, its `snippet-doc` output path, and the generated guide; regenerate | The guide at its new path |
| **U2 - The checkers** | `validate_agent_docs.py`'s loop becomes a formatted name; `render_snippet_docs.py`'s header comment follows | Checks that name the pattern, not one file |
| **U3 - The contract** | LA7 in `AGENTS.md` and `CLAUDE.md`, the bootstrap router, the authoring contract, and the development readme | The policy names the pattern |
| **U4 - The links** | All 20 live links, including `README.md`, `ROADMAP.md`, the four masters and their rendered copies | Every live link resolves |
| **U5 - Closure** | A scan proving no live document outside the logs still names the old path, and no link anywhere resolves to a missing file | A clean tree |

### Follow-up stages

| Stage | Concept | Deliverable |
| --- | --- | --- |
| **U6 - PASCALLI source ownership** | Extract each PASCALLI source fence in document order | `pascalli_ai_guide_master.md` plus active `aiNNN_<keyword>` cases |
| **U7 - BUBAS source ownership** | Extract each BUBAS source fence in document order; retain literal output fences in the master | `bubas_ai_guide_master.md` plus active `aiNNN_<keyword>` cases |
| **U8 - Generic renderer** | Derive source name, region comment, and output fence language from the case language | One renderer contract for all three languages |
| **U9 - Three-language closure** | Regenerate without content drift and run the affected harnesses | All guides fresh and every extracted case active |

## Decision gates

### DG-UPDATE-25-A - how many guides are renamed

| Option | Scope | Trade-off |
| --- | --- | --- |
| A1 | BUCHAR only: `buchar_ai_guide.md`, with PASCALLI and BUBAS keeping `language_ai_guide.md` | Smallest change, and only BUCHAR's guide ships. But the validator's loop over three languages must become a per-language lookup table, and the tree then has two conventions for one kind of document with nothing stating which applies where |
| **A2 (recommended)** | All three: `buchar_ai_guide.md`, `pascalli_ai_guide.md`, `bubas_ai_guide.md` | The rule becomes a pattern - *a guide is named for its language* - so the validator's loop stays one formatted string and LA7 states a convention rather than a file name. Two extra renames, both handwritten files with few inbound links, and both outside the shipped set so nothing user-facing depends on them |

A2 is recommended because the cost is two file renames and the alternative is a
convention that has to be remembered. It is also the form that survives a
fourth language.

### DG-UPDATE-25-B - what happens to the 60 log mentions

**Decided by measurement: nothing.** None is a Markdown link, so none breaks.
DT5 forbids rewriting them and there is no reader-visible cost to obeying it.

A stub left at the old path was considered and rejected: it is a second file to
keep, a page a reader can land on and mistake for the guide, and it would exist
to repair links that do not exist.

### DG-UPDATE-25-C - the name itself

| Option | Name | Trade-off |
| --- | --- | --- |
| **C1 (as requested)** | `buchar_ai_guide.md` | What was asked for, and it keeps continuity with every log, the authoring contract, and the `language_ai_guide_authoring.md` page name. `AI` is accurate about the document's origin - it was written for a reader with no repository access, which is what LA7 still enforces |
| C2 | `buchar_language_guide.md` | The shipped set is read by a physicist, and `docs/languages/buchar/readme.md` and the getting-started page already introduce the file as *the language guide*. A page named `ai_guide` invites a reader to think it is a guide about AI, or a document not meant for them - the opposite of the reason it is being renamed |

C1 is recorded as the maintainer's stated choice. C2 is written down once
because this phase is the only cheap moment to take it: after the rename, a
second rename costs the same work again.

## Validation

- `python tests/docs/render_snippet_docs.py` then `--check`: the guide
  regenerates at the new path and is current.
- `python tests/docs/validate_agent_docs.py`: OK, run repeatedly until clean
  because it fails fast.
- `python tests/docs/check_license_headers.py`: the renamed files keep their
  tags.
- A link scan over every tracked Markdown file outside the logs: every relative
  link resolves to an existing file, and no live document names the old path.
- `python tests/harness/test.py run buchar frontend --strategy parity` and the
  86 `guide_*` compile cases: the guide's snippets come from harness cases, so
  a regeneration that changed content rather than only a name would show here.
- `git diff --check`; every touched file stays LF and ASCII.

## Remaining risk

- **The rename is the whole change, so a content difference is a defect.** The
  regenerated guide must differ from its predecessor in nothing but its own
  path and the links into it; that should be asserted by diff rather than
  assumed from a passing render.
- **The published logs will name a file that no longer exists.**
  `DG-LICENCE-B` publishes all 489 of them. Accurate as history, and a reader
  who searches the name finds the new file immediately - but it is the kind of
  thing that reads as neglect to someone who does not know DT5.
- **`language_ai_guide_authoring.md` keeps its own name** under A2 unless the
  phase renames it too, which would add a second convention question to a phase
  about the first one. Left alone deliberately; worth one sentence in the
  contract saying so.
