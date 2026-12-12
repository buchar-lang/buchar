<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-10 - explicit module aliases and collision-free qualified imports

**Commit:** `3e01e9d1` (2026-08-25)

`import module as alias;` now binds a qualified-only namespace, while bare
imports retain their established flat-only behavior. Qualified ordinary values,
functions, indexed exports, symbolic expressions, and derives resolve against
the named module. Any alias overlap with a visible value, parameter, local,
symbolic declaration, imported export, builtin, or another alias is a
source-located compile error rather than a precedence rule.

Exported BUCHAR functions, globals, and lifecycle entry points now carry a
deterministic length-prefixed module identity in their native link names. This
preserves source-level names and diagnostics while allowing two aliased modules
to export the same spelling safely in the linker and JIT.

## Files changed

The vertical feature updates BUCHAR grammar, AST, formatter input, ordinary
semantics, the Symbolic VM, lowering, language documentation, and compile/fmt
tests. The shared formatter gained a generic nonempty-scalar token predicate,
and generic lowering exposes the existing user-call body for a
language-resolved qualified symbol.

## Generated files regenerated

BUCHAR AST, formatter, lexer, parser, and semantic packages were regenerated
from canonical grammar/JSON and submitted. Scoped BUCHAR generation and submit
are idempotent across all 66 indexed files.

## Validated

Both LLVM-MinGW release presets configure and build. BUCHAR formatting passes
all 6 checks; complete BUCHAR compile parity passes 844/844; PASCALLI compile
parity passes 101/101; BUBAS frontend and compile parity pass 15/15 and 17/17.

During focused validation, a redundant alias-collision AST traversal crashed
inside the qualified-derive case. A debugger backtrace isolated it; collision
checking now reads the Symbolic VM's already-built scope tables, and the
controlled debugger rerun plus the complete parity suite exit normally. Adding
the `as` keyword also shifted one generated token ID in an existing parser-error
golden; that golden was parity-verified and regenerated.

## Remaining risk

The link-name mapping intentionally changes the native ABI of exported BUCHAR
module symbols. Previously emitted module objects must be rebuilt; no source
compatibility risk or unvalidated phase requirement remains.
