<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-8 - `@log` inside a `derive` body

**Commit:** `fb1776a3` (2026-08-13)

`@log` can now observe a recipe while it is replayed, when its formals and every
preceding intermediate are bound. An in-body log defaults to `when=replay`;
`when=declaration` emits once when the source walk reaches the recipe, and
`when=both` exposes both moments in chronological VM order. Ordinary logs keep
their established declaration-time meaning, and replay-only timings are
diagnosed outside a `derive`.

The implementation keeps `@dimcheck` declaration-time while retaining only the
logs whose timing includes replay. `runDerive` evaluates those logs in the live
substitution frame and memoisation keeps one emission per recipe expansion.
Nested value operators such as `@text(@simplify(intermediate))` are evaluated in
that frame; nested effects are rejected before they can fire. For a replayed
file log, `rewrite` truncates on that source site's first emission to a resolved
path and subsequent emissions append.

## Files changed

- `languages/buchar/sem/src/symbolic_ops.cpp`: declares the validated `when`
  enum parameter.
- `languages/buchar/sem/src/symbolic_pass.cpp`: implements timing, replay-frame
  text evaluation, effect suppression, and per-site/file rewrite tracking.
- `languages/buchar/grammar/modules/buchar_declarations.bgsyn`: updates the
  body-effect ownership comment.
- `tests/buchar/cases/compile/t617_*` through `t619_*`: cover all timing modes,
  the replay default, formals and intermediates, forward-call order, repeated
  file rewrite, invalid ordinary replay, and a nested effect.
- `docs/languages/buchar/language_contract.md` and
  `docs/languages/buchar/overview/language_ai_guide.md`: document the contract;
  the AI guide uses short result-annotated snippets and also removes stale 3-7
  agreement errors from the touched `derive` section.
- `docs/todo.md`, `docs/done.md`, and
  `docs/references/development/phase_index.md`: close and index the phase.

## Generated files regenerated

- Regenerated and submitted all indexed BUCHAR artifacts. The stable tree was
  already byte-equivalent; generation idempotence passed across two cycles.

## Validated

- BUCHAR Dev release configure and build — passed.
- New t617-t619 parity-gated golden updates and focused parity — 3 passed.
- Existing symbolic-log parity — 6 passed; in-body dimcheck parity — 7 passed.
- Full BUCHAR compile parity — **600 passed, 0 failed**.
- BUCHAR generation idempotence and Dev/Stable equivalence — passed.
- The first full-suite command timed out at its 120-second wrapper; the same
  command completed cleanly with a longer allowance. During case construction,
  the first t617 draft also exposed an unrelated int-to-float test expression;
  the fixture was corrected before its golden was accepted.
- The final rebuild first encountered a transient Windows lock while replacing
  `bucle.exe`; no owning process remained, and the immediate retry passed.

## Remaining risk

- `when=both` follows actual VM chronology, so a forward call can emit its replay
  line before the declaration line. This is intentional and covered.
