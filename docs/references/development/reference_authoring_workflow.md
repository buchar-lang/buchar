<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Reference Authoring Workflow

This document defines how to materialize technical information from the BUCLE
codebase into reference documentation.

The goal is to produce reference pages that are useful at the start of a
development session and accurate enough for human readers to understand the
compiler architecture.

## Authoring Rule

Reference documentation must be code-first.

Do not describe behavior from memory when the codebase has a canonical source
for it. Inspect the source files, trace the execution path, then write the
reference.

Do not copy test totals, highest test numbers, generated inventory, or
AST/pass/hook/opcode counts. Link
[Live Repository Inventory](live_repository_inventory.md) and provide the
canonical query.

## Extraction Method

Use this sequence for each reference page:

1. Identify the canonical source files.
2. Read headers first to find public types and ownership boundaries.
3. Read implementation files to understand behavior and invariants.
4. Trace callers and registration points.
5. Cross-check existing `docs/concepts/`, `docs/howto/`, and current reference
   files.
6. Write the reference with source file links and explicit pipeline position.
7. Run a local Markdown link check after moving or adding links.

## Standard Reference Shape

Most reference pages should use this structure:

```markdown
# Title

## Purpose

## Position in Pipeline

## Source Files

## Core Types

## Execution Flow

## Invariants

## Dynamic vs Hardcoded Parity

## Validation

## Related References
```

Skip sections only when they are genuinely irrelevant.

## Vocabulary Reference Shape

Instruction and opcode references should prefer tables:

```markdown
| Opcode | Args | Effect | Dynamic implementation | Generated implementation |
|---|---|---|---|---|
```

If an instruction exists in multiple definition sites, list all of them.

## Mapping Reference Shape

BIR and LLVM mapping documents should use mapping tables:

```markdown
| BIR concept | LLVM concept | Source file | Notes |
|---|---|---|---|
```

## Source File Sections

Every non-trivial reference should include a `Source Files` section.

Use repo-relative paths:

```markdown
## Source Files

* `include/...`
* `src/...`
* `languages/...`
* `tests/...`
```

## Dynamic and Hardcoded Paths

Whenever documenting semantic analysis, lowering, generation, or compilation
flow, explicitly identify both paths:

* dynamic interpretation path
* hardcoded C++ path

If a field, opcode, pass, or helper must exist in both paths, state that as an
invariant.

## Generated Output Policy

Generated output under `out/generated/` may be inspected to understand current
generated behavior. It is not the canonical source of truth.

If a generated file reveals the required fix or behavior, trace it back to:

* generator code under `src/gen/`
* language source inputs under `languages/<lang>/`
* CLI generation code under `src/tools/bucle/`

Then document the canonical source.

## Validation Notes

Documentation-only changes do not require a compiler rebuild.

For documentation restructuring, validate:

* old links are updated
* new links resolve
* moved files are indexed

Run:

```powershell
python tests/docs/validate_agent_docs.py
git diff --check
```

For documentation that claims concrete compiler behavior, prefer to include the
narrowest command or harness that verifies the claim.
