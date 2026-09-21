<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Offline-complete language AI guides

**Commit:** (pending, 2026-07-16)

Rebuilt all three language AI guides as self-contained syntax references for
cloud agents without repository access. Inventoried grammar rules and lexer
spellings, AST contracts, semantic passes/hooks, lowering node mappings/opcodes,
and the complete harness case inventories; selected distinct active cases for
accepted executable snippets and marked frontend-only surfaces explicitly.

- PASCALLI now covers program/unit forms, all control flow, routine and
  parameter modes, routine values, scalar/enum/subrange/array/record/pointer/set
  types, operators, built-ins, and unit lifecycle syntax.
- BUBAS now covers numbered-line structure, all statements/control transfers,
  DEF FN, numeric/string/array forms, complete numeric/string built-ins, print
  separators, and parser-only string-array/slice boundaries.
- BUCHAR now covers match, functions/function values, grouped and tuple forms,
  aggregate/collection types and operations, dimensions/units/rules/rebase/show,
  modules/lifecycle, built-ins, and every symbolic operator family with its
  non-general-executable status stated.
- Removed all repository paths, discovery commands, harness commands, and local
  workspace instructions from the guides.
- Extended validation to reject repository-dependent guide content and require
  coverage of every lexer keyword/builtin spelling.

**Generated files regenerated:** no.

**Validated:** synchronized documentation validator passed; every lexer
keyword/builtin spelling occurs in its language guide; required guide sections
and one-level subsection depth pass; guides contain no repository commands or
paths; Markdown fences are balanced; `git diff --check` passed.

**Remaining risk:** snippets were distilled from active harness sources and
canonical contracts but were not extracted into standalone files and compiled
individually. Frontend-only BUBAS string slicing, BUCHAR generic array
constructor/view/symbolic forms, and PASCALLI external declarations are labeled
so cloud agents do not mistake parse acceptance for executable support.
