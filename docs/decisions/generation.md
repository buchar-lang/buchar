<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Generator decisions

Resolved decision gates whose answer lives in the generator under `src/gen/`. A
record is appended and never rewritten; only its **Status** changes. How a
record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## Generated and submitted files are written only when their bytes change

### DG-INSTALL-8-B - generation and submission leave an unchanged file untouched

**Governs:** `src/gen/` · `src/tools/bucle/commands/submit_command.cpp` · `src/tools/bucle/commands/gen_command.cpp` · **Phase:** `BUCHAR/INSTALL-8` · **Resolved:** 2026-11-14 · **Status:** in force

A stable build in the integration worktree recompiled 146 objects after a merge
that changed one `.cpp`. Its `.ninja_log` showed every language's AST, parser,
lexer, provider adapter, formatter and cut-CLI sources rebuilt. The cause was
181 submitted sources under `languages/` sharing one timestamp, with no commit
touching them. `bucle submit` copied every indexed file unconditionally, and
two checks run it against the real tree: `test.py idempotence` (gen and submit,
twice per language) and the GR0 submit baseline. Validation therefore left
`git status` clean while every submitted file looked new to ninja, which judges
by timestamp, not content. `bucle gen` did the same to `out/generated/`, and a
manifest's `clean` emptied the lexer and parser roots before writing.

Resolved: **(B1) skip identical files in both submit and the generator.**
`bucle::cli::fsutil::write_file_if_changed` and `copy_file_if_changed` compare
bytes and leave an identical file untouched, timestamp included. Every emitter
under `src/gen/`, the `generated_files.json` index, and `submit` go through
them. `clean` no longer empties a root first. After generation it removes the
files under that root this run did not report, which leaves the same set of
files without rewriting unchanged ones; it relies on the emitters reporting
every path they write, which the index already requires. On Windows the sweep
compares paths ignoring case, because an overwritten file keeps the case it
was first created with. Measured on one stable tree: an old-style submit of
all three languages rebuilt 137 edges, and the idempotence check after the
change rebuilds none beyond the two always-run copy targets.

Rejected: **(B2) submit only.** It fixes the stable tree, but every Dev build
after `bucle gen` would still recompile the whole frontend.

Rejected: **(B3) run the checks that submit in a scratch copy of the tree.** It
costs a tree copy per check and still leaves a manual `submit` rewriting every
file.
