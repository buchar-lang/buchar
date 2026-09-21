<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Agent Prompt Route Validation

Validate against `agent_session_bootstrap_router.md` with
`python tests/docs/validate_agent_docs.py`. Each route loads the root policy,
the router row, and at most one narrow guide/reference before canonical
evidence.

| Representative prompt | First query/source reached | Validation reached | Irrelevant layers avoided |
|---|---|---|---|
| Add a BUCHAR list operation | `rg` in BUCHAR lowering/tests; lowering JSON and Tier-C op | BUCHAR compile harness | history, PASCALLI docs |
| Fix PASCALLI unit import resolution | semantic query; module-resolution pass and unit cases | PASCALLI sem harness | grammar/generator docs |
| Change BUBAS string-slice grammar | grammar/test query; `.bgsyn` rule and skipped cases | BUBAS frontend then compile | semantic prose |
| Add a generic lowering opcode | core lowering/dynamic/emitter query | affected language parity harnesses | language syntax guides |
| Diagnose a BUCHAR semantic type error | semantic/error-case query; hook/pass and expected error | focused BUCHAR error case | runtime/history |
| Add a post-package semantic bridge | semantic-pipeline query; JSON order, control panel, execution bridge | focused case in both modes | grammar/history |
| Diagnose a cross-unit import defect | modules/providers query; module-resolution pass and compile engine | focused unit case in both modes | unrelated lowering prose |
| Write a BUCHAR dynamic-array reproduction | BUCHAR AI guide then active dynarray case | BUCHAR compile harness | full grammar/status page |
| Update a generated parser scaffold | generator/template query | release build plus affected parser harness | language runtime docs |
| Validate a runtime change | runtime/test query | language-specific parity command | unrelated language docs |
| Update test inventory documentation | documentation query; live inventory commands and harness discovery | docs validator and freshness scan | copied count snapshots |

Startup documents contain no copied volatile counts or test-number ranges.
Live inventory commands query harness trees and canonical JSON. No route reads
the phase logs wholesale or treats `implementation_status.md` as authority.
