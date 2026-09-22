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

Each name is a recursive acronym, and each says what the language is for.

* [**BUCHAR**](buchar/readme.md) - *BUCHAR's Universal Computational Hammer for
  Analysis and Research*. The target language: statically typed and compiled,
  for scientific and engineering work. Physical dimensions are part of its type
  system and its symbolic engine runs at compile time.
* [**PASCALLI**](pascalli/readme.md) - *PASCALLI's Academic Study Chassis for an
  Applied Learning-oriented Language Implementation*. A Pascal-shaped language,
  complete and small enough to read end to end. The worked reference for adding
  a language to BUCLE.
* [**BUBAS**](bubas/readme.md) - *BUBAS's Ultrasimple BUCLE Applied Syntax*. A
  ZX Spectrum-flavoured Tiny BASIC, dispatched by a state machine. It exists to
  prove the chassis is not shaped around one model of control flow.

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
