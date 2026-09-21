<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-12 - dotted module paths

**Commit:** `a9f2cde8` (2026-09-12)

A module is now named by its path: `import physics.units.si_units;` loads
`physics/units/si_units.bu`, which declares `module physics.units.si_units;`,
and `import math.sparse as sp;` keeps 3-10's qualified-only alias. A
single-segment import still names a file beside the importing file. Resolution
is a join, not a search - the path under the importing file's directory, then
under the library root - so 7-4's recursive walk and its `ambiguous module`
diagnostic are gone.

**DG-3-12-A = A-ii.** `UsesDeclarationASTNode.module_name` and
`ModuleDeclarationASTNode.name` are removed. Both nodes carry a `PATH` chain of
`SequenceItemASTNode` over `IdentifierASTNode`, and the header-only
`module_path_text` (`languages/buchar/sem/include/bucle/langs/buchar/sem/module_path.hpp`)
is the only definition of a module's spelling. Its consumers are module
resolution, the direct-import hook, the Symbolic VM's three alias-scope sites,
and lowering's module-program entry. That last one was missing from the spec's
consumer table: it builds the unit's link names, so a missed update would have
emitted link names no importer binds to. The formatter needed no C++, only
`visit_inline_sequence` with a `.` separator in `buchar_fmt.json`.

The spec expected A-ii to turn a missed consumer into a compile error. It does
not: every consumer reads fields by name through the reflective AST API, so a
missed one compiles and reads `""`. That still fails loudly, as `module not
found` or a name mismatch, never as a wrong module. Completeness was verified by
the absence of any source read of `module_name`, not by the compiler.

**Two things the spec did not anticipate, both found before editing.**

- **A path segment is an identifier, so name resolution would bind it.**
  `bind_identifier_uses`, `bind_value_builtin_identifier`, and the
  unknown-identifier check all match every `IdentifierASTNode`. Without an
  exclusion, `import physics.units.si_units;` beside a later `let units = ...`
  becomes a forward reference. Each segment carries the grammar-assigned role
  `module_path`, excluded exactly as `for_name` and `field_name` are: two
  `none` entries in `buchar_sem.json` (so both modes agree) and the two hook
  exclusion sets that share one role list.
- **The declaration node must be CREATEd while the first segment is current.**
  A shared `<module_path>` rule invoked after the keyword seeded the node from
  the lookahead token. That moved the caret of every diagnostic reported against
  an `import` onto `as` (t864, t865, t869 failed on the first full run).
  `PUSHTOKEN`/`POPTOKEN` fixed the column but copied the lexeme, which changed
  the underline length. So each consumer builds the head segment inside its own
  `'import' $` / `'module' $` action, and only the tail loop,
  `<module_path_segment>`, is shared. Positions and underlines are
  byte-identical to before.

**DG-3-12-B, raised at the gate and resolved as refusal.** Unit objects are named
by file name alone (`deriveOutputPath`), so `a.x` and `b.x` would both build
`x.obj`, and so would a module sharing the program's file name. 7-4's rule made
that impossible and this phase removed the rule, so `resolve_module` now refuses
both with a source-located diagnostic naming both spellings, comparing ASCII-folded
file names. Deriving object names from the module path would fix it at the
root. That belongs to the compile engine, and once it exists the rule can be
lifted without breaking any program. Rationale for both gates is in
`docs/languages/buchar/design_visions_and_plans.md` under *Modules and the
standard library*.

**Migration.** 108 edits across 78 `.bu` files: 56 case sources (the spec's
count of 63 did not survive a scan; no case-local module shadows a stdlib name),
the 15 stdlib `module` declarations and their internal imports, 4 provider
probes, and 3 benchmark programs. Also migrated: the stdlib files'
`# Import with:` header comments, the AI guide's `Modules` section and sparse
snippets (LA7), and the reference, contract, overview, grammar, linkage, and
howto pages. `tests/buchar/fmt/declarations.bu` imports a case-local module and
is unchanged. `examples/` carries no import. Writes were byte-for-byte, so CRLF
and LF files kept their endings.

New cases: `t1052` (stdlib bridge path whose own imports are paths), `t1053`
(path beside the program, through an alias), `t1054` (single segment beside the
source), `t1055` (declared/imported path mismatch, quoting both), `t1056` (leaf
missing under an existing directory - `module not found`), `t1057` (a `derive`
exported from a module at a path, replayed through an alias), `t1058`
(same-file-name refusal), and the fmt case `tests/buchar/fmt/modules.bu`.

**Validated.** Dev: BUCHAR compile parity 1041/1041, hardcoded `--deep`
1041/1041, frontend parity 2/2, fmt 8/8 on both CLIs, generation idempotence
with 66 indexed files Dev/Stable-equivalent; PASCALLI 104/104 and 36/36, BUBAS
18/18 and 16/16 parity. Stable: rebuilt without warnings, BUCHAR hardcoded
1041/1041. `check_direct_providers.py --build dev` passes every lane except the
two SuperLU lanes, skipped because no SuperLU adapter is built in this
environment. `linear_solve/run.py` at k=10 records 34 measurements and 0
failures. The first full parity run failed t864/t865/t869, fixed as described
above.

**Remaining risk.** The program-file-name arm of DG-3-12-B is exercised only
manually, because every harness program is `main.bu` and a module `main.bu` in a
case directory would be discovered as a case. The case-folding comparison was
likewise checked by hand (`Shapes.bu` against `shapes.bu`). `lower_ops.cpp` is
the first BUCHAR lowering file to include a sem header; the header is
header-only and depends on the AST kernel alone. Unrelated and pre-existing on
Stable: `print(kilo)` of an imported SI prefix compiles and prints nothing.
