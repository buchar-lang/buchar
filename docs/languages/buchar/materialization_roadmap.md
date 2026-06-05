# BUCHAR Materialization Roadmap

This page records the development contract for materializing BUCHAR features
from language design into working compiler behavior.

## Source of Truth Order

1. `docs/languages/buchar/language_contract.md` for settled language decisions.
2. `docs/to-do.md` for active implementation phases and risks.
3. `languages/buchar/grammar/`, `ast/buchar_ast.json`, `sem/buchar_sem.json`,
   and `lowering/buchar_lower.json` for current compiler contracts.
4. `tests/buchar/sem/` and `tests/buchar/harness/run_compile.py` for accepted
   executable behavior.

## Feature Materialization Checklist

For each new BUCHAR feature:

* add or update grammar only at canonical grammar files;
* add or update AST nodes in `buchar_ast.json`;
* add semantic rules or BUCHAR hooks for name, type, mutability, dimension, and
  value-category facts;
* classify lowering as generic Tier A/B or BUCHAR Tier C before adding ops;
* update `buchar_lower.json` and handwritten BUCHAR lowering/runtime files as
  needed;
* regenerate and submit generated artifacts;
* validate both dynamic and hardcoded paths through the parity harness.

## Active Caution Areas

Static dense arrays, dynamic arrays, lists, sets, views, symbolic operations,
and extended unit conversion syntax have parsed or planned surfaces that must
not be documented as complete runtime features until semantic and lowering
parity tests exist.
