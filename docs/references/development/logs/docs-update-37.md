<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-37 - `GEMINI.md` beside `AGENTS.md` and `CLAUDE.md`

**Commit:** `27b1fd13` (2026-10-23)

Gemini CLI reads `GEMINI.md` and, by default, not `AGENTS.md`. Both the
repository policy and the drop-in a BUCHAR installation ships now carry a third
mirror under that name, derived the same way as `CLAUDE.md`. Gemini CLI needs
nothing the other two lack: its file is plain Markdown with no required
structure. The one behaviour it adds is `@path` imports, which it ignores inside
code spans and code blocks. Neither text has an `@` outside one.

## What changed

- **Repository policy.** `GEMINI.md` at the root is byte-identical to
  `AGENTS.md` and `CLAUDE.md`, and the opening sentence of all three names it.
  `validate_agent_docs.py` requires each mirror to match `AGENTS.md`, and
  `check_license_headers.py` classifies it with the header it carries.
- **The shipped drop-in.** `render_html_docs.py` derives `for-ai/GEMINI.md`
  from `docs/authoring/for-ai/AGENTS.md` with the same one-comment note as
  `CLAUDE.md`, naming Gemini CLI, so the install image, the installer and the
  web export all carry it. `check_rendered_image.py` requires it and checks it
  is a mirror, and `image_baseline.txt` gains its path.
- **Documentation.** The template's sentence about its mirrors, the for-ai
  `README.md`, the *Using BUCHAR with an AI coding agent* master and its
  rendered page, the shipped documentation pipeline, the two Python tooling
  pages and the bootstrap router's documentation route name the third file.

## Validated

- `validate_agent_docs.py` OK; `check_license_headers.py`: 5,432 files carry
  their header, `GEMINI.md` among them.
- `render_snippet_docs.py` re-rendered only `using_an_ai_agent.md`; `--check`
  OK; `test_render_snippet_docs.py` 13 tests OK.
- `render_html_docs.py --self-test` 57 assertions pass; the full render wrote
  527 files, and `for-ai/GEMINI.md` below its note matches `AGENTS.md` byte for
  byte. `--check`, `check_doc_closure.py` and `scan_doc_constructs.py` OK.
- `check_rendered_image.py --stage` OK, 246 pages. A copy of the render with an
  edited `GEMINI.md` failed as not a mirror, and one without it as missing.
- The Dev tree installed into a scratch image; `check_install_image.py`: 15
  checks OK, the path set matching the baseline at 1,184 files, the optional
  oneMKL provider skipped as not configured.
- `web_export.py --build dev` into scratch: `docs/for-ai/GEMINI.md` is
  exported and listed in `manifest.json`.
- `git diff --check` clean.
- Not run: the language harnesses and the builds, because no compiler source
  changed. `render_snippet_docs.py --self-test` still fails its *mangled
  diagnostic* assertion, as `DOCS/AIEVAL-1B` recorded before this phase.
