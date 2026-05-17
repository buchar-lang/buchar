# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Planned

---

### Semantic generation

* Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

---

### Generator: `bucle gen init` — generate canonical language scaffold files

**Background:** The `bucle submit --what all --clean` command erases entire subdirectories
of a language tree before copying generated artifacts back. This works correctly for the
directories that are fully generated (`ast`, `lexer`, `parser`, `sem`). However, a language
tree also contains **canonical source files** that are never generated — files that are
hand-authored once and maintained manually:

* `languages/<lang>/lowering/src/context.cpp`, `bir_lowerer.cpp`, `lower_hooks.cpp`,
  `dynamic_lowerer.cpp` and their headers
* `languages/<lang>/interface/` — provider adapter headers and lowering entrypoint
* `languages/<lang>/tools/` — per-language CLI (`main.cpp`, commands, registry)
* `languages/<lang>/includes/` — standard library wrappers (e.g. `io.pas`)
* `languages/<lang>/grammar/` — grammar source files (`.bgsyn`)
* `languages/<lang>/manifest.json`, `readme.md`

When `--clean` is used, these files are silently deleted and are not restored by submit
because they are not part of the generated output. The only recovery path is `git restore`.

**Goal:** Introduce a `bucle gen init` subcommand (or equivalent `--what init` mode) that
generates all of the above scaffold files from templates driven by `manifest.json`. This
would make `--clean` safe to use unconditionally: every file in a language tree would be
either (a) produced by `gen` or (b) produced by `gen init`. The manifest would need to
capture enough metadata (language namespace, CLI name, lowering entry points, runtime hook
list) to drive the templates. Generator emitter templates in `src/gen/templates/` are the
natural home for the scaffold text.

---

### Pascalli language completeness

Roadmap phases L1–L8 in dependency order.
Each phase touches the same four layers: grammar → AST → semantic passes → lowering.

---

#### L1 — Immediate gaps

Small, independent items; no new type infrastructure required.

* **String operations: `Delete`, `Insert`** — in-place mutation of `i8*` strings
  requires writable string buffers and length tracking. Deferred until the string
  representation is clarified (currently static buffers / bare `i8*`).
* **Runtime ownership decision** — decide whether the runtime stays
  LLVM-materialized (current) or is externalized as a separately built library.

---

#### L3 — Pointer types *(complete — see `done.md`)*

---

#### L4 — Enumeration types + ordinal integer subtypes + char *(complete — see `done.md`)*

---

#### L5 — Subrange types *(complete — see `done.md`)*

---

#### L6 — Procedure variables and forward declarations *(complete — see `done.md`)*

---

#### L7 — Set types

Unified-pointer representation chosen: all sets are `[W x i64]*` regardless of
element count, where `W = ceil((high - low + 1) / 64)`. This avoids a bifurcated
code path; LLVM collapses the W=1 case during optimization. Depends on L4 (enum
ordinals) and L5 (subrange bounds).

Phases:

* **E7-0 — Type system infrastructure** *(complete — see `done.md`)*

* **E7-1 — Grammar + AST**
  New grammar rule: `set of <type>` type specification → `SetTypeSpecASTNode` with
  ELEMENT_TYPE child. New grammar rule: set literal `[<element-list>]` → `SetLiteralASTNode`
  with ELEMENTS sequence child; each element is either a single expression or a
  range `<expr>..<expr>`. The `in` operator extends the existing binary operator
  grammar (keyword already reserved; needs routing to `BinaryOperatorASTNode`).
  Regenerate: grammar → AST → sem/lowering JSON stubs.

* **E7-2 — Semantic passes**
  `resolve_types` additions:
  — `SetTypeSpecASTNode`: resolve ELEMENT_TYPE, read bounds from it (for Enum: 0..N-1;
    for Subrange: low..high; for Char: 0..255), call `ensureSetType`.
  — `SetLiteralASTNode`: type is the enclosing set type (propagated from declaration
    context or inferred from elements); each element/range validates against the base type.
  — `in` operator entry in `binaryOperatorTyping` table: LHS = base type, RHS = set
    type → result type `boolean`.
  — Set arithmetic operators (`+`, `*`, `-`) in `binaryOperatorTyping`: both operands
    set of same base type → result type same set type.

* **E7-3 — Lowering**
  `ensure_slot` for `TypeKind::Set` variables: emit `alloca_array(typeI64(), W)` where
  `W` is computed from the sem type bounds. All other layers see a pointer (consistent
  with the existing array slot pattern).
  `impl_lower_set_literal`: zero the W words; for each element or range, compute offset,
  word index, bit index, and emit a load-or-store sequence. Inline for ≤ ~16 elements;
  runtime helper (`pascal_set_fill_range`) for range elements.
  `impl_lower_set_in`: compute offset = x - low; wordIdx = offset >> 6; bitIdx = offset
  & 63; load word; lshr + and → i1 result.
  `impl_lower_set_op` (union `+`, intersection `*`, difference `-`): loop over W words;
  emit `or`, `and`, or `and + xor(-1)` per word into the result alloca.
  `impl_lower_assign` extension: Set-typed LHS → word-by-word copy (or `memcpy` for W
  large enough that LLVM will convert anyway).

* **E7-4 — Runtime helper**
  `pascal_set_fill_range(i64* words, i64 lo, i64 hi, i64 base_low)`: sets bits for all
  ordinals lo..hi in the word array. Used by `impl_lower_set_literal` for range elements.
  Materialized in the LLVM runtime module (same mechanism as `pascal_strlen` etc.).

* **E7-5 — Golden tests**
  Three cases:
  — `set_membership_basic` — `set of 1..8` (W=1); assign literal, test `in`.
  — `set_operations` — union, intersection, difference on `set of 1..16` (W=1).
  — `set_char` — `set of char` (W=4); assign a range literal, test membership.
  Bootstrap via `update_golden_sem.py --write-missing`. `run_sem.py` → OK.

---

#### L8 — Nested procedures and static links (optional, last)

Hardest phase; conflicts with the performance goal due to added indirection.
Implement only if real use cases require it.

* Nested procedure declarations inside a procedure body.
* Static link (parent frame pointer) passed as hidden first argument.
* Access to enclosing scope variables through the static link.
* Changes calling convention; requires the scope chain to carry frame addresses.

---

### BUCHAR preparation

* Keep BUCLE architecture changes open for BUCHAR reuse.
* Identify which Pascalli semantic/lowering helpers are genuinely language-agnostic
  and can be promoted to shared BUCLE infrastructure.
* Design a clearer long-term runtime ABI naming and ownership strategy.

---

## Notes

* PASCALLI remains the active proving ground; work done here should prepare
  reusable infrastructure for BUCHAR.
* Final fixes must remain in canonical sources, not only in generated outputs.
* The `run_sem.py` harness is the gating validation path for any lowering change.
* Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
* Correct sem harness: `python tests/harness/python/run_sem.py`
* Correct test cases root: `tests/pascalli/sem/`
* Open question: `src/cli/` eventual home — stays at `src/cli/` for now; revisit
  if a second tool is added.
