<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-1 - publication decided, its tooling built, and the tree made ready for a public copy

**Commit:** `69b626f1` (2026-11-18)

**Kind:** other-maintenance

**Features:** none

The phase settled how this repository becomes public, built what derives the
public copy, and brought the tree into the state that copy needs:

- **Decided:** fourteen gates, with three resolved licence records revised and
  four re-read against the repository as it is now.
- **Measured:** the whole history.
- **Built:** the scripts that purge the private history once and publish
  from it afterwards.
- **Corrected:** the tree, so that what will be published says true things.

Everything that writes a ref or a remote - the rehearsal, the purge, the first
publication and the public repository's settings - is the maintainer's. That
work, and the one gate that waits on the rehearsal, move to `OTHER/IP-2`.

## The model

Development stays private. The public repository, `buchar-lang/buchar`, is
re-derived from the private `main` at each publication by one deterministic
filter over the whole history, and a result is pushed only if the previous
public tip is its ancestor (`DG-IP-J`, which supersedes `DG-LICENCE-B` and
keeps its filtered history).

- **Every commit is kept, empty ones included**, so `0.1.N` is the same
  number on both sides.
- **Dates pass through unchanged** (`DG-IP-H`).
- **Every public commit gains a `Private-Commit:` trailer**, through which a
  hash cited in a log finds its public counterpart.
- **The public identity is a project address** (`DG-IP-I`).
- **Only `main` is published** (`DG-IP-F`).

The private repository is purged once of its junk archives, into a fresh
`pavelm75/buchar-dev`. The original stays archived under its own name, which
keeps the name, keeps the only place the old hashes resolve, and refuses any
push from a clone the move missed (`DG-IP-A`, `DG-IP-C`).

What the public copy withholds is `DG-IP-B`'s list:
- the sources of the vendor solver packs, whose binaries the free installer
  still ships;
- open work, meaning `docs/todo.md` and the specifications of unfinished
  phases;
- seven development records, this phase's own specification among them.

Host paths are published as they are, because the filter only ever removes
(`DG-IP-D`). Three commit-message bodies are replaced, and every phase code
stays (`DG-IP-E`). The guard is the sync itself, with a publication report the
maintainer confirms (`DG-IP-G`).

## Decisions

Recorded on 2026-11-18:

| Home | Records |
| --- | --- |
| `docs/decisions/legal.md` | `DG-IP-B` to `-F`, `DG-IP-H` to `-L` |
| `docs/decisions/process.md` | `DG-IP-A`, `DG-IP-G` |
| `docs/decisions/repository.md` | `DG-IP-O` (the tooling: where it lives, the pinned engine, who runs it) |
| `docs/languages/buchar/decisions.md` | `DG-IP-N` (the finite-difference module is independent of the packages that set its goals) |

Changes to resolved records:
- `DG-LICENCE-B` is superseded by `DG-IP-J`.
- `DG-IP-K` revises `DG-LICENCE-A`'s year rider: a year is never bumped. The
  rest of `DG-LICENCE-A` stands, and its condition on publication is met.
- `DG-IP-L` extends `DG-LICENCE-C`'s derivation rule to the runtime fragments.

Re-read and left standing:
- `DG-LICENCE-E`, `-H` and `-I`;
- `DG-SIGN-1-D`, because the download is unchanged and only its host is new.

`DG-IP-M` - which commit a release binary names when the hash it embeds is
private - stays open until the rehearsal shows what each answer costs.

## What the measurement found

A read-only scan of every blob and message in the published scope, `main`
with 1,761 commits and 35,264 unique blobs:

- **No credential shape anywhere.**
- **The maintainer's address appears only in commit identities.**
- **The archives are the only objects over 5 MiB.**
- **Host paths are in ten files at the tip**, five of which the reproducible-
  paths check did not cover because they name the documented toolchain
  location.
- **Two commit messages needed a decision.**
- **The licensing concept is still in the history** after leaving the tree,
  on no earlier list.

The purge changes 1,690 commit hashes. The tree cites them in 593
`**Commit:**` lines and 757 further tokens.

## What was built

The publication tooling lives in `src/scripts/windows/publish/` and is itself
withheld (`DG-IP-O`). `git-filter-repo` is pinned in a virtual environment
under `out/`. The pieces:

- **A one-time purge.** It keeps every commit, and refuses unless the commit
  counts are unchanged and no stripped archive or oversized object survives.
- **A hash fix-up.** It re-points every cited hash after the purge,
  unambiguously and at the same length, including the keys of its own
  message-replacement map.
- **The sync.** It filters a fresh clone, then refuses if any of these holds:
  - a withheld path survives;
  - a commit lacks its trailer;
  - an identity is outside the allowed set;
  - a replacement did not fire;
  - a credential or host path is new;
  - the previous public tip is not an ancestor of the result.

  It writes the publication report, and pushes only after the maintainer types
  the first twelve characters of the new tip.

Nineteen self-tests cover everything but the engine. Two of them read the
history: every withheld entry must name a path the history holds, and every
replacement must apply once to its real commit. The tooling's README carries
the rehearsal as five commands for the maintainer to run.

## What changed in the tree

- **Runtime provenance (`DG-IP-L`).**
  - **The records.** All 36 runtime fragments and the 7 shared fragment headers
    carry a `Derivation:` record.
  - **The check.** `tests/docs/check_stdlib_provenance.py` enforces it,
    reading the fragment list from the `bucle_add_runtime_fragment` calls in
    `CMakeLists.txt`.
  - **The re-audit.** The seven fragments newer than the 2026-09 audit were
    re-read against the obvious public implementations. It found two
    derivations no record had stated, both now recorded as `derived from` with
    their terms, which the maintainer confirmed at the primary sources on
    2026-11-18:
    - `divide_knuth` in `buchar_bigint_rt.c` follows Hacker's Delight's
      `divmnu64`. The book's site, read in its archived copy because the domain
      has since changed hands, permits using its code modified or not, without
      attribution.
    - `calendar_days` in `bucle_time_rt.c` is Howard Hinnant's
      `days_from_civil`, which the paper donates to the public domain.
- **The year rule (`DG-IP-K`).** `tests/docs/check_license_headers.py` accepts
  `2025-2026 Pavel Mokry`, or a single year from 2027 up to the current one.
  `COPYRIGHT` states the rule.
- **The tip corrections.**
  - `COPYRIGHT` no longer says nothing is withheld; it describes the public
    copy.
  - `PROVENANCE.md` says the employment question has been settled.
  - Three BUCHAR documents and one example comment no longer describe a
    Wolfram package as the original of a module.
  - The Emacs mode and the Pulsar package name `buchar-lang/buchar`.
- **The public-repository files.**
  - `CONTRIBUTING.md` describes the mirror model, where a signed agreement goes,
    and that no code is adopted without one.
  - `README.md` explains how the repository is published.
  - `SECURITY.md` and `.github/pull_request_template.md` are new.
- **A queued follow-up.** `BUCLE/TOOLCHAIN-ROOT-1` handles the hardcoded
  toolchain location, which keeps a public reader from configuring.

## Validated

- **Documentation:**
  - `decision_routes.py --check` passes: 321 gate codes in 21 homes.
  - `validate_agent_docs.py` passes, apart from two committed logs of other
    phases whose `**Commit:**` still reads `pending`.
  - `check_doc_closure.py` passes.
  - `check_license_headers.py` passes, with its year-rule controls.
  - `check_reproducible_paths.py --tracked` refuses no tracked file.
- **Provenance:**
  - `check_stdlib_provenance.py` passes: 23 modules and 43 runtime fragments.
  - Its negative controls fail as intended: a missing record, an unlisted
    relation, a source that names nothing, a record outside the leading
    comment, and a missing file.
- **Runtime and compile:**
  - The Dev build succeeds.
  - `check_runtime_fragments.py` passes.
  - 16 BUCHAR compile cases under parity, covering big integers, clocks, the
    digest and the direct solvers, pass, and pass again after the comment-only
    record changes.
  - `check_license_notices.py` passes its 129 checks.
- **Examples, editors and tooling:**
  - The changed example compiles and runs its five configurations.
  - The editor checks pass.
  - The publication tooling passes its nineteen self-tests.

Not run: `git-filter-repo` itself, the purge, the fix-up against a real map,
and a sync. An agent may not run a history rewrite in any clone (`DG-IP-O`),
so they are the maintainer's rehearsal.

## Remaining risk

- **The tooling's calls into `git-filter-repo` were written without being
  executed.** A mismatch shows as an error in the rehearsal, not as a silent
  mistake, because every outcome is verified after the run.
- **The scans find shapes, not meaning.** A sentence that discloses something
  without matching a pattern is found only by reading. The publication report
  of every sync is that reading's prompt.
- **The re-audit compared code with known implementations from knowledge, not
  with fetched copies.** The 29 older fragments rely on the 2026-09 audit and
  a hallmark scan.
- **The addresses `SECURITY.md` and `CONTRIBUTING.md` name do not deliver
  yet.** Their setup is a phase of the website repository, due before the first
  publication.
- **Moved to `OTHER/IP-2`:**
  - the rehearsal;
  - `DG-IP-M`;
  - the purge with its hash fix-up commit;
  - the first publication;
  - the public repository's settings;
  - the agent-policy rule that no clone may name the public repository as a
    remote.
