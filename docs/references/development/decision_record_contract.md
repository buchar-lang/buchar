<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Decision Record Contract

This page governs where a decision gate is written when it opens and where it
is recorded when it closes. A resolved gate has exactly one home, and the home
is computed from the gate's governing path by a routing table, never chosen.
Parts of it are enforced by `tests/docs/validate_agent_docs.py`.

Related references:

* `AGENTS.md` / `CLAUDE.md`, section *Decision-gate protocol*
* [Work Tracking Contract](work_tracking_contract.md), DT4
* [Design Principles](../../design_principles.md)

## The three documents

Each answers one question, and none answers another's.

| Document | Question | How it changes |
| --- | --- | --- |
| `docs/design_principles.md` | What does the project hold to, independent of any one decision? | Edited in place, rarely. States no implementation status. |
| a **home**: `docs/decisions/<topic>.md` or `docs/languages/<lang>/decisions.md` | Why is this the way it is: which options, which choice, what was rejected? | Records are appended. Their reasoning is never rewritten (DR6). |
| `out/docs/decision_index.md` | Which gate codes exist, where is each recorded, which are still open? | Generated and untracked. Regenerate it before reading it. |

The current state of the compiler is in none of them. It belongs in
`docs/technology/` and `docs/references/architecture/`, and a standing rule
belongs in the `*_constraints.md` pages. A principle that is stated next to a
status marker goes stale with the status, and that is how `docs/visions.md`
came to contradict itself.

## Rules

**DR1 - One gate, one record, one home.** A resolved gate is recorded once, in
the home its route names. The phase log names the gate code and the outcome
and does not restate the options. An open gate stays with its phase, in
`docs/todo.md` or in the phase specification, because it is still open work.

**DR2 - The route is computed, not chosen.** The home of a record is the row of
the [routing table](#routing-table) whose prefix is the longest one matching
the record's governing path. Every prefix appears once, and the empty prefix
matches every path, so each path has exactly one home. The command below
prints it:

```powershell
python tests/docs/decision_routes.py <governing-path>
```

**DR3 - The governing path is where the answer lives.** It is the one tracked
file or folder that a later change would have to edit to reverse the decision.
The judgement is in naming that path. These rules make it the same judgement
every time:

1. *Where does X live, or who owns X?* The path of the owner the answer chose.
2. *What does X mean, or how does X behave?* The component that implements
   that meaning. Where one exists, prefer the canonical input (grammar, AST,
   semantic or lowering JSON, ABI JSON) to anything generated from it.
3. *A policy that no code carries* (a licence, signing, a process rule). The
   document that states the policy: `LICENSE`, `release_constraints.md`,
   `AGENTS.md`.
4. *An answer spanning several components.* The component that defines the
   rule the others follow: the contract, the schema, the ABI declaration. If
   the answer really places independent obligations in two homes, it is two
   decisions, and each gets its own letter.
5. *Scope follows the answer, not the phase.* A rule shared by more than one
   language lives in core even when one language raised it (LA1). A rule that
   binds one language lives in that language. `BUCHAR/1-42` raised
   `DG-1-42-A`, but the link identity it settled is minted in core lowering, so
   the record is in core.

**DR4 - Route at opening, confirm at resolution.** An open gate is written with
its code, its question, and a provisional **Route**: the home its most likely
answer would take. A gate table in `docs/todo.md` carries a `Route` column for
it. When the gate is resolved, the route is recomputed from the chosen option's
governing path, and the result is final. A gate that asks *where* something
should live can legitimately change home at resolution, because its options sit
at different paths.

**DR5 - A record has one shape.**

```markdown
### DG-<CODE>-<L> - <the question, answered as a statement>

**Governs:** `<path>` · **Phase:** `<PART>/<CODE>` · **Resolved:** <YYYY-MM-DD> · **Status:** in force

Resolved: **(<option>) <the choice>.** <The reasons, and the evidence that
decided them.>

Rejected: **(<option>) <the alternative>**, because <why>. <One paragraph per
rejected option.>
```

`<CODE>` is the code of the phase that resolved the gate, and `<L>` is a
letter. Gates that are parts of one question may share a heading, for example
`DG-WEB-1-K..N`, when every part has the same route. The first path on the
**Governs** line is the route key. Any further paths are context and do not
route.

**DR6 - A record is appended, and only its status changes.** Append a new
record under the home's `##` section that fits its subject, or at the end of
the file, and never at the top. The reasoning of a resolved record is never
rewritten, because its value is that it says what was believed when it was
decided. A later gate that overturns one writes a record of its own, and the
old record's **Status** becomes `superseded by DG-…` or `withdrawn`. The Status
field, and cosmetic repair, are the only edits a resolved record admits. A
governing path that later moves keeps its old spelling, and the record stays in
its home.

**DR7 - A gate code is unique across the whole record.** One heading defines it,
whether in core or in any language. The decision index lists every code with
its home, its phase and its status, and adds the open gates found in
`docs/todo.md` and `docs/references/phases/`.

**DR8 - Splitting a home is a routing-table change.** When a home grows too
large to browse, add a row with a longer prefix and a new home. In the same
change, move every record whose **Governs** path now routes there. A record
with no **Governs** line stays where it is.

**Records that predate this contract.** `DOCS/UPDATE-42` split the former
`docs/visions.md` into the homes below and routed each of its records by DR3
during the move. Each such record carries **Governs** and **Status** but no
**Phase** or **Resolved** line, because its text already names its phase, and
a date reconstructed from history would be a guess. A record that predates the
contract in a language home carries neither line. DR5's metadata check binds
records resolved from 2026-11-10 on, which are those carrying a **Phase** line.
The route check binds every record that carries **Governs**.

## Routing table

The matching is longest-prefix, so the order below is the pipeline order, kept
for reading. A prefix ending in `/` is a folder; any other prefix is one file.

<!-- decision-routes:begin -->

| Prefix | Home |
| --- | --- |
| `languages/buchar/` | `docs/languages/buchar/decisions.md` |
| `docs/languages/buchar/` | `docs/languages/buchar/decisions.md` |
| `tests/buchar/` | `docs/languages/buchar/decisions.md` |
| `examples/buchar/` | `docs/languages/buchar/decisions.md` |
| `benchmarks/` | `docs/languages/buchar/decisions.md` |
| `languages/pascalli/` | `docs/languages/pascalli/decisions.md` |
| `docs/languages/pascalli/` | `docs/languages/pascalli/decisions.md` |
| `tests/pascalli/` | `docs/languages/pascalli/decisions.md` |
| `examples/pascalli/` | `docs/languages/pascalli/decisions.md` |
| `languages/bubas/` | `docs/languages/bubas/decisions.md` |
| `docs/languages/bubas/` | `docs/languages/bubas/decisions.md` |
| `tests/bubas/` | `docs/languages/bubas/decisions.md` |
| `examples/bubas/` | `docs/languages/bubas/decisions.md` |
| `src/compiler/frontend/` | `docs/decisions/frontend.md` |
| `include/bucle/compiler/frontend/` | `docs/decisions/frontend.md` |
| `tests/parser/` | `docs/decisions/frontend.md` |
| `src/compiler/sem/` | `docs/decisions/semantics.md` |
| `include/bucle/compiler/sem/` | `docs/decisions/semantics.md` |
| `src/compiler/bir/` | `docs/decisions/lowering.md` |
| `include/bucle/compiler/bir/` | `docs/decisions/lowering.md` |
| `src/compiler/dyn-lower/` | `docs/decisions/lowering.md` |
| `include/bucle/compiler/dyn-lower/` | `docs/decisions/lowering.md` |
| `src/compiler/lowering/` | `docs/decisions/lowering.md` |
| `include/bucle/compiler/lowering/` | `docs/decisions/lowering.md` |
| `src/compiler/backend/llvm/` | `docs/decisions/backend.md` |
| `include/bucle/compiler/backend/` | `docs/decisions/backend.md` |
| `src/compiler/backend/runtime/` | `docs/decisions/runtime.md` |
| `include/bucle/runtime/` | `docs/decisions/runtime.md` |
| `tests/runtime/` | `docs/decisions/runtime.md` |
| `tests/runtime/check_reproducible_paths.py` | `docs/decisions/build.md` |
| `src/gen/` | `docs/decisions/generation.md` |
| `include/bucle/gen/` | `docs/decisions/generation.md` |
| `src/fmt/` | `docs/decisions/formatter.md` |
| `include/bucle/fmt/` | `docs/decisions/formatter.md` |
| `src/cli/` | `docs/decisions/cli.md` |
| `include/bucle/cli/` | `docs/decisions/cli.md` |
| `src/tools/bucle/` | `docs/decisions/cli.md` |
| `src/tools/bglab/` | `docs/decisions/bglab.md` |
| `docs/bglab/` | `docs/decisions/bglab.md` |
| `tests/bglab/` | `docs/decisions/bglab.md` |
| `tests/bulab/` | `docs/decisions/bglab.md` |
| `examples/bglab/` | `docs/decisions/bglab.md` |
| `tests/harness/` | `docs/decisions/harness.md` |
| `tests/diagnostics/` | `docs/decisions/harness.md` |
| `tests/examples/` | `docs/decisions/harness.md` |
| `CMakeLists.txt` | `docs/decisions/build.md` |
| `CMakePresets.json` | `docs/decisions/build.md` |
| `src/platform/` | `docs/decisions/build.md` |
| `src/scripts/windows/config/` | `docs/decisions/build.md` |
| `third_party/` | `docs/decisions/build.md` |
| `src/scripts/windows/packaging/` | `docs/decisions/release.md` |
| `tests/packaging/` | `docs/decisions/release.md` |
| `providers/` | `docs/decisions/release.md` |
| `tests/providers/` | `docs/decisions/release.md` |
| `graphics/` | `docs/decisions/release.md` |
| `docs/references/development/release_constraints.md` | `docs/decisions/release.md` |
| `src/scripts/windows/packaging/web_export.py` | `docs/decisions/website.md` |
| `editors/` | `docs/decisions/editors.md` |
| `tests/editors/` | `docs/decisions/editors.md` |
| `src/scripts/windows/editors/` | `docs/decisions/editors.md` |
| `docs/` | `docs/decisions/documentation.md` |
| `tests/docs/` | `docs/decisions/documentation.md` |
| `examples/` | `docs/decisions/documentation.md` |
| `LICENSE` | `docs/decisions/legal.md` |
| `LICENSES/` | `docs/decisions/legal.md` |
| `COPYRIGHT` | `docs/decisions/legal.md` |
| `NOTICE` | `docs/decisions/legal.md` |
| `NOTICE-COMPILED-PROGRAM.txt` | `docs/decisions/legal.md` |
| `TRADEMARKS.md` | `docs/decisions/legal.md` |
| `PROVENANCE.md` | `docs/decisions/legal.md` |
| `CONTRIBUTING.md` | `docs/decisions/legal.md` |
| `AI_USAGE.md` | `docs/decisions/legal.md` |
| `docs/legal/` | `docs/decisions/legal.md` |
| `AGENTS.md` | `docs/decisions/process.md` |
| `CLAUDE.md` | `docs/decisions/process.md` |
| `GEMINI.md` | `docs/decisions/process.md` |
| `docs/todo.md` | `docs/decisions/process.md` |
| `docs/references/development/` | `docs/decisions/process.md` |
| `docs/references/phases/` | `docs/decisions/process.md` |
| (empty: any other path) | `docs/decisions/repository.md` |

<!-- decision-routes:end -->

## Working a gate

**Opening.**

1. Name the gate `DG-<CODE>-<L>`, using the phase's code.
2. Write the question and its options in the phase specification, or in the
   `todo.md` gate table when the phase has none.
3. Compute the provisional route (DR4) and write it in the `Route` column.
4. Stop at the gate. `AGENTS.md`, *Decision-gate protocol*, governs what
   happens next.

**Resolving.**

1. Take the governing path from the chosen option (DR3).
2. Compute the home with `decision_routes.py`.
3. Append the record in the DR5 shape (DR6).
4. Remove the gate from the `todo.md` table or the specification. The phase log
   names the code and the outcome only.
5. Regenerate the index, then run the validator.

```powershell
python tests/docs/decision_routes.py <governing-path>
python tests/docs/generate_phase_index.py      # also writes out/docs/decision_index.md
python tests/docs/validate_agent_docs.py
```

**Searching.** Regenerate the index and look the code up there. Use a search
across the homes when no code is known:

```powershell
rg -n -F -- '<term>' docs/decisions docs/languages --glob 'decisions.md' --glob 'docs/decisions/*.md'
```

## What the validator enforces

| Rule | Check |
| --- | --- |
| DR1 | no `### DG-` heading outside a home, `docs/references/phases/`, `docs/references/development/logs/`, or `docs/todo.md` |
| DR2 | every routing-table prefix is unique, every home it names exists, and every file under `docs/decisions/` is a home |
| DR2 | a record with a **Governs** line routes to the file that holds it |
| DR4 | every row of a `todo.md` gate table carries a `Route` that is a home |
| DR5 | a record carrying **Governs** carries **Status**; one carrying **Phase** also carries **Resolved** and **Governs** |
| DR6 | a **Status** of `superseded by DG-…` names a code that a record defines |
| DR7 | no gate code is defined by more than one heading |

Naming the governing path (DR3) and choosing where in a home to append (DR6)
need human judgement and are not machine-checked.
