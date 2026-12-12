<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-38 - the `char` type

**Commit:** `fade88fe` (2026-09-18)

BUCHAR/1-37 typed `s[i]` as `int` and said so in as many words: "it now reads
one byte as `int`, the value `for c in s` yields". That was a placeholder for a
type that did not exist, so a program that read a string read numbers. `char`
now exists, end to end and left to right: a literal, a type keyword, the element
type of string iteration and of `s[i]`, an ordinal with `ord`/`chr`/`str`/`pred`
/`succ`, a set of operator rows, a scalar leaf in every aggregate, a hash key, a
parameter, a return value, a `match` selector, and a one-byte `.bud` element.

All seven gates, DG-1-38-A through DG-1-38-G, were resolved by the maintainer as
recommended. The reasoning is in `design_visions_and_plans.md`.

**Most of the work was already in the tree, and the phase is mostly BUCHAR's.**
`TypeKind::Char` is a core kind with its name mapping, its `ordinal` category,
its `domainOf`, its BIR mapping, `BuiltinKind::Ord`/`::Chr` with identity
lowering, the `write_char_i64` glyph writer and the `kBudChar` element code all
in place, exercised by PASCALLI. **No runtime symbol was added** - the ABI
checker reports the same 498 described symbols against the same baseline.
Printing reuses `write_char_i64`; concatenation and `str(c)` reuse
`bucle_string_view_concat` over a one-byte stack view, so there is no kernel, no
`*_abi.json` record and no `provides` claim anywhere in this phase.

**The character literal cost a new terminal, and that was the expensive gate.**
`'…'` and `"…"` both lexed to `TK_STRING`, so `'single'` was a working string
literal - a second spelling with, measurably, no users: all 25 apostrophes in
`tests/buchar`, `examples/buchar` and the stdlib sit inside double-quoted
strings. Reclaiming it added `bucle::lex::TK_CHARLIT`, a `TokenKind::CharLiteral`
and the `&` grammar placeholder beside `$`, `#` and `@`. `'char'` in
`<type_expr>` then shifted every terminal after it by one (`TK_CHAR = 2024`,
`TK_STRING` 2025 → 2026), which DG-1-37-A had declined a terminal to avoid.
Measured cost: eleven `id=NNNN` golden lines each moving by exactly one, and
three `Expected one of { … }` lines each gaining `'char'` and nothing else. Both
were audited line by line, mechanically, rather than reflowed in bulk.

**`TK_CHAR_PLACEHOLDER` is appended to its enum, not filed beside its siblings.**
A generated parser table stores these ids as raw numbers - 1003 for `#`, 1005
for `@` - so inserting a value mid-enum would silently renumber every id after
it in three languages' committed parser products. The comment on the enum says
so, because the placement otherwise looks like an oversight.

**Three parallel copies of one table had to learn the new id.** The generated
parser carries its own `describeExpected`, `idsEquivalent` and `termMatches` in
`scaffold_methods.tpl`, and the dynamic path carries `map_builtin_token` three
times over, in `compile_engine`, `lex_engine` and `parse_engine`. That last one
**skips** an id it does not recognise rather than refusing it, so dynamic mode
simply had no character literal and parity failed in the lexer, at the first
source line that used one, where nothing points at the table. The comment added
there names that.

**`for c in s` changes what a shipped program prints.** `t354_foreach_indexed`
went from `0 65` / `1 90` to `0 A` / `1 Z`. Two cases needed their SOURCE
changed rather than their golden, and both kept their assertion unchanged, which
is the evidence that their meaning survived:

- `t349_foreach_collections` sums a string's bytes; it now writes `ord(x)` and
  still totals 155. Its golden is byte-identical.
- `t1064_string_slice_runtime_bounds` was deliberately written so its golden
  does not depend on the console code page - its own log says so - and printing
  a raw UTF-8 byte as a glyph would have broken that. Its multi-byte reads now
  go through `ord`, so `195 169` and `1 195` are back; its ASCII reads print the
  character, which is code-page-independent below 128.

**The phase found two pre-existing defects on the machinery it touched.**

1. **`set[int8]` answered `contains(1)` with `false` for a set holding 1.** The
   set-key witness loaded every scalar leaf as a full `i64` regardless of its
   declared width, so a one-byte leaf read seven bytes of whatever followed it.
   `set_key_type_supported` claimed narrow integers as supported while
   `collect_key_leaves`' load contradicted that. Both the hash and the equality
   path now read through `impl_load_scalar`, the helper that already knows a
   declared width and already extends by kind, so the two cannot disagree. This
   was not introduced here - it is reproducible before the phase - but `char`
   walks straight into it, so it is fixed rather than worked around.
2. **`impl_scalar_storage_bytes` answered 8 for `K::Char` while
   `impl_bud_scalar_bytes` answered 1 for `kBudChar`** - the same value described
   as eight bytes by one site and one byte by another. Unreachable before this
   phase (BUCHAR had no `char`, PASCALLI has no `.bud`). DG-1-38-C settled it at
   one byte and `t1098_char_bud_roundtrip` keeps the two together.

**A `char` zero-extends, and that is a representation question rather than a
signedness one.** `isUnsignedIntKind` answers the widening question for the
integer family; `Char` is not in that family and is not "unsigned" in any
language's type system, but its stored byte is a value in 0..255. Sign-extending
`0xE9` would have made an ordinary byte of a UTF-8 sequence compare as negative
and `ord(c)` answer -23. `impl_narrow_zero_extends` states the rule separately
for that reason.

**PASCALLI's `char` is untouched, by construction rather than by care.** The
width is stated on BUCHAR's own char type; `ensureBuiltinType` consults the
name-to-width table only for the integer family, so PASCALLI's keeps the 64-bit
default. Its `char_chr_ord` and `set_char` cases are the control, and both pass.

**`variant` does not accept a `char`.** Its alternative list is closed and chosen
in C++ (BUCHAR/1-36) with a stated payload width, so adding to it is its own
decision with its own questions - whether `is char` and `as char` work, how a
boxed char prints. It was left out deliberately rather than half-answered.

## Files changed

**Core lexer, syntax and parser (the character-literal terminal):**

- `include/bucle/compiler/frontend/lexer/lexer_kernel.hpp` - `TK_CHARLIT = 15`,
  `TokenKind::CharLiteral`.
- `src/compiler/frontend/lexer/lexer_engine.cpp` - the delimiter's token kind.
- `src/compiler/frontend/lexer/token_print.cpp`,
  `src/compiler/frontend/ast/ast_node_print.cpp` - its printed name.
- `include/bucle/compiler/frontend/syntax/syntax_specs.hpp`,
  `src/compiler/frontend/syntax/syntax_specs.cpp` - `TK_CHAR_PLACEHOLDER` and
  its `&` spelling.
- `src/compiler/frontend/syntax/predict_dispatch.cpp` - placeholder mapping and
  the `<char>` spelling in FIRST-set diagnostics.
- `src/compiler/frontend/syntax/syntax_parser.cpp`,
  `src/compiler/frontend/parser/code_parser.cpp` - naming, equivalence, and the
  BGSYN factor and expected-set lists.
- `include/bucle/compiler/frontend/ast/ast_assembler_ir.hpp`,
  `ast_assembler_exec.hpp`, `src/compiler/frontend/ast/ast_assembler_compiler.cpp`,
  `ast_assembler_exec.cpp` - `ValueKind::PlaceholderAmp` and its resolver.
- `src/gen/templates/parser/scaffold_methods.tpl` - the generated parser's own
  three copies, and the `ampResolver` wiring.
- `src/gen/emit_parser_rules.cpp`, `src/gen/emit_lexer_spec.cpp` - the new
  ValueKind name and `TK_CHARLIT` as a known builtin id.
- `src/cli/cmd/compile_engine.cpp`, `lex_engine.cpp`, `parse_engine.cpp` -
  `map_builtin_token` learns `TK_CHARLIT` (the dynamic-mode parity fix).

**Core semantics and lowering:**

- `src/compiler/lowering/ops/lower_ops.cpp`:
  - `impl_is_width_carrying_kind` and `impl_narrow_zero_extends`, admitting
    `Char` to the BUCHAR/1-13 narrow-integer machinery;
  - `impl_emit_const_char` (Tier A) and its `escapes` policy;
  - `make_char_view`, the `string + char` concat arm, and the `str(c)` arm;
  - the `PrintCharNoEol` arm of `Bk::Print` (Tier B);
  - the `Char` resolved-type arm of `impl_emit_const_cstr`;
  - `set_key_type_supported`, `collect_key_leaves`, and the width-aware
    `leafHash`/`leafEq` loads.
- `include/bucle/compiler/lowering/ops/lower_ops.hpp` - the new declaration.
- `src/compiler/dyn-lower/validator.cpp`, `src/compiler/dyn-lower/interpreter.cpp`,
  `src/gen/emit_lower_package.cpp` - `emit_const_char` at all three P3 sites.

**Core formatter:**

- `include/bucle/fmt/fmt_opcode.hpp`, `src/fmt/fmt_opcode.cpp`,
  `src/fmt/fmt_package.cpp`, `src/fmt/fmt_validator.cpp`,
  `include/bucle/fmt/fmt_package.hpp` - the `emit_char` opcode and the
  package-level `charDelimiter`, with the validator refusing `emit_char` when
  the package names no delimiter.
- `src/gen/emit_fmt_package.cpp` - its code generation, mirroring `emit_string`'s
  `_escaped` tracking so an already-escaped payload round-trips unchanged.

**BUCHAR canonical input:**

- `languages/buchar/manifest.json` - `'` becomes a `TK_CHARLIT` delimiter.
- `languages/buchar/grammar/modules/buchar_types.bgsyn` - the `'char'` type.
- `languages/buchar/grammar/modules/buchar_expressions.bgsyn` - the `&` primary.
- `languages/buchar/ast/buchar_ast.json` - `CharLiteralASTNode { text }`.
- `languages/buchar/fmt/buchar_fmt.json` - its print rule, `charDelimiter`, and
  the removal of `alternateStringDelimiter` (which would now have formatted a
  string as a character literal).
- `languages/buchar/sem/buchar_sem.json` - `"char"` in `builtinTypes`, `chr`
  and its return type, the `char_literal_resolve` rule, the `chr` validation
  step, and eight `binaryOperatorTyping` rows.
- `languages/buchar/lowering/buchar_lower.json` - the `CharLiteralASTNode`
  lowering and the `PrintCharNoEol` runtime name.
- `languages/buchar/sem/src/json_hooks.cpp` and its header:
  - `buchar_char_type` (the width), `buchar_char_literal_byte`,
    `hook_buchar_resolve_char_literal`, `hook_buchar_validate_chr_builtin`;
  - `char` folded into `buchar_check_narrow_int_literal`, which is what gives
    the one-character-string rule all 21 expected-type positions at once;
  - `buchar_iterable_element_type` and the subscript arm answering `char`;
  - `ord`/`pred`/`succ` accepting a char without loosening the enum rule;
  - `Char` in `buchar_hash_key_unsupported_reason`.

**Tests:**

- New: `t1093_char_basics`, `t1094_char_string_surface`, `t1095_char_leaf`,
  `t1096_char_surface_errors`, `t1097_char_string_not_writable`,
  `t1098_char_bud_roundtrip`, `guide_ai_193` (compile), `ai_193` (frontend).
- Source changed, assertion preserved: `t349_foreach_collections`,
  `t1064_string_slice_runtime_bounds`, `tests/buchar/cases/frontend/guide/ai_112`.
- Golden moved by the renumbering only: `guide_ai_130`, `guide_ai_130_rejected_2`,
  `guide_ai_130_rejected_3`, `guide_ai_131`, `guide_ai_142`,
  `guide_diag_precedence_bad`, `t195`, `t196`, `t214`, `t219`, `t220`, `t221`,
  `t592`.
- Golden moved by meaning: `t354_foreach_indexed`, `t1066`, `t1064`, `t362`
  (gains the `char + int` refusal), `t579` (the widened `ord` message).

**Documentation:**

- `docs/languages/buchar/language_contract.md` - the `char` row in §4 and a new
  *Characters* section.
- `docs/languages/buchar/authoring/language_ai_guide_master.md` - a *Character*
  section and the corrected slicing prose; regenerated with
  `render_snippet_docs.py` (LA7).
- `docs/languages/buchar/grammar/grammar_reference.md` - the literal form.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-38-A..G.
- `docs/todo.md` - the phase entry removed.

## Generated files regenerated

- `bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build,
  and again after each canonical/emitter change.
- `bucle submit --language buchar --what all`: 66 indexed records, twice - the
  second time because the BUCHAR formatter compiles from the submitted tree
  with no Dev selector, so a generator change does not reach it until submit.
- `render_snippet_docs.py` regenerated the AI guide and the three user guides.
- `out/docs/phase_index.md` regenerated.

## Validated

- **Builds:** Dev and Stable preset builds pass with no warnings or errors, both
  rebuilt after the final submit.
- **BUCHAR compile, Dev parity:** 1168 passed, 0 failed.
- **BUCHAR compile, Stable hardcoded:** 1168 passed, 0 failed.
- **BUCHAR frontend, Dev parity:** 187 passed, 0 failed.
- **PASCALLI** compile parity 109, frontend parity 36. **BUBAS** compile parity
  19, frontend parity 16. All 0 failed.
- **Examples:** `check_examples.py` - all 51 compiled and ran.
- **Idempotence:** `test.py idempotence --language buchar --build dev` - OK, 66
  indexed files match the stable tree.
- **Runtime checks:** `check_vocabulary_agreement.py`,
  `check_runtime_fragments.py`, `check_runtime_ownership.py`, and
  `check_runtime_abi.py` (498 described against the 496-symbol baseline, the
  same numbers as before the phase) all pass. No baseline change: the phase adds
  no runtime symbol.
- **Goldens:** every new case taken through the parity-enforcing `update`. Every
  moved golden audited: the eleven `id=` lines each differ by exactly one, and
  the three predict-set lines are byte-identical once `, 'char'` is removed -
  checked by script, not by eye.
- **Formatter:** `bucle fmt` round-trips `t1093` to a program that reformats to
  itself and runs to identical output, escapes included.
- **Guide snippets:** `ai_193` and `guide_ai_193` run verbatim; every trailing
  comment matches, and each of the four named compile-error regions owns a
  source-located diagnostic in its golden.
- **Probes, run directly:** `set[int8]` before and after the witness fix; a
  `.bud` round trip of `array[char, 4]` and of a record carrying a char;
  `variant[char, int]` (refused, as recorded).

## Remaining risk

- **DG-1-38-F changes the language.** Any BUCHAR source outside this repository
  that iterates a string and prints or accumulates the element changes meaning.
  Nothing in-tree did except the three cases named above; `examples/` and the
  stdlib were searched and neither iterates a string nor subscripts one.
- **The two hash-key allowlists remain mirrors enforced by nothing.**
  `buchar_hash_key_unsupported_reason` and `set_key_type_supported` must name the
  same kinds; admitting one without the other emits no witness and the set is
  built around a null function pointer - a segfault, not a diagnostic. This phase
  hit exactly that and the comments on both now say so, but no check exists.
- **`map_builtin_token` still skips an unknown id silently**, in three places. A
  future delimiter will fail the same way, in the lexer, with nothing pointing at
  the table. Only a comment guards it.
- **Narrow-width set keys are now correct but thinly covered.** The `set[int8]`
  fix is exercised by `t1095`'s `set[char]` and by a manual probe; no case in the
  suite pins `set[int8]` itself.
- **Case numbers** `t1093`-`t1098` and guide case 193 were taken as the next free
  ones; the specification reserves numbering to the maintainer.
- **`energy.buex` and `force.buex` show as modified with no content change.** A
  symbolic `@log[rewrite]` case writes them into the repository root during a
  test run and left LF endings where the index has CRLF. Verified byte-identical
  after normalisation. They were clean at session start, this phase did not
  author them, and `git checkout` is maintainer-owned, so they are left as they
  are.
- **`variant` gained no `char` alternative**, and `textwriter`/`textreader` still
  refuse one - the latter is DG-1-18G-D, which this phase deliberately did not
  pre-empt.
