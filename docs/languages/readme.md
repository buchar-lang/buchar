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

## Agent Quickstart

Use these pages at the beginning of a session or after context compaction:

* [Language Agent Session Quickstart](agent_session_quickstart.md)
* [Language Source of Truth Hierarchy](source_of_truth_hierarchy.md)
* [Pascalli vs BUBAS Operational Differences](pascalli_vs_bubas_operational_differences.md)
* [Language Development Workflow](language_development_workflow.md)
* [Language Documentation Audit](documentation_audit.md)

## Relationship to Core References

Language docs describe language policy and language-specific implementation
choices. Core infrastructure docs remain under `docs/references/`.

Start with:

* `docs/references/development/session_bootstrap_reference.md`
* `docs/references/development/common_entry_points.md`
* `docs/references/architecture/source_of_truth_map.md`
* `docs/references/language-integration/`

Then use the language-specific pages for grammar, AST, semantic, lowering,
runtime, and validation details.
