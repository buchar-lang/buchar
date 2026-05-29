# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Planned

---

### Semantic generation

- Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

---

### Pascalli language completeness

#### L8 — Nested procedures and static links (optional, last)

Hardest phase; conflicts with the performance goal due to added indirection.
Implement only if real use cases require it.

- Nested procedure declarations inside a procedure body.
- Static link (parent frame pointer) passed as hidden first argument.
- Access to enclosing scope variables through the static link.
- Changes calling convention; requires the scope chain to carry frame addresses.

---

### BUCLE infrastructure phases

#### B1 — Runtime ownership decision

Decide whether the BUCLE/PASCALLI runtime stays LLVM-materialized (current model,
implemented via `llvm_runtime.cpp`) or is externalized as a separately compiled
and linked library. Decision must account for PASCALLI distribution and the
longer-term BUCHAR deployment model.

Note: SEP-2 is complete — runtime is now organised with language runtimes
registered via `registerLanguageRuntime`. B1 can now be evaluated with that
clean foundation.

---

### BUCHAR preparation

- ARC framework (B0) is the primary shared infrastructure step toward BUCHAR.
  BUCHAR object types will register with `bucle_arc_register_type` the same way
  Pascalli strings do in L1b.
- The SEP refactoring (SEP-1 through SEP-3c, see `done.md`) addressed the open
  item "Identify which Pascalli semantic/lowering helpers are genuinely
  language-agnostic." Tier A ops are immediately reusable; Tier B ops are
  reusable via JSON parameterisation. BUCHAR will use both without modification,
  providing only its own function names in `buchar_lower.json`.
- Design a clearer long-term runtime ABI naming and ownership strategy (see B1).

---

### Source formatter — `bucle fmt`, `pascalli fmt`, `bubas fmt`

FMT-1 (core infrastructure) and FMT-2 (Pascalli formatter) are complete — see `done.md`.

**Confirmed design decisions (for reference when implementing FMT-3+):**

- Construction: AST-based printer, fully generated from `<lang>_fmt.json` by `bucle gen`.
- Opcode vocabulary (15): `emit_keyword`, `emit_token`, `emit_space`, `emit_newline`, `push_indent`,
  `pop_indent`, `visit_child`, `visit_child_expr`, `visit_sequence`, `emit_comments_before`,
  `emit_identifier`, `emit_scalar`, `emit_string`, `visit_child_guarded`, `emit_token_if_child`.
- **Design rule:** `push_indent` must precede `emit_newline` in any block/sequence node so the
  first item gets correct indentation.
- Style defaults: manifest `fmt.defaults` section, compiled as `get<Lang>FmtDefaults()`.
- No language-specific C++ required; formatter fully specified in `<lang>_fmt.json`.

---

#### FMT-3 — BUBAS formatter

Identical structure to FMT-2. BASIC-specific differences in defaults and `bubas_fmt.json` rules:

- `keywordCase: "upper"` (PRINT, LET, IF, THEN, FOR, NEXT, GOTO, GOSUB, RETURN, REM, DIM,
  INPUT, STOP, DEF, END)
- Additional default option `lineNumberPadding: "right-align"` — right-aligns line numbers within
  a fixed column width determined by the maximum line number value in the file; alternative is
  `"none"` (emit as-is)
- Statement sequence separator `:` formatted with one space on each side
- No `beginOnOwnLine` option (BUBAS has no `begin`/`end` blocks)

New canonical files:

- `languages/bubas/fmt/bubas_fmt.json`
- `languages/bubas/manifest.json` (modified) — add `fmt` section with BUBAS defaults;
  add `fmt` entry to `submit.artifacts`

Generate and submit workflow:

```text
bucle gen --language bubas --fmt on
bucle submit --language bubas --what fmt
```

`bubas_fmt.json` must cover all 25 nodes from `bubas_ast.json`:

- Values (9): `IdentifierASTNode`, `NumberASTNode`, `StringASTNode`, `StringTypeASTNode`,
  `NumericTypeASTNode`, `RandomNumberASTNode`, `ArrayAccessASTNode`, `LineNumberASTNode`,
  `SequenceItemASTNode`
- Arithmetics (5): `UnaryOperatorASTNode`, `BinaryOperatorASTNode`, `NumericUnaryFunctionASTNode`,
  `FunctionCallASTNode`, `StringArgNumericFunctionASTNode`
- Strings (2): `StringUnaryFunctionASTNode`, `StringSliceASTNode`
- Statements (16): `ProgramBlockASTNode`, `ProgramLineASTNode`, `AssignmentASTNode`,
  `PrintStatementASTNode`, `PrintExpressionItemASTNode`, `PrintSeparatorItemASTNode`,
  `InputStatementASTNode`, `IfStatementASTNode`, `ForStatementASTNode`, `NextStatementASTNode`,
  `GotoStatementASTNode`, `GosubStatementASTNode`, `ReturnStatementASTNode`,
  `FunctionDeclarationASTNode`, `DimStatementASTNode`, `StopStatementASTNode`

Files changed:

- `CMakeLists.txt` — new `bubas_fmt` static library; link into `bucle`

Test harness:

- `tests/bubas/fmt/` — golden pairs
- `tests/bubas/fmt/run_fmt.py`
- Test cases: all statement types, FOR/NEXT loops, GOSUB/RETURN, DIM, PRINT with `;`/`,`
  separators, string functions, line number padding variants, REM comments

Validation: same pattern as FMT-2.

---

#### FMT-4 — Cut CLI integration (`pascalli.exe`, `bubas.exe`)

The `Generated<Lang>Formatter` and `get<Lang>FmtDefaults()` are already compiled into the
cut CLI binaries after FMT-2/FMT-3 via CMake target linking. This phase adds only the CLI
entry point wiring — no new formatting logic.

New files:

- `languages/pascalli/tools/pascalli/commands/fmt_command.cpp` — calls `getPascalliFmtDefaults()`,
  applies CLI overrides, calls `run_fmt(o)`; mirrors `compile_command.cpp` in structure; under 70 lines
- `languages/bubas/tools/bubas/commands/fmt_command.cpp` — same pattern for BUBAS

Files changed:

- `languages/pascalli/tools/pascalli/cli/main.cpp` — add `reg.add("fmt", &make_fmt_command)`
- `languages/bubas/tools/bubas/cli/main.cpp` — add `reg.add("fmt", &make_fmt_command)`
- `CMakeLists.txt` — link `pascalli_fmt` into the `pascalli` executable;
  link `bubas_fmt` into the `bubas` executable
- `docs/cli/pascalli.md` — add `fmt` command entry
- `docs/cli/bubas.md` (create or update) — add `fmt` command entry

Validation:

1. `pascalli fmt --help` and `bubas fmt --help` display correct options with language-specific defaults
2. `pascalli fmt examples/hello.pas` produces identical output to `bucle fmt --language pascalli examples/hello.pas`
3. `bubas fmt examples/hello.bas` produces identical output to `bucle fmt --language bubas examples/hello.bas`
4. Both cut CLI binaries remain fully standalone — no JSON files opened at runtime

---

#### FMT-5 — Grammar annotation support for `fmt.json` skeleton generation (deferred)

Defer until FMT-2 and FMT-3 have been authored and are in production use. The vocabulary of
formatting decisions must be known from real `fmt.json` experience before the annotation
language can be designed from evidence rather than speculation.

When ready:

- Extend the `.bgsyn` grammar parser to recognise optional `fmt:{}` annotation blocks
  (additive change; existing grammars remain valid)
- `bucle gen` gains the ability to produce a `<lang>_fmt.json` skeleton from annotated grammar
  rules; language developer starts from the skeleton and refines
- Reduces `fmt.json` authoring cost for future languages; does not replace `fmt.json` as the
  canonical source of truth

---

## Notes

- PASCALLI remains the active proving ground; work done here should prepare
  reusable infrastructure for BUCHAR.
- Final fixes must remain in canonical sources, not only in generated outputs.
- The `run_sem.py` harness is the gating validation path for any lowering change.
- Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
- Correct sem harness: `python tests/harness/python/run_sem.py`
- Correct test cases root: `tests/pascalli/sem/`
- Open question: `src/cli/` eventual home — stays at `src/cli/` for now; revisit
  if a second tool is added.
