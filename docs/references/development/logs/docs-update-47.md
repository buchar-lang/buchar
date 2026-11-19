<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-47 - Comparative review of the contributor agreements

**Commit:** `1833e70c` (2026-11-19)

**Date:** 2026-11-19

**Kind:** other-maintenance

**Features:** none

Reviewed version 0.2 of the individual and corporate contributor agreements
against primary project policies and published agreements. Produced a sourced
assessment with advantages, weaknesses, prioritised adjustments and proposed
wording. Preserved DG-LICENCE-H's approved contribution regime; neither
agreement was rewritten or brought into force. The unscheduled review phase
was opened and removed from the work queue on completion.

## Files changed

- `docs/legal/cla-review-2026-11.md`: review of Nuitka, Open Shading Language,
  Closure Compiler / Google, Chapel, Apache, Django, JetBrains and LLVM;
  clause-specific findings and proposals for the maintainer and counsel.
- `docs/readme.md`: link to the review beside the two draft agreements.
- `docs/references/development/logs/docs-update-47.md`: phase record.

## Generated files regenerated

`python tests/docs/generate_phase_index.py` regenerated
`out/docs/phase_index.md` and `out/docs/decision_index.md`. No compiler products,
language guides or rendered documentation needed regeneration.

## Validated

- `python tests/docs/validate_agent_docs.py`: passed.
- `git diff --check`: passed.
- Checked the new review and log for trailing whitespace and the review's
  relative file links for existing targets: passed using PowerShell. The first
  ad hoc Python invocation failed with a SyntaxError because native argument
  quoting removed string delimiters; it did not execute the checks. The
  PowerShell rerun completed both checks successfully.
- Verified the worktree was clean on `codex/DOCS/UPDATE-47` and its HEAD matched
  `integration` before edits.
- No release build or compiler harness was run: the change adds a review and
  an index link, with no effect on compiler, build or generated-source inputs.

## Remaining risk

The report is comparative research, not a qualified legal opinion. Proposals
require maintainer decisions and Czech legal review before adoption. Both
agreements remain version 0.2 drafts, not in force. The report identifies
research access limits: Open Shading Language's policy was available but its
linked forms were not retrieved; no Nuitka corporate form was verified.
Live upstream policies can change after the review date. No deviation from
the research-and-recommendation scope.

## Continuation authorised after the review - 2026-11-19

The maintainer confirmed the reconstructed threat model, agreed minimum
identity data and dated signatures, approved compact JetBrains-style forms
with this project's reciprocal safeguards, and requested implementation in
both agreements. This extended the same uncommitted phase before its commit;
the initial research record above describes the earlier review deliverable.
The phase was reopened in the queue for the revision and removed after checks.

### Files changed in the revision

- `docs/legal/cla-individual.md`: version 0.3 with seven compact sections,
  private name/email/GitHub identification, dated countersignature, general or
  specified scope and explicit retrospective coverage. Removed routine
  employer statements for private work; retained actual rights-holder clearance.
- `docs/legal/cla-corporate.md`: version 0.3 with matching common terms,
  organisation identity and signing authority, a smaller roster, delegated
  roster changes and express coverage of identified earlier submissions.
- `docs/legal/cla-privacy.md`: shared draft notice, with distinct individual
  and corporate-personnel bases, private/public records, retention criteria,
  rights and the requirement to settle actual providers and transfers before use.
- `docs/legal/cla-review-notes.md`: separate counsel questions and minimum
  manual administration, including the signing evidence and rights chain.
- `CONTRIBUTING.md`: aligned scope, signing, employer clearance and publication
  explanations; corrected the claim that Apache provides no sublicensing right.
- `docs/decisions/legal.md`: recorded the approved DG-UPDATE-47-A direction
  and trade-offs without rewriting DG-LICENCE-H's historical reasoning.
- `docs/legal/cla-review-2026-11.md`: identified its version 0.2 scope and
  linked the follow-on revision notes, retaining the original assessment.
- `docs/readme.md`: indexed the new privacy and review-note documents beside
  the agreements and comparative review.
- This phase record: appended the authorised revision and validation results.

The grants remain non-exclusive and free of charge, with contributor ownership
retained. The source-release duty covers released Project versions, including
private commercial delivery and public hosted access, with preferred source
and Project-owned build/generation inputs. It follows renamed derivatives,
preserves independent products that merely interoperate, and suspends new
non-OSI sublicensing after an uncured 90-day breach without cancelling valid
recipient licences. Successors assume all obligations; moral rights,
attribution and the bounded patent grant remain. AI review stays in the
contribution policy. No compiler inputs or signing infrastructure changed.

Full document word counts, including instructions and schedules: individual
4,109 to 1,815; corporate 4,196 to 2,085. Counsel questions and the common
privacy notice are separate from the signed licensing terms.

### Generated files regenerated

Regenerated `out/docs/phase_index.md` and `out/docs/decision_index.md` with
`python tests/docs/generate_phase_index.py`. No compiler products or rendered
documentation were required for this documentation-only revision.

### Validated

- `python tests/docs/validate_agent_docs.py`: passed.
- `python tests/docs/decision_routes.py --check`: passed.
- `python tests/docs/check_license_headers.py`: passed for tracked files;
  separately checked the untracked legal documents' SPDX headers.
- `git diff --check`: passed.
- One-off PowerShell inspection: relative file links, trailing whitespace,
  shared CLA clauses after party-name normalisation, and numbered clause
  references all passed. Both forms were also read together for substantive
  consistency against the approved goals.
- Normalised the two rewritten forms to LF after Git reported CRLF conversion
  warnings. A first attempted replacement patch was rejected because it
  combined delete/add operations for the same path; no file was changed by
  that rejected patch. The subsequent writes and all revision checks passed.
- No release build or compiler harness was run: neither build wiring nor
  compiler or generated-language inputs changed.

### Remaining risk

Both forms and the privacy notice remain version 0.3 drafts, not in force.
Qualified Czech counsel must confirm enforceability, signature methods,
mandatory author protections, rights-holder clearance, remedy and succession.
Actual privacy providers, transfer arrangements and retention practices must
be finalised before collection begins. The maintainer approved the drafting
direction; this work does not constitute the qualified legal review. No scope
deviation beyond the maintainer's explicit extension from research to revision.
