<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-8 - the `test diagnose` does not see Stable-built `bucle.exe`

**Commit:** `04c0b2f6` (2026-08-27)

## Root cause of your reported failure: 

the harness took the first executable from a Dev-first candidate list, so your Stable rebuild was never the thing under test. Eight separate files each carried their own copy of that list.

## Fix: 

one shared tests/harness/bucle_locator.py that all eight now call. Selection order: --build → BUCLE/BUCLE_EXE path → BUCLE_BUILD → the only built tree → refuse. cli.py resolves once and exports BUCLE, which pins every subprocess hop (diagnose → run, idempotence → its checker) to the identical binary rather than letting each re-resolve.

Your routine becomes python tests/harness/test.py diagnose --build stable, or set BUCLE_BUILD=stable once in your shell and leave the three commands untouched.

### Two things I want to flag rather than bury:

I invented a phase code and removed it. I'd written BUCHAR/1-19 into the phase notes before recalling that codes are yours to assign. This work also isn't BUCHAR — it's shared test infrastructure, so it's BUCLE or OTHER. It currently sits on the claude/BUCHAR/1-18B branch with no phase entry of its own; tell me the code and I'll add one.
100 bare harness command lines across 37 live docs now exit 2 as a direct consequence of this change. I did not sweep them — you said stop on doc sweeps — but recorded them as group 2b in docs-update-6.md, since it's the same defect class in overlapping files. CLAUDE.md/AGENTS.md I did update, because leaving the policy file teaching a command that refuses would mislead every future session.

## Files changed

| File | Change | 
|---|---|
|tests/harness/bucle_locator.py | New. The single resolver. --build → BUCLE/BUCLE_EXE path → BUCLE_BUILD → the only built tree → refuse|
|tests/harness/selftest/test_locator.py | New. 9 tests over that contract, against a synthetic tree |
| cli.py | --build {dev,stable} on all four subcommands; resolves once in main() and exports BUCLE |
| process.py, harness_common.py | Own candidate lists deleted; delegate |
| buchar / pascalli / bubas fmt/run_fmt.py | Delegate. These honored no env var at all before, so even BUCLE couldn't reach them |
| check_runtime_fragments.py, check_runtime_ownership.py, harvest_runtime_abi.py | Delegate |
| CLAUDE.md / AGENTS.md | Harness examples carry --build; new paragraph on selection. Byte-identical, 23,788 |
| docs/todo.md, docs-update-6.md | Group 2b: the 100 doc command lines this change invalidates |

- Exporting BUCLE rather than forwarding a flag was deliberate: it pins children to a resolved path, so diagnose's six child runs cannot each re-resolve differently, and it reaches all eight resolvers without editing their call sites.

- Generated files regenerated: none — no canonical input touched.

## Validated

- Full parity, three languages, --build stable: 1052 passed, 0 failed, harness exit 0 measured unpiped (my earlier | tail run reported tail's status, not the harness's).
Same case under each binary: stable compiles, dev gives 'spmv_transpose_into' is not callable — the selection is real, not cosmetic.
- Refusal exits 2 and names both binaries with link times; --build stable/dev, BUCLE_BUILD=stable, and BUCLE=<path> each verified.
- diagnose bubas-frontend --build stable: parent and child printed the same executable.
Selftests 29/29. All eight resolvers exercised: parity suite, idempotence (OK, incl. Dev/Stable equivalence), three fmt harnesses (6/3/4), both runtime audits, ABI harvest (337 symbols, matches baseline).
- git diff --check clean; .py/.md stayed LF under eol=lf (the three CRLF .bat files are natively CRLF and show 2–4 line diffs, not rewrites).
validate_agent_docs.py fails only on the pre-existing DT7 phase-index staleness — the HEAD commit cannot contain its own hash. Not regenerated, to avoid an unrelated dirty file.

## Remaining risk

- No phase entry. This is shared test infrastructure sitting on claude/BUCHAR/1-18B, which is not its phase. I drafted BUCHAR/1-19 into the notes and then removed it — codes are yours to assign, and BUCLE/OTHER is the right part. Give me the code and I'll add the entry.
- 100 bare command lines in 37 live docs now exit 2. Recorded, not swept, per your stop on doc cleanup.
run_language_suite in legacy.py is dead code that still spawns un-pinned subprocesses. Left alone — nothing calls it, and removing it is an unrelated refactor.
Untested: the ROOT/build/Release legacy fallback, reachable only with no preset tree at all.
- I also corrected a memory of mine that asserted the old dev-first behavior — it would have been actively misleading in your next session.
