<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Repository-wide decisions

Resolved decision gates whose answer lives in any path no other home claims. A
record is appended and never rewritten; only its **Status** changes. How a
record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## The publication tooling is private machinery

**Governs:** `src/scripts/windows/publish/` · **Status:** in force

The public repository is derived from the private one (`DG-IP-J` in
`legal.md`), and the scripts that derive it rewrite history. They are kept
where every other tool is kept, but the copy they produce never contains
them.

### DG-IP-O - where the publication tooling lives, what drives it, and who runs it

**Governs:** `src/scripts/windows/publish/` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: three answers.

**(O1) The tooling lives in `src/scripts/windows/publish/`, tracked in the
private tree and withheld from the public copy by its own filter
specification.** It holds:
- the one-time purge;
- the hash fix-up;
- the M1 sync, with its filter specification, refusals and publication report.

The filter specification is versioned with the history it filters and reviewed
like any other change, so two syncs of the same private `main` agree because
both read the same committed specification. It is withheld because it names
withheld files and holds the commit-message replacement map (`DG-IP-E`).

**The engine is `git-filter-repo`,** pinned in `out/venv-publish`, as Pillow is
pinned in `out/venv-graphics`. It is driven as a library, so the identity map,
the message replacements and the `Private-Commit:` trailer are each one
callback.

**(H-a) The maintainer runs every rewrite**: the private purge, every rehearsal
and every sync. The repository's hook refuses `git filter-repo` to an agent in
any clone, including a throwaway one, and the decision leaves it so. An agent
writes the scripts and one command per rehearsal, and verifies the result
read-only. `DG-IP-G`'s agent dry run therefore means an agent prepares the run
and reads its report; the maintainer starts it.

Rejected: **(O2) publishing the tooling.** It is transparent, but every future
withholding would be announced by name. Rejected: **(O3) keeping it untracked
in `buchar-internal/`.** A sync's determinism would then rest on an unversioned
file. Rejected: **a hand-written `fast-export`/`fast-import` pipeline**, which
is more code to own for the same result. Rejected: **(H-b) a hook exception for
rehearsal clones.** It would let an agent rehearse unattended, but at the price
of changing safety configuration for a handful of commands.
