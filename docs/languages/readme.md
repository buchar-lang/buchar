<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Language Documentation

This area contains language-specific documentation for frontends implemented on
top of BUCLE.

The goal is the same as the core BUCLE references:

* provide a factual overview for human readers
* provide a fast source of truth for AI-assisted development sessions
* reduce broad source scans by pointing directly to canonical language files

## Languages

* [Pascalli](pascalli/readme.md)
* [BUBAS](bubas/readme.md)
* [BUCHAR](buchar/readme.md)

## Agent Quickstart

Use these pages at the beginning of a session or after context compaction:

* [Agent Session Bootstrap Router](../references/development/agent_session_bootstrap_router.md)
* [Language Agent Session Quickstart](agent_session_quickstart.md)
* [Language Source of Truth Hierarchy](source_of_truth_hierarchy.md)
* [Pascalli vs BUBAS Operational Differences](pascalli_vs_bubas_operational_differences.md)
* [Language Development Workflow](language_development_workflow.md)

## Relationship to Core References

Language docs describe language policy and language-specific implementation
choices. Core infrastructure docs remain under `docs/references/`.

Start with one row in the agent session bootstrap router. Use a language AI
guide for syntax experiments, then query canonical source and active harnesses.
