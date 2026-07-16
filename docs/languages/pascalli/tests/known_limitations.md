# Pascalli Known Limitations

## Sources of Truth

* `docs/todo.md`
* `docs/done.md`
* `tests/pascalli/sem/*/harness.skip`
* `tests/harness/python/run_sem.py`

## Current Planned Limitations

Pascalli is nearly complete, but `docs/todo.md` still lists L8 nested procedures
and static links as optional future work. That feature would require nested
routine declarations, hidden static-link parameters, and access to enclosing
scope variables through parent frames.

## Skipped Harness Cases

Cases with `harness.skip` are intentionally excluded from the Pascalli semantic
harness. They are used for compile-error or not-yet-supported scenarios that
cannot produce the full sem/BIR/LL/stdout artifact set.

The current skipped cases are:

* `tests/pascalli/sem/uses_cycle_error/`;
* `tests/pascalli/sem/uses_nonscalar_export_error/`.

The other 91 case directories participate in the full semantic dump, BIR, LLVM
IR, and executable-stdout parity comparison.

## Runtime and ABI Decisions

The broader BUCLE runtime ownership decision is still open in `docs/todo.md`:
runtime helpers are currently LLVM-materialized, but there is a planned decision
about whether some runtime should become an external linked library. Do not
change that boundary casually as part of a Pascalli feature.

## Validation Risk

Pascalli has both dynamic and hardcoded paths. Any feature that only changes one
path is incomplete even if one command appears to work.
