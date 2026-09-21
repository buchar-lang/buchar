<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-38 - the `char` type

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, gates resolved. DG-1-38-A through DG-1-38-G all answered by the
maintainer as recommended (2026-09-18).** In one line each: the char literal is
`'x'`, with a one-byte string literal also accepted where a char is expected
(A); `char` converts to `int` and `string` only through `ord`, `chr` and `str`
(B); it occupies one byte in storage and 64 bits in flight (C); it takes
equality, the four orderings, and `string + char` / `char + string`, refusing
`char + char` and `string == char` (D); a string stays unwritable through a byte
(E); `for c in s` and `s[i]` both yield `char`, which changes what a shipped
program prints (F); and `char` becomes a reserved word, whose token renumbering
is accepted (G). The reasoning stays below and moves to
`design_visions_and_plans.md` at closure.

Successor to BUCHAR/1-37, which typed `s[i]` as `int` under DG-1-37-E and said
so in as many words: "it now reads one byte as `int`, the value `for c in s`
yields". This phase gives that value a type of its own and carries it through
every position a scalar may occupy.

## What exists today, measured

Probed against `out/build/llvm-mingw-release-dev-win/bin/Release/bucle.exe`:

| Source | Today |
| --- | --- |
| `var c: char = "a";` | `error: unknown dimension or prefix 'char'` - `char` falls through `<type_expr>` to the bare `<dim_expr>` alternative |
| `var t: string = 'single';` | accepted; prints `single`. `'…'` and `"…"` are both `TK_STRING` delimiters |
| `for c at i in s:` over `"AZ"` | prints `0 65` / `1 90` (`t354_foreach_indexed`'s golden) |
| `print(s[0])` | prints `65` |
| `print(chr(65))` | `error: 'chr' is not callable` |
| `s[0] = 65;` | refused (BUCHAR/1-37, SG1) |
| `for ref c in s:` | refused (`t362_foreach_ref_string_error`) |

So `char` is absent from BUCHAR's surface, and every byte of a string is an
`int`.

## What already exists below the surface, and must not be rebuilt

`TypeKind::Char` is a core kind with most of its plumbing in place. The phase is
therefore much smaller than "add a primitive type" sounds, and the work is
concentrated in the BUCHAR tree rather than in core.

| Facility | Where | State |
| --- | --- | --- |
| `TypeKind::Char` | `include/bucle/compiler/sem/type.hpp` | exists |
| `"char"` → `TypeKind::Char` | `src/compiler/sem/helpers.cpp:26` (`builtin_type_kind`) | exists |
| `Char` prints as `Char` in a sem golden | `src/compiler/sem/printer.cpp:94` | exists |
| `Char` ∈ `ordinal` category | `src/compiler/sem/helpers.cpp:105` (`type_matches_name`) | exists |
| `domainOf(Char) == Integer` | `src/compiler/sem/numeric_domain.cpp` | exists |
| `Char` → `i64` in BIR | `src/compiler/lowering/ops/lower_ops.cpp:163` | exists |
| `BuiltinKind::Ord` / `::Chr` | `include/bucle/compiler/sem/builtin.hpp` | exists |
| `ord`/`chr` lowering (identity on i64) | `src/compiler/lowering/ops/lower_ops.cpp:2577-2591` | exists |
| `write_char_i64` glyph writer | `src/compiler/backend/runtime/bucle_abi.json:184` | exists |
| `kBudChar = 0x21` container element code | `src/compiler/lowering/ops/lower_ops.cpp:3815`, `languages/buchar/lowering/src/lower_ops.cpp:3555, 4030` | exists |
| `Char` named in the text-substrate refusal | `buchar_text_elem_ok`, `json_hooks.cpp` | exists; owned by 1-18G |
| PASCALLI `char` end to end | `tests/pascalli/cases/compile/char_chr_ord`, `set_char` | exists, is the prior art |

**A latent disagreement this phase must settle either way.**
`impl_scalar_storage_bytes` answers **8** for `K::Char`, while
`impl_bud_scalar_bytes` answers **1** for `kBudChar` - the same value described
as eight bytes by one site and one byte by another. It is unreachable today
(BUCHAR has no `char`; PASCALLI has no `.bud`), and DG-1-38-C is where it is
resolved rather than carried forward.

## Gates

### DG-1-38-A - how a char literal is spelled

`'x'` and `"x"` are the same token today, and `'single'` is a working string
literal. Every apostrophe in the tree - 25 of them across `tests/buchar`,
`examples/buchar` and `languages/buchar/stdlib` - sits *inside* a double-quoted
string; not one program uses `'…'` as a string literal. So the spelling is free
in practice while being occupied in the grammar.

1. **Reclaim `'…'` as a char literal.** A new `TK_CHARLIT` delimiter; exactly
   one byte between the quotes or a source-located diagnostic (SG1). Pascal, C
   and Ada all read this way, the migration cost measured above is zero, and it
   is the only option that makes `match c: case 'a':`, `c == 'z'` and
   `set[char]` read like the rest of the language.
2. **No literal at all; a one-byte string literal converts contextually.**
   `let c: char = "a";` works, `'a'` stays a string. No lexer change and no
   token renumbering, but a char cannot be written in an expression position
   without an annotation, and `print("a")` and `print(c)` then differ in type
   invisibly at the call site.
3. **A conversion builtin only** - `chr(65)`, and `char("a")` if it is wanted.
   Most explicit, no grammar change beyond the type keyword, and verbose enough
   that character-handling code stops being readable.

**Recommendation: 1**, and keep 2's contextual rule as well - a one-byte string
literal stays acceptable where a `char` is expected, so `let c: char = "a";`
is not an error a reader has to learn about. A multi-byte string literal in that
position is a compile error naming its length.

### DG-1-38-B - does `char` convert implicitly to `int` or `string`

1. **Neither.** `ord(c)` gives the `int`, `chr(n)` gives the `char`, `str(c)`
   gives the one-byte `string`. This is exactly BUCHAR's enum rule - "direct
   arithmetic on enums is invalid; `ord(value)` returns the `int` ordinal" -
   applied to the other ordinal primitive.
2. **`char` widens to `int`** (the C model), so `c + 1` is an `int` and
   `c < 100` compares against a number.
3. **`char` widens to `string`**, so `"x" + c` concatenates.

**Recommendation: 1.** BUCHAR already has an ordinal that refuses arithmetic and
requires `ord`; a second ordinal with the opposite rule is one rule too many.
Option 3's convenience is bought instead by an explicit operator row (DG-1-38-D),
which is visible in the typing table rather than hidden in a conversion.

**`chr` out of range.** Under DG-1-38-C's 8-bit answer, `chr(300)` has no
representable result. It traps with a diagnostic naming the operation, matching
DG-1-37-C's rule for a slice bound and the checked allocation doors. A
compile-time-constant argument out of range is a compile error.

### DG-1-38-C - the storage width of a `char`

1. **One byte in storage, 64 bits in flight.** Reuse the BUCHAR/1-13 narrow
   integer machinery - `impl_is_narrow_int`, `impl_narrow_int_bir_type`,
   `impl_load_scalar`, `impl_scalar_storage_bytes` - by carrying `intWidth = 8`
   on BUCHAR's char type and admitting `Char` to the narrow-int predicate.
   `array[char, 1024]` is then 1024 bytes, a record's char field is one byte,
   and `impl_scalar_storage_bytes` agrees with the `kBudChar` element code the
   container format already assigns.
2. **Eight bytes everywhere**, as PASCALLI's char is today. No core change at
   all, but `array[char, n]` costs `8n`, a char field pads a record by seven
   bytes, and the `.bud` disagreement above stays and has to be special-cased at
   the one site that would now reach it.

**Recommendation: 1.** A char is a byte of a string; storing it as eight is a
representation that contradicts where it comes from, and the machinery that
makes one byte work already exists and is already exercised by `int8`/`uint8`.
PASCALLI is untouched either way: its char is interned through
`ensureBuiltinType`, where `builtin_int_width` is consulted only for the integer
family, so it keeps the 64-bit default. **BUCHAR must therefore state the width
on its own char type rather than mutating core's name table** - the precedent is
`TypeKind::Resource`, where "the language interns its own handle types by name
rather than going through `ensureBuiltinType`, whose name table is core's".

### DG-1-38-D - which operators a `char` admits

`binaryOperatorTyping` in `languages/buchar/sem/buchar_sem.json` is declarative
and `type_matches_name` already falls through to `type->name == name`, so rows
spelled `"char"` need no core change.

Proposed rows, to be confirmed as a set:

| Row | Result | Why |
| --- | --- | --- |
| `char == char`, `char != char` | `bool` | the minimum |
| `char < char`, `<=`, `>`, `>=` | `bool` | byte order; what makes sorting and ranges possible |
| `string + char`, `char + string` | `string` | the readable alternative to `str(c)` everywhere |
| `char + char` | *refused* | ambiguous between concatenation and arithmetic; `str(a) + str(b)` says which |
| `string == char` | *refused* | a length-1 string and a char are different types; `s[0] == c` is the spelling |

**Recommendation: the table as drawn.** The open half is whether
`string + char` earns its place at all given DG-1-38-B option 1 - it is the one
place where a conversion is implied rather than written.

### DG-1-38-E - is a `char` writable through a string

1. **No, unchanged.** `s[i]` stays an rvalue, `s[0] = c` stays refused, and
   `for ref c in s` stays refused. This is BUCHAR/1-37's answer and nothing in
   this phase disturbs it.
2. **Yes**: `s[i] = c` for both string kinds, which needs a write kernel, a
   mutability rule for a shared ARC string, and an answer for what happens when
   two bindings share one payload.

**Recommendation: 1.** Byte mutation is a phase of its own and its hard part is
ARC sharing, not `char`. Keeping the refusal also keeps `t362`'s golden.

### DG-1-38-F - what `for c in s` and `s[i]` yield

1. **Both yield `char`.** This is the request, and it is a **breaking change to
   observable program output**: `t354_foreach_indexed` goes from `0 65` /
   `1 90` to `0 A` / `1 Z`, and every golden that prints a string byte moves
   with it.
2. Both stay `int`, and `char` is reached only by `chr`. The phase then buys a
   type nothing produces.
3. `s[i]` yields `char` and iteration stays `int`, or the reverse - two spellings
   of "one byte of this string" with two types.

**Recommendation: 1**, with the maintainer's explicit yes recorded, because
option 1 is the only one that answers the request and the only one that changes
what a shipped program prints.

### DG-1-38-G - `char` as a reserved word

Token ids are assigned by **first appearance in the flattened grammar**
(`TK_LPAREN = 2000` from the dimensions module, then `<type_expr>`'s keyword run
`TK_BOOL = 2011` … `TK_COMPLEX = 2023`, and the late `TK_RECORD = 2104` from the
declarations module). Inserting `'char'` into `<type_expr>` therefore shifts
every terminal after it by one. DG-1-37-A declined a new terminal for exactly
this reason.

Measured cost: 20 goldens under `tests/buchar` carry an `id=NNNN` line, and the
`Expected one of { … }` list in the `<type_expr>` predict goldens
(`t214_predict_expected_one_of_type` and its siblings) gains `'char'`
regardless of where the alternative sits. No BUCHAR source in the tree uses
`char` as an identifier.

1. **Accept the renumbering** and reflow the goldens through the parity-enforcing
   `test.py update`. `char` is a keyword like every other primitive type.
2. **Do not make it a keyword**: install `char` as a named builtin type resolved
   ahead of the dimension-name lookup, so `<type_expr>`'s bare `<dim_expr>`
   alternative answers it. Zero grammar change, zero renumbering, and `char`
   stays usable as an identifier - but it is then the one primitive type spelled
   differently from the other fifteen, and it never appears in the predict-set
   diagnostic that tells a programmer what a type may be.

**Recommendation: 1.** The renumbering is a one-time mechanical reflow the
harness performs; a primitive type that the "expected one of" list does not
mention is a permanent discoverability hole.

## Work items, once the gates are resolved

Ordered so that each step is buildable and testable on its own. The
recommendations above are assumed; a different answer at a gate changes the
items it governs and nothing else.

**W1 - canonical input.** `'char'` in `<type_expr>`
(`languages/buchar/grammar/modules/buchar_types.bgsyn`); `"char"` in
`builtinTypes` (`languages/buchar/sem/buchar_sem.json`); the `'…'` char-literal
delimiter in `languages/buchar/manifest.json` under
`generator/lexer/spec/delimiters`, with a `CharLiteralASTNode` in
`languages/buchar/ast/buchar_ast.json`, its print rule in
`languages/buchar/fmt/buchar_fmt.json`, and its `<primary_expr>` alternative.
Regenerate; the token header and every parser product move here.

**W2 - the type and its width.** BUCHAR interns its own `char` type with
`intWidth = 8`; `impl_is_narrow_int` admits `Char` below 64 bits;
`impl_scalar_storage_bytes` follows from the predicate and stops disagreeing
with `impl_bud_scalar_bytes`. PASCALLI's char keeps its 64-bit default, which
its existing `char_chr_ord` and `set_char` cases must prove.

**W3 - literals and conversion.** Char-literal typing and its one-byte rule;
the one-byte string-literal initialiser; `ord`, `chr` and `str` rows in
`tables/builtins` and `tables/builtinReturnTypes`, with the argument contract
in a hook beside `hook_buchar_validate_enum_builtin` - which today refuses
everything but an enum and must learn `char` without loosening its enum rule.
`chr`'s range check per DG-1-38-B.

**W4 - operators.** The `binaryOperatorTyping` rows from DG-1-38-D. No core
change and no new lowering op: comparison of two i64-in-flight values is what
the integer arm already emits, and `string + char` reaches the existing
`buchar_string_concat` through a one-byte string.

**W5 - the string surface.** `buchar_iterable_element_type` answers `char`
rather than `int` for `String` and `FixedString`; the String/FixedString arm of
`hook_buchar_resolve_subscript_type` does the same. `locatorTypes` stays `int` -
an index is a number whatever it indexes. Both string kinds keep DG-1-38-E's
refusals verbatim.

**W6 - printing.** A `PrintCharNoEol` key in `buchar_lower.json`'s `builtinFns`,
mapped to core's existing `write_char_i64`, and the arm in core's
`Bk::Print` dispatch that selects it for `TypeKind::Char`. This is Tier B: core
learns the shape of the call, the language supplies the name. PASCALLI is
untouched - it prints through `writeFns`, a different arm, where
`"char": "write_char_i64"` has been wired since before this phase.

**W7 - char as a leaf.** Record field, tuple element, `variant` alternative,
static-array / dynarray / list element, module global, function parameter and
return, `match` selector. Each is a storage-class or allowlist question, not new
logic: `is_global_storable` (`module_resolution_pass.cpp`) and `storage_class`
(`languages/buchar/lowering/src/lower_ops.cpp`) already name `K::Char` - the two
allowlists that must agree, and they do. What is *not* there yet is
`buchar_hash_key_unsupported_reason`, which falls to its default and would
refuse `set[char]` and `assoc[char, T]`; it and the lowering witness's
`set_key_type_supported` are the pair to extend (they are documented as
mirroring each other, so both or neither).

**W8 - `.bud` save and load.** `kBudChar` is already emitted for a `Char`
element and already sized at one byte, so this item is a test rather than an
implementation - unless W2 is decided the other way, in which case the element
code and the storage width must be reconciled explicitly.

**W9 - documentation.** `docs/languages/buchar/language_contract.md` §4 gains a
`char` row and a short section beside *Fixed-capacity strings*;
`docs/languages/buchar/authoring/language_ai_guide_master.md` gains a
snippet-first section and is regenerated with
`python tests/docs/render_snippet_docs.py` (LA7 - never edit the generated
guide); `grammar/grammar_reference.md` gains the literal form; the resolved
gates move to `design_visions_and_plans.md`.

**Out of scope.** `textwriter` / `textreader` carrying a `char` is
**DG-1-18G-D** and stays with BUCHAR/1-18G - that phase owns the quoting rule
this one must not pre-empt. Byte mutation through a string is DG-1-38-E option 2
and is not this phase. Codepoints, UTF-8 decoding and any character class above
one byte are not in the byte-string model BUCHAR has, per DG-1-37's note that
"nothing here introduces a codepoint layer".

## Validation plan

- Dev and Stable preset builds, with `bucle gen` for all three languages before
  the first Dev build (the regeneration rule in the agent policy).
- `python tests/harness/test.py run buchar compile --strategy parity --build dev`
  in full. Partial work runs `--strategy campaign --parity-case <case>`.
- PASCALLI and BUBAS compile parity in full - W2 and W6 touch core, and
  PASCALLI is the language that already has a `char`.
- `python tests/harness/test.py idempotence --language buchar --build dev`.
- The runtime checkers: `check_vocabulary_agreement.py`,
  `check_runtime_fragments.py`, `check_runtime_abi.py`. W6 adds no kernel, so a
  baseline change would itself be a finding.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`.
- New cases from `t1093` upward (the highest in the tree is `t1092`), each taken
  through the parity-enforcing `update`: the literal and its one-byte rule; the
  refused multi-byte literal; `ord`/`chr`/`str` round trips and `chr` out of
  range; the comparison and concatenation rows and the refused ones; iteration
  and `s[i]` over both string kinds, with `at`; `char` in a record, a tuple, a
  static array, a dynarray, a list, a `variant`, a `set`, an `assoc`, a module
  global, a parameter and a return; `match` over a char; a `.bud` round trip.
- The guide snippets run verbatim, with every trailing comment matching.
- Goldens that move because meaning changed, listed explicitly in the phase log
  rather than silently reflowed: `t354_foreach_indexed`, the `id=NNNN` set, and
  the `<type_expr>` predict list.

## Risk

- **DG-1-38-F changes what a shipped program prints.** Any BUCHAR source outside
  this repository that iterates a string and prints the element changes its
  output. Nothing in-tree does so except `t354`, but the language contract is
  what a program depends on.
- **The token renumbering touches goldens this phase has no other reason to
  open.** Twenty files, mechanically regenerated, which is exactly the condition
  under which a real regression hides in a bulk golden update. Each moved
  `id=NNNN` should be checked to differ only in that number.
- **The two hash-key allowlists are documented as mirrors and are enforced by
  nothing.** Extending one and not the other yields either a refused `set[char]`
  or an ill-typed key reaching LLVM (SG1).
- **The narrow-int predicate is consulted from more sites than `char` will be
  tested at.** Admitting `Char` to `impl_is_narrow_int` changes behaviour only
  for a type with `intWidth < 64`, which only BUCHAR's char will have - but
  `-Wswitch` is off in this build, so no compiler enumerates the sites that map
  a type to storage. The PASCALLI suite is the control.
