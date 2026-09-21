<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/LICENCE-4B - the PASCALLI frontend goldens LICENCE-4 missed

**Commit:** `ded9af70` (2026-09-21)

A follow-up to `OTHER/LICENCE-4`, which banners every language source and
regenerated the goldens whose positions that moved - except one suite's. This
phase regenerates those, and records a second failure found beside them that
belongs to neither phase.

## The miss

`OTHER/LICENCE-4` prepended an eight-line banner to 1,675 test case sources,
so every diagnostic position in them moved. It regenerated five suites.
**There are six**: `test.py run <language> <frontend|compile>` over three
languages, and `pascalli frontend` was never regenerated and never run. Its 36
cases kept pre-banner expectations, and 53 goldens - 19 `expected.tokens.txt`
and 17 pairs of `expected.diagnostics.txt` and `expected.loc.txt` - recorded
positions eight lines above the truth.

BUCHAR and BUBAS each have both suites, so "compile for PASCALLI, both for the
others" is a shape that feels complete and is not. `test.py diagnose` is what
enumerates all six, and it is what caught this.

**The shift proof `LICENCE-4` built could not have caught it, and that is the
lesson worth keeping.** It asserted that every golden which *changed* changed
only by the expected line shift - sound, and it did catch real things. But a
golden that should have changed and did not is simply unchanged, and the proof
had nothing to say about the unchanged set. Verifying the shape of the changes
that happened is not the same as verifying that none is absent. The repair is
to predict the set that must change before regenerating - the position-bearing
goldens whose case source was touched - and assert that it equals the set that
did change.

## What was done

The mismatch was established before anything was rewritten: every case source
is its old text plus the same eight-line prefix, and live hardcoded output
matches each existing golden once `+8` is applied to its positions. So this is
a stale expectation, not a compiler regression.

Regeneration then ran through `test.py update pascalli frontend`, which is
parity-gated, so an expectation was accepted only where dynamic and hardcoded
agreed. The suite passes 36/36.

The regenerated files came back with CRLF, because `pathlib.write_text` uses
the platform newline while `.gitattributes` declares `*.txt eol=lf`. They were
normalized back to LF, which is what reduced the change from 89 touched files
to the 53 whose content actually differs. The final diff is 583 insertions and
583 deletions over those 53 files, every one a position and nothing else.

## The regeneration-idempotence failure, which is neither phase's

`test.py diagnose` also reported `Regeneration idempotence | FAIL`, with all
three languages failing identically:

```
:1:1: error: Unable to open syntax file: grammar/pascalli.bgsyn
Failed to parse grammar 'grammar/pascalli.bgsyn': 6
```

**No file in the repository was wrong.** `BUCLE/HARN-13` came in with the
merge of `LICENCE-4` into `integration` and changed two things in one commit:
the three `manifest.json` files now carry manifest-relative input links, and
`resolve_manifest_link` no longer probes the process working directory, with
`gen_command` normalizing every link against the manifest's own directory
before an emitter sees it. The installed binaries were built at 16:03 and
16:24; the merge is timestamped 18:51. Both therefore read the new
manifest-relative link with the old resolver and looked for
`<repo>/grammar/pascalli.bgsyn`, which has never existed.

Rebuilding both release presets from the merged tree fixes it. `gen` then
succeeds for all three languages, idempotence passes both cycles, Dev/Stable
equivalence matches 76, 47 and 66 indexed files, and `gen+submit` leaves the
submitted tree byte-identical - which also confirms the generated products
were correct throughout.

Two things about this are worth carrying forward, because both made it harder
to diagnose than it should have been:

- **The diagnostic names the grammar, and the grammar is fine.** The tell is
  that the path is *relative*: a manifest-relative link being resolved against
  the process CWD. A reader who trusts the message goes looking at `.bgsyn`
  files.
- **Every language suite kept passing.** They exercise the compiler, not the
  generator, so a green `run` is not evidence that the installed binary
  matches the tree. `AGENTS.md` rule 6 warns that `out/generated/` goes stale
  on a fresh branch; the binary going stale after a merge is the same hazard
  one step out, and it is not written down.

## Files changed

- 53 PASCALLI frontend goldens: 19 `expected.tokens.txt`, 17
  `expected.diagnostics.txt`, 17 `expected.loc.txt`.
- `docs/references/development/logs/other-licence-4.md` - the `**Commit:**`
  line only, from `pending` to `a50866f8`, applied by
  `tests/docs/sync_log_metadata.py`. DT5 exempts phase-identity metadata from
  log immutability and requires the tool rather than a hand edit; the
  narrative is untouched.

No source, grammar, generator, harness or generated compiler product changed.

## Generated files regenerated

None as a product of this phase. `bucle gen` and `bucle submit` were run for
all three languages while diagnosing the idempotence failure above, and left
the submitted tree byte-identical. `out/docs/phase_index.md` was regenerated.

## Validated

Both presets were rebuilt from the merged tree first, because the installed
ones predated it.

- `pascalli frontend --strategy parity` - **36 passed, 0 failed**, on Dev and
  on Stable.
- `pascalli compile --strategy parity` - 109 passed, 0 failed.
- `buchar compile --strategy parity` - 1175 passed, 0 failed.
- `buchar frontend --strategy parity` - 190 passed, 0 failed.
- `bubas frontend --strategy parity` - 16 passed, 0 failed.
- `bubas compile --strategy parity` - 19 passed, 0 failed.
- `test.py idempotence --build stable` - both cycles identical, Dev/Stable
  equivalence green.
- `LICENCE-4`'s shift proof, re-run over the regenerated set - 1,035 goldens
  proven shift-only against the pre-banner snapshot, and the single known
  PASCALLI synthetic-`1:1` exception that phase examined. No new exception.
- `git diff --check` clean; all 53 changed files are LF.

## Remaining risk

**The absent-change blind spot is recorded, not closed.** Nothing in the
harness checks that a golden which should have moved did move. The next
corpus-wide positional change can repeat this exactly, and will, unless the
person doing it predicts the affected set first.

**The harness writes CRLF on Windows before normalization.** It is invisible
once `git add` applies `eol=lf`, and it inflates every `git status` after a
regeneration - 778 of the 831 files reported modified here had no content
change at all. A reviewer counting files will be misled.

**Unchanged from `OTHER/LICENCE-4`:** 188 BUCHAR frontend guide cases produce
token and AST output that nothing compares, two PASCALLI `expect_error` cases
assert failure without asserting the message, and the BUCLE VS Code package
icon still differs from the generated artwork, which belongs to L6.
