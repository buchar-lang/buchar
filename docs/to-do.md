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

#### L6 — Procedure variables and forward declarations

Two sub-features: (A) procedure/function type variables with indirect dispatch —
novel, requires new BIR instructions; (B) forward declaration semantic enforcement —
grammar and lowering already work, only the semantic check is missing.

Phases:

* **E6-0 — BIR infrastructure** *(complete — see `done.md`)*

* **E6-1 — Grammar + AST** *(complete — see `done.md`)*

* **E6-2 — Semantic passes** *(complete — see `done.md`)*

* **E6-3 — Lowering** *(complete — see `done.md`)*

* **E6-4 — Forward declaration semantic enforcement** *(separable; can be deferred)*
  During `collect_decls`: flag symbols whose implementation is `StringASTNode("forward")`.
  During `resolve_types`: when a non-forward definition of the same name appears and a
  forward symbol exists, verify parameter counts and types match; emit diagnostic if not.
  No grammar, AST, or lowering changes. Isolated to semantic layer.

* **E6-5a — Golden tests: procedure variables** *(complete — see `done.md`)*

* **E6-5b — Golden tests: forward declarations**
  Two cases: `forward_proc_basic` (Foo forward; called from Bar; real Foo after),
  `forward_func_basic` (same with function returning integer).
  Bootstrap via `update_golden_sem.py --write-missing`. `run_sem.py` → OK.

* **E6-5c — Type-directed argument evaluation for function-typed parameters** *(complete — see `done.md`)*

* **E6-6 — Eliminate spurious indirect call for function-variable arguments** *(decision gate)*

  **Problem:** When a `Variable`/`Parameter` with `TypeKind::Function` declared type is
  passed as an argument at a position expecting a function/procedure pointer, the dynamic
  lowerer evaluates all argument nodes via `lowerExprCallback(argsHead)` before
  `impl_lower_call_stmt` has access to the callee's parameter types. Change 1 in
  `impl_load_symbol_value` fires during that evaluation and emits a `CallIndirect`
  instruction whose result is never used — `collect_call_args` later overrides with the
  correct slot load. The spurious call instruction remains in the BIR/LLVM IR stream.
  For pure functions this is harmless; for functions with side effects it causes an
  extra execution.

  **Fix shape 1 — `fnPtrArgNodes` pre-analysis map:**
  Before calling `lowerExprCallback(argsHead)`, walk the argument list and the callee's
  declared parameter types to build a map
  `std::unordered_map<const ast::BaseASTNode*, const sem::Type*> fnPtrArgNodes` on
  `LoweringContext` (or scoped locally). In `impl_load_symbol_value`, Change 1 checks
  `fnPtrArgNodes.count(&node)` before firing; if the node is in the map it skips the
  `CallIndirect` emission. Surgical — does not restructure the callback contract.
  Risk: the map must be cleared after each call site to avoid poisoning later calls.

  **Fix shape 2 — per-argument evaluation inside `collect_call_args`:**
  Remove the bulk `lowerExprCallback(argsHead)` from `impl_lower_call_stmt` and drive
  evaluation per-argument inside `collect_call_args`, calling `lowerExprCallback` on each
  argument node individually and bypassing the callback entirely for function-typed
  positions. Architecturally cleaner (evaluation order matches type awareness), but
  requires restructuring the callback contract between `impl_lower_call_stmt` and the
  dynamic lowerer. May affect other call-site paths that rely on bulk evaluation.

  **Decision gate:** Fix shape 1 is the minimal patch; shape 2 is the correct structural
  fix but touches shared infrastructure. Explicit approval required before implementation.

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
