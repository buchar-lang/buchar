<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/EOL-1 - generated figures and pages are compared byte for byte

**Commit:** `2e7b3287` (2026-10-21)

`.gitattributes` gave `.svg` and `.html` only the catch-all `* text=auto`. Under
`core.autocrlf=true`, which Git for Windows sets in its system configuration, a
checkout therefore wrote them with CRLF, although every one is stored as LF.
The tools that produce them write LF, and two release gates compare them byte
for byte, so a CRLF checkout failed both without any content change:

- `tests/examples/check_examples.py` rewrites an example's `results/` with LF.
  When the index recorded the CRLF size, `git status` listed the file as
  modified, because Git treats a size change as modified without comparing
  content. `release.py` and `web_export.py` read `git status --porcelain`, so a
  release cut after the example gate was stamped `worktree dirty`.
- `tests/packaging/check_release_current.py` compares each exported benchmark
  figure with `benchmarks/<suite>/<name>/content/` as raw bytes. The export is
  written as LF, so a CRLF `content/` checkout reported `exported benchmark
  figures differ from their content` for figures that differ only in line
  endings.

`*.svg` and `*.html` are now `text eol=lf`, beside the existing source and
documentation rules. Every tracked `.svg` and `.html` is already stored as LF,
so no blob is renormalized. The attribute governs checkouts made after it and
does not rewrite a file already on disk: a worktree checked out earlier keeps
its CRLF copies until they are checked out again.

## Files changed

- `.gitattributes` - `*.svg` and `*.html` pinned to `text eol=lf`, with the
  reason.
- `docs/references/development/logs/other-eol-1.md` - this log.

## Generated files regenerated

`out/docs/phase_index.md` by `generate_phase_index.py`. No compiler, generator,
language input or tracked generated file changed.

## Validated

- `git check-attr text eol` reports `text: set`, `eol: lf` for a benchmark
  figure and an `.html` path; the `-text` rule for the BUCHAR text-I/O fixtures
  still governs `fixtures/*.txt`.
- `git ls-files --eol`: all 313 tracked `.svg` and `.html` files are `i/lf`. Of
  the 35 checked out as CRLF in this worktree, `git cat-file --filters` - the
  bytes a checkout writes under the new attributes - gives LF for every one.
- The checkout bytes of `benchmarks/buchar/linear_solve/content/accuracy.svg`
  equal the figure `web_export.py` exported for 0.1.0 from `acd70bb3`, which
  `check_release_current.py` had reported as differing.
- `validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- **Existing worktrees keep their CRLF copies.** Each one needs its `.svg` and
  `.html` files checked out again before the two gates pass there; the
  attribute alone changes nothing on disk.
- **The release gates were not re-run end to end** on a re-checked-out tree;
  the evidence is the filtered checkout bytes above.
- **Other extensions are not covered.** A text file outside the explicit rules
  that a tool writes and a gate compares byte for byte would fail the same way;
  none is known.
