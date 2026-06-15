# Development References

Development references are fast-orientation documents for contributors and
agent sessions.

## References

* [`ini_api.md`](./ini_api.md)
* [`session_bootstrap_reference.md`](./session_bootstrap_reference.md)
* [`reference_authoring_workflow.md`](./reference_authoring_workflow.md)
* [`documentation_materialization_roadmap.md`](./documentation_materialization_roadmap.md)
* [`common_entry_points.md`](./common_entry_points.md)
* [`debugging_pipeline_failures.md`](./debugging_pipeline_failures.md)
* [`regeneration_workflow.md`](./regeneration_workflow.md)
* [`validation_commands.md`](./validation_commands.md)
* [`reading_of_small_floats_from_strings.md`](./reading_of_small_floats_from_strings.md)

## Fast Start

For compiler infrastructure work, start with:

1. [`session_bootstrap_reference.md`](./session_bootstrap_reference.md)
2. [`common_entry_points.md`](./common_entry_points.md)
3. the relevant pipeline reference under `architecture`, `semantics`,
   `lowering`, `bir`, or `llvm`
4. [`validation_commands.md`](./validation_commands.md)

For generated language artifacts, read
[`regeneration_workflow.md`](./regeneration_workflow.md) before changing files
under `out/generated/` or submitting generated outputs into `languages/`.
