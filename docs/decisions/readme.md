<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# The Decision Record

Every architectural decision in this repository was written down before it was
implemented, as a **decision gate**: the question, two to four options with
their trade-offs, a recommendation, and the maintainer's choice. When a gate
is resolved it becomes a **record** here. A record keeps the options that were
rejected, because "why is it not done the other way?" is the question a reader
most often brings.

The record is the reasoning, not the current state. How the compiler works
today is in [`../technology/`](../technology/front_end.md); the principles every
decision answers to are in [Design Principles](../design_principles.md).

## Where a record lives

A record lives in exactly one **home**: a topic file in this folder for a
decision that binds the core, the tools or the project, or a language's own
`decisions.md` for one that binds a single language. The home is computed from
the path where the decision's answer lives, by the routing table in the
[Decision Record Contract](../references/development/decision_record_contract.md).

| Home | Holds decisions about |
| --- | --- |
| [frontend.md](frontend.md) | the lexer, the grammar loader, both parsers, the AST engine |
| [semantics.md](semantics.md) | core semantic analysis and diagnostics |
| [lowering.md](lowering.md) | BIR, the dynamic lowerer, core lowering, link names |
| [backend.md](backend.md) | the LLVM pipeline, the middle end, the JIT |
| [runtime.md](runtime.md) | runtime materialisation and the runtime fragments |
| [generation.md](generation.md) | the generator |
| [formatter.md](formatter.md) | the source formatter |
| [cli.md](cli.md) | the `bucle` driver |
| [bglab.md](bglab.md) | the grammar workbench |
| [harness.md](harness.md) | the test harness and its verdicts |
| [build.md](build.md) | CMake, the toolchain, the program target, reproducibility |
| [release.md](release.md) | the install image, providers, signing |
| [website.md](website.md) | what the website receives from this repository |
| [editors.md](editors.md) | the editor integrations |
| [documentation.md](documentation.md) | the documentation tree and its tooling |
| [legal.md](legal.md) | the licence, notices, marks and contribution regime |
| [process.md](process.md) | the agent policy, work tracking, development contracts |
| [repository.md](repository.md) | anything no other home claims |
| [BUCHAR](../languages/buchar/decisions.md), [PASCALLI](../languages/pascalli/decisions.md), [BUBAS](../languages/bubas/decisions.md) | one language each |

## Reading a record

A record is headed by its gate code, `DG-<phase code>-<letter>`, and its
question answered as a statement. Under the heading:

* **Governs** is the path whose content the decision settles, which is also
  what put the record in this home.
* **Phase** is the phase that resolved the gate, **Resolved** its date.
  Records moved here from the former single design document carry neither line;
  their text names the phase.
* **Status** is `in force`, `superseded by DG-…`, or `withdrawn`.

Then come **Resolved** (the choice and its evidence) and **Rejected** (each
alternative and why it lost).

## Finding a record

By code: regenerate the index and look the code up.

```powershell
python tests/docs/generate_phase_index.py   # writes out/docs/decision_index.md
```

By subject, when no code is known:

```powershell
rg -n -F -- '<term>' docs/decisions docs/languages/buchar/decisions.md docs/languages/pascalli/decisions.md docs/languages/bubas/decisions.md
```

A phase log that cites `docs/visions.md` predates this record. That file was
split into these homes, and the gate code the log names is found through the
index.
