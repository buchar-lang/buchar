<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-2 - named ordinal enumeration type

**Commit:** `7ace04de` (2026-08-06)

BUCHAR now accepts named ordinal declarations such as
`type Direction = enum[North, East, South, West];`. Enumerators are unqualified
zero-based constants; aliases preserve nominal identity, independent enums do
not mix, comparisons require one enum type, and arithmetic crosses the explicit
`ord` boundary. `pred`/`succ` preserve the enum type and retain PASCALLI's
unchecked low-level boundary behavior.

The vertical feature covers grammar and generated AST/parser/lexer products,
semantic declaration/type rules, source-positioned diagnostics, enum builtin
validation, constant lowering, hash-set witnesses, module materialization,
generated dynamic/hardcoded packages, user/design contracts, and seven active
compile cases including cross-module behavior and negative semantics.

- **Files changed:** canonical BUCHAR grammar/AST/semantic/lowering inputs;
  BUCHAR semantic hooks, module resolution, identifier lowering, and public hook
  declarations; the generic set-key witness; BUCHAR guide/contract/design docs;
  generated stable BUCHAR products; tests `t574` through `t580`; and the phase
  metadata matcher's cross-part code-collision fix required to close `1-2`.
- **Generated files regenerated:** all 61 indexed BUCHAR products were generated
  and submitted; development/stable equivalence passed. Aggregate diagnostics
  also regenerated PASCALLI and BUBAS idempotently with no resulting diff.
- **Validated:** development and stable release presets configured and built;
  focused enum deep parity passed 8/8; complete compile parity passed BUCHAR
  560/560, PASCALLI 91/91, and BUBAS 15/15; the aggregate diagnostic passed all
  frontend/compile suites; scoped and aggregate regeneration idempotence passed.
  An initial development build invocation timed out and its incremental rerun
  passed. The first post-generation build exposed missing hook declarations;
  those were added and the rebuild passed. The first documentation validation
  correctly reported the phase index stale before closure. The next validation
  exposed a cross-part `1-2` matcher bug; part-qualified matching was corrected,
  metadata/index regeneration then reported no repairs, and final documentation
  validation passed.
- **Remaining risk:** this phase was implemented on `5bc967f9` by explicit
  maintainer direction while `integration` advanced concurrently to `b4340365`.
  The maintainer will resolve that integration merge; test numbering starts at
  `t574` to avoid the known concurrent `t573` addition. The only specification
  deviation is the necessary documentation-matcher repair above; no enum
  implementation risk remains.
