<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-31 - queue the website content phases

**Commit:** `99a4a2a1` (2026-10-11)

`buchar-lang`'s `CONTENT/ARCHITECTURE-1` prepared a hand-off naming the pages
`buchar-lang.org` needs from this repository before it launches, against
integration `c6978159`. This phase entered it: six queue entries in a new
*Website content* part section at the end of *Publishing, distribution and
licensing*, their gate rows in *Publishing and licensing decision gates*, and
five specifications under `docs/references/phases/` - `docs-web-3.md` to
`docs-web-7.md`. The hand-off's worktree-plan proposal (its Part C) was not
applied: where the phases go in the package table is the maintainer's
scheduling decision.

## Deviations from the hand-off

- **`DOCS/UPDATE-31` became `DOCS/UPDATE-32`.** The hand-off gave its
  "statements the website will quote agree" phase `UPDATE-31`, the next free
  code at `c6978159`; this import took that code as its own branch. The phase
  carries no specification file, so only its queue entry and gate row name it.
- **The entries are `####` under a `###` part section.** The hand-off wrote
  both at `###`, which would leave *Website content* a queue entry with no
  link rather than the group its prose describes. This matches how
  *Language and compiler development* nests its parts.
- **`UPDATE-32`'s probable gate has a row.** The hand-off's gate rows omitted
  it; the development gate table lists probable gates as `— (probable)` rows,
  and this one follows suit.
- **`docs-web-7.md` names the Emacs build script.** The hand-off said only the
  `.vsix` and the Pulsar package have a build script;
  `src/scripts/windows/editors/emacs/build_package.ps1` has existed since
  `OTHER/EDITORS-2`, so the spec, and its refusal clause, name it as well.

## Validated

- Every repository path the entries and specifications cite exists at this
  tree, and every resolved gate they cite (DG-WEB-1-B, -I, -K, DG-HELP-1-K,
  DG-IP-B, DG-BENCHMARK-3-A) is recorded.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`.

## Remaining risk

The specifications were verified against `c6978159` by their author and only
spot-checked here; their claims about `buchar-lang` (SB1, SB3, SB4,
`SITE/DOCBRAND-1`, `check_wrap.py`) cannot be checked from this repository.
