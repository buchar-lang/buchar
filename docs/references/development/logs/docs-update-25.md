<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-25 - language guides and snippets have stable generated ownership

**Commit:** `e9f0be0a` (2026-09-24)

## Summary

BUCHAR's generated guide is now `buchar_ai_guide.md`, authored from
`buchar_ai_guide_master.md`. Live links, policy, documentation tooling, and
validators follow that name while PASCALLI and BUBAS retain
`language_ai_guide.md`. The BUCHAR guide remained byte-identical through the
rename.

All three language guides now use the same ownership model: prose and snippet
placement live in an authoring master, source text and outcomes live in active
harness cases, and `render_snippet_docs.py` produces the overview page. The
renderer derives the source filename, comment marker, and fence language for
BUCHAR, PASCALLI, and BUBAS. Ordered multi-region extraction supports PASCALLI
fragments that show declarations and statements without displaying their
enclosing program scaffolding.

The masters reference descriptive cases in document order. BUCHAR has 260
distinct `aiNNN_<keyword>` guide cases and five `inNNN_<keyword>` comparison
cases. PASCALLI has 48 guide cases: 45 compile-owned and three frontend-only.
BUBAS has 27: 24 compile-owned and three parser-only. The new pipeline exposed
and corrected two stale PASCALLI forms: `case` arms require their separator
before `otherwise`, and multidimensional arrays use nested array types and
chained subscripts. Compile-owned PASCALLI and BUBAS cases live directly under
their language's `cases/compile/` directory; only frontend cases retain the
`frontend/guide/` grouping.

Seven obsolete BUCHAR concept documents were removed because delivered or
dedicated phases own their content. Live references were made self-contained or
redirected to their phase/design authority. `design_visions_and_plans.md`
remains the canonical rationale. `language_contract.md` is now a concise,
present-tense contract of implemented syntax, semantics, runtime behaviour, and
diagnostics, without roadmap or inert surfaces.

## Files changed

- Guide authority: the three overview guides and their masters under
  `docs/languages/{buchar,pascalli,bubas}/authoring/`.
- Harness ownership: 260 BUCHAR AI-guide cases, five BUCHAR comparison cases,
  48 PASCALLI guide cases, and 27 BUBAS guide cases, including outcome markers
  and the three PASCALLI diagnostic goldens.
- Documentation contracts and tooling: `AGENTS.md`, its `CLAUDE.md` mirror,
  the bootstrap and authoring contracts, `render_snippet_docs.py`,
  `validate_agent_docs.py`, and every live inbound guide link.
- Current-state BUCHAR documentation: `language_contract.md`,
  `design_visions_and_plans.md`, `docs/visions.md`, and live runtime, install,
  licensing, and toolchain references that formerly named deleted concepts.
- Removed concepts: associative type, variant type, complex type, I/O
  architecture, direct solvers, deployment/runtime ownership, and licensing.
- Work tracking: this log, the archived phase specification, and removal of the
  open queue entry.

## Generated files regenerated

- All three language overview guides and the three generated BUCHAR user pages
  via `tests/docs/render_snippet_docs.py`.
- Untracked Dev products for BUCHAR, PASCALLI, and BUBAS under
  `out/generated/languages/` before rebuilding the Dev release tree.
- `out/docs/phase_index.md` after phase closure.

## Validated

- `python tests/docs/render_snippet_docs.py` and `--check`: pass.
- `python tests/docs/validate_agent_docs.py`: pass.
- BUCHAR predecessor/new guide comparison: identical SHA-1
  `50f2470fe1f101cd0c005bbf8e0612d7e5ce076b`.
- Directive and source audit: BUCHAR 260 plus five comparison identities,
  PASCALLI 48 consecutive identities, and BUBAS 27 consecutive identities;
  every referenced source exists and carries SPDX tags.
- Relative Markdown file-link scan outside immutable logs: 331 links checked,
  zero missing. One pre-existing bad `docs/todo.md` path was corrected.
- `cmake --build --preset build-llvm-mingw-release-dev`: pass after mandatory
  regeneration of all three languages.
- BUCHAR frontend parity: 194 passed, 0 failed.
- Changed BUCHAR compile cases under parity: 73 passed, 0 failed.
- PASCALLI guide frontend parity: 3 passed, 0 failed; compile parity: 45 passed,
  0 failed.
- BUBAS guide frontend parity: 3 passed, 0 failed; compile parity: 24 passed,
  0 failed.
- `git diff --check`: pass.

Three diagnostic runs failed before their causes were repaired and are recorded
rather than hidden. The first BUCHAR changed-case compile run reported 59
failures because the Dev binary and generated products were stale; regeneration
and rebuild made the same selection pass. The first PASCALLI extraction run had
seven failures: five invalid hidden wrappers and the two stale guide forms named
above; the corrected eight-case rerun and complete 45-case rerun passed. The
repository-wide `check_license_headers.py` reported 276 problems because it
enumerates the Git index and tries to read every unstaged old path after a
rename; it also exposed the pre-existing missing header in
`docs/references/development/logs/pascalli-test-3.md`. Direct audits verified the
phase's renamed and newly extracted sources without staging maintainer-owned
index state.

## Remaining risk

- The maintainer should rerun `python tests/docs/check_license_headers.py` after
  staging the renames. This phase's files carry valid headers, but the unrelated
  `pascalli-test-3.md` omission may continue to fail that repository-wide check.
- Most extracted executable snippets are compile-only cases: parity proves both
  pipelines accept and lower them, while existing behaviour cases retain the
  runtime assertions. The explicit division runtime error remains a runtime
  case, and the displayed compile errors own source-located goldens.
- Git presents moves as delete/add until the maintainer stages them; intentionally
  changed path banners and diagnostic goldens reduce similarity for some cases.
