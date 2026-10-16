<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-15 - the remaining error pages

**Commit:** `bd8cc354` (2026-10-16)

`DOCS/WEB-13` gave 7 of BUCHAR's 109 diagnostic codes a page. This phase
writes the other 102, so every code a message can print has a page and
`buchar explain` answers for all of them. Specified in
`docs/references/development/logs/docs-web-15.spec.md`, the campaign spec,
which closes with it. Gates DG-WEB-15-A and -B resolved A1 and B1
(`docs/visions.md`); the maintainer also chose to let a page show a module of
its case, and to make B0030's message ASCII here rather than defer its page.

## What changed

- **102 pages**, `docs/languages/buchar/errors/B0001.md` to `B0109.md`, from
  masters under `docs/languages/buchar/authoring/errors/`, each drawing on a
  new pair `tests/buchar/cases/compile/err_<code>_bad` (`expect_error`, a
  golden whose only or first located diagnostic carries the code) and
  `err_<code>_good` (`compile_only`), 205 cases with B0013's second repair
  `err_b0013_good_typed`. The nine codes no existing case reported first now
  each have one. Four module codes carry module files in their cases; the
  `@save`/`@load` cases take `compile_cwd`, as `ai175` does. The registry marks
  all 109 `documented`, and B0047's title now says what the compiler refuses:
  a view parameter declared `own` (a `ref` one is accepted).
- **B0030's message is ASCII.** `json_hooks.cpp` printed `'SI' → 'CGS'` in
  its `show` and `rebase` refusals, which reached the goldens as mojibake; it
  prints `->`, and `t157`'s and `t173`'s goldens were regenerated.
- **`render_snippet_docs.py`.** A `snippet` takes a `"file"`, another source
  of its case by its path inside the case: shown whole, and with a `code`
  held to the coded rule against the diagnostics located in that file; a
  `case-diagnostic` naming the same file quotes one, located by that path.
  A line a message names (`declared at line 10`) is counted as shown, and one
  in the banner is refused. A non-ASCII diagnostic is refused. Located
  diagnostics are anchored at a path separator. Twelve self-test controls.
- **Bundles (B1).** `bundle_pages` puts the error pages after the examples
  and benchmarks in `buchar-examples-for-ai.md`; `buchar-for-ai.md` keeps the
  index. Its header, the examples header, `AGENTS.md` and the for-ai
  `index.md` say where a page is and name `buchar explain`; `index.md` no
  longer names a page's heading in the language file. One self-test assertion
  replaced.
- **Shipping.** `shipped_docs.py` lists the 102 pages under WEB-13's reason,
  `image_baseline.txt` gains 204 paths, and the pipeline reference gains the
  error-page row.

## Validation

- Dev regenerated for all three languages and rebuilt, then Dev and Stable
  rebuilt after the message change: no warnings.
- `test.py update ... --write-missing --build dev` for every new bad case and
  `--force` for `t157`, `t173`: parity-gated. `test.py run buchar compile
  --strategy parity --jobs auto --build dev`, the whole suite: 1754 passed,
  0 failed.
- `render_snippet_docs.py`, `--check`, `--self-test` and its 13 unit tests;
  `check_diagnostic_codes.py` and `--self-test`; `check_doc_closure.py`,
  `check_shipped_commands.py`, `scan_doc_constructs.py`;
  `render_html_docs.py --self-test` (56) and a full render;
  `check_rendered_image.py --stage`; `check_license_headers.py`;
  `check_reproducible_paths.py --tracked`; `git diff --check`: all pass.
  `validate_agent_docs.py` passes but for DT5 on `docs-web-14.md`, whose
  `pending` hash the maintainer's record step replaces.
- `buchar-for-ai.md` is 444,003 bytes against its 500,000;
  `buchar-examples-for-ai.md` 1.49 MB.
- `check_install_image.py --image out/install_web15`, staged with
  `cmake --install` from the reconfigured Stable tree: 15 checks pass,
  oneMKL skipped as absent, the path set equal to the baseline, and
  `buchar explain` printing all 109 pages from the non-ASCII copy.

## Left as found

The writers met compiler behaviour no page claims and this phase does not
change. A `@table` listing of about 800 or more elements bound to an `expr`
overflows the compiler's stack with no diagnostic. A duplicate string key in
an `assoc` literal escapes B0006 and fails at run time. Ten goldens still
hold mojibake from em dashes in diagnostic literals. Several refusals carry
no code (an unknown record field, `.size` on a list, the index count of a
rank-2 array). After a failed module import the modes report different
follow-on errors (`BUCLE/PASS-ABORT-PARITY`), so the module pages' programs
use their modules only in `initialization:`. The B0079 page quotes the
search path as the golden records it, `<repo>` and `<build>` included.
