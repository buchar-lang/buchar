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

#### L5 — Subrange types

Enables bounded index types for arrays; optional range-check mode.
Integer-bounded subranges only; char/enum-bounded subranges deferred.

Phases:

* **E5-0 — Type system infrastructure** *(complete — see `done.md`)*
  `TypeKind::Subrange` + subrange fields on `sem::Type`.
  Helpers: `createSubrangeType`, `getSubrangeBase/Low/High`.
  `type_matches_name` `"ordinal"` wildcard extended to include `Subrange`.
  `printer.cpp` `Subrange` case added.
  Validation: build only.

* **E5-1 — Grammar + AST node** *(complete — see `done.md`)*

* **E5-2 — Semantic pass** *(complete — see `done.md`)*

* **E5-3 — Lowering** *(complete — see `done.md`)*

* **E5-4 — Golden tests**
  Six cases: `subrange_basic`, `subrange_arith`, `subrange_compare`,
  `subrange_array_bounds_unchanged`, `subrange_ord`, `subrange_assign_bounds`.
  Bootstrap via `update_golden_sem.py --write-missing`. `run_sem.py` → OK.

---

#### L6 — Procedure variables and forward declarations

Completes the type system's treatment of routines; enables function-pointer patterns.

* Grammar: `type Comparator = procedure(a, b: integer): boolean;`
* AST: `ProcedureTypeASTNode` (PARAMETERS, RETURN_TYPE).
* Semantic: `TypeKind::ProcedureType`. A variable of this type holds a callable
  address. Call through a procedure variable uses indirect dispatch.
* Lowering: procedure type → LLVM function pointer type. Indirect call via a new
  `call_indirect` BIR opcode.
* **Forward declarations** — already in grammar. Wire up: a forward-declared symbol
  is marked `forward`; its real definition must match the signature.

---

#### L7 — Set types (optional)

Lower priority; implement only if real use cases arise.

* `type CharSet = set of char;` / `set of Enum`.
* Operators: `in`, union (`+`), intersection (`*`), difference (`-`).
* Lowering: integer bitmask for sets ≤ 64 elements; pointer to bitarray for larger.
* Depends on L4.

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
