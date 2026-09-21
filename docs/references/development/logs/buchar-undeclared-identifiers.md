<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/undeclared-identifiers — Report use of undeclared identifiers

**Commit:** (pending, 2026-07-18)

BUCHAR previously accepted an undeclared identifier in value position silently
(`print(zzz)` compiled, lowered to garbage). It is now a source-located SG1
compile error, `unknown identifier 'X'`. This closes the residual hole behind the
foreach scope fix: an out-of-scope loop variable used as a value now reports
cleanly instead of misbehaving.

- New `hook_buchar_check_unknown_identifier`, run as an `IdentifierASTNode` rule
  in the post-resolve `fixup_recursive_call_types` pass (so `resolvedSymbol`,
  `resolvedCall`, `resolvedType`, and the dimension registry are all populated).
- An identifier is reported only when it is a genuine value use that resolved to
  nothing. Exclusions, in order:
  - structural roles: `func_callee` (call callees), `for_name` (foreach decls),
    and the two new roles `arg_name` (constructor/call named-argument keys) and
    `field_name` (record field declarations), marked in the grammar like the
    existing `func_callee`;
  - `resolvedSymbol` (user symbols, incl. declaration identifiers via
    `recordDeclIdentifier`) or `resolvedCall` (call + value builtins);
  - a non-error `resolvedType` (anything the type layer resolved);
  - names in the physical-dimension registry (`dimSystems` / `dimVectors` /
    `dimScales` / `dimPrefixes`) — systems, base/compound dims, derived units,
    prefixes are resolved against that registry, not the scope symbol table.
  Type references are `DimNameASTNode` and member/field accesses are scalars, so
  neither reaches this check.
- Tests: `t367_unknown_identifier_error`; `t366_foreach_index_out_of_scope_error`
  now also reports `unknown identifier 'i'`.

**Generated files regenerated:** yes — grammar roles + sem rule → `bucle gen` +
`submit --what all` (parser + sem `passes.cpp`). `json_hooks.cpp/.hpp` canonical.

**Validated:** dev + stable builds clean; full harness 347/347 OK
(dynamic==hardcoded) — the exclusion set was derived empirically by driving the
whole suite to green, so records, dimensions, units, systems, rules, show,
rebase, tuples, collections, modules, and builtins all pass without false
positives; `main16.bu` and a bare `print(undeclared)` now error cleanly.

**Remaining risk:** the check keys on the value/structural contexts exercised by
the test suite. A construct that introduces a *new* structural identifier context
not covered by any test could yield a false "unknown identifier"; the fix is to
mark that context's identifier with a structural role. The dimension exclusion is
name-based, so a user variable shadowing a registered unit/dim name is not
re-reported (acceptable — such shadowing is already ambiguous).
