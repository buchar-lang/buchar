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

Implement a source code formatter for all BUCLE languages. Available through both the fused
`bucle` CLI and the language cut CLIs (`pascalli.exe`, `bubas.exe`).

**Confirmed design decisions:**

- Construction: AST-based printer, fully generated from `<lang>_fmt.json` by `bucle gen`.
- Structural rules: per-node print instructions in `<lang>_fmt.json` (parallel to `<lang>_lower.json`).
- Style defaults: manifest `fmt.defaults` section, compiled into the binary as `get<Lang>FmtDefaults()`
  (parallel to `make<Lang>LexerSpec()`) — no JSON read at runtime by cut CLIs.
- Comment handling: two-pass `CommentMap` — opt-in trivia-preservation lex pass builds a
  position-keyed comment map; the AST printer splices comments at structural boundaries
  via the `emit_comments_before` opcode. Compile path is unaffected.
- Mode: hardcoded only; no `--mode` flag on any `fmt` command. Consistent with the pipeline
  mode separation rule. `bucle fmt --mode dynamic --fmt-spec <file>` is available on the
  fused `bucle` CLI only, for authoring and testing `fmt.json` rules without rebuilding.
- Write-back: `--in-place` uses safe write (write to `.fmt.tmp`, rename on success).
- No language-specific C++ required from the language developer; formatter fully specified in JSON.

**Opcode vocabulary (thirteen opcodes for `fmt.json` print instruction sequences):**
`emit_keyword`, `emit_token`, `emit_space`, `emit_newline`, `push_indent`, `pop_indent`,
`visit_child`, `visit_child_expr`, `visit_sequence`, `emit_comments_before`,
`emit_identifier`, `emit_scalar`, `emit_string`.

`visit_child_expr` wraps a child expression in parentheses when its operator precedence rank
is lower than the enclosing context. Precedence ranks are declared once in an `operatorPrecedence`
table in `fmt.json`. No changes to AST node definitions or grammar are required.

---

#### FMT-1 — BUCLE core infrastructure and generator

New files — `bucle_fmt` library (`include/bucle/fmt/`, `src/fmt/`):

- `include/bucle/fmt/fmt_options.hpp` — `FmtOptions` struct; `KeywordCase` enum (`Lower`, `Upper`, `Preserve`)
- `include/bucle/fmt/fmt_context.hpp` — `FmtContext`: indent state, `CommentMap` access, `llvm::raw_ostream&` output
- `include/bucle/fmt/fmt_result.hpp` — `FmtResult`: ok/error flag, diagnostics vector
- `include/bucle/fmt/comment_map.hpp` — `CommentMap`: position-keyed comment entries (line, col, text, style)
- `include/bucle/fmt/fmt_package.hpp` — `FmtPackage` data structure: node hook map, `operatorPrecedence` table, metadata
- `include/bucle/fmt/fmt_opcode.hpp` — `FmtOpcode` enum + `FmtInstruction` struct
- `include/bucle/fmt/fmt_validator.hpp` — validates `fmt.json` structure; rejects unknown opcodes
- `src/fmt/fmt_engine.cpp` / `.hpp` — orchestration: trivia-lex → `CommentMap`, parse → AST, dispatch to registered `GeneratedFormatter`
- `src/fmt/comment_map.cpp` — `CommentMap` builder (walks trivia-enabled token stream)
- `src/fmt/fmt_validator.cpp` — `FmtPackage` validator implementation
- `src/fmt/fmt_registry.cpp` — `registerLanguageFormatter` / `getLanguageFormatter`
  (parallel to `registerLanguageRuntime`)

New files — generator (`include/bucle/gen/`, `src/gen/`):

- `include/bucle/gen/emit_fmt_package.hpp` — emitter declaration
- `src/gen/emit_fmt_package.cpp` — reads `FmtPackage`, emits per-language:
  - `<lang>_formatter.hpp` / `<lang>_formatter.cpp` — `Generated<Lang>Formatter` class with per-node dispatch
  - `<lang>_fmt_defaults.hpp` / `<lang>_fmt_defaults.cpp` — `get<Lang>FmtDefaults()` compiled-in defaults function
  - `<lang>_fmt_init.cpp` — static `registerLanguageFormatter` call

New files — CLI (`src/cli/cmd/`, `src/tools/bucle/commands/`):

- `src/cli/cmd/fmt_engine.cpp` / `.hpp` — `FmtOptions` resolution from manifest defaults + CLI overrides;
  file I/O; `--check` / `--in-place` / `--print-diff` logic
- `src/tools/bucle/commands/fmt_command.cpp` / `.hpp` — `bucle fmt` subcommand (parallel to `parse_command.cpp`)
- `docs/cli/fmt.md` — full command reference

Files changed:

- `src/tools/bucle/commands/gen_command.cpp` — add `--fmt on/off` flag; invoke `emit_fmt_package`
  when enabled and manifest `fmt.enabled` is true
- `src/tools/bucle/commands/submit_command.cpp` — add `fmt` to known artifact types; reads
  `manifest.fmt.outRoot` and `manifest.submit.artifacts.fmt`
- `src/tools/bucle/main.cpp` (or equivalent) — register the `fmt` subcommand
- Lexer (additive, non-breaking) — add opt-in `preserve_trivia` parameter to the lex invocation;
  when set, comment tokens are retained with positions; compile path is unaffected
- `CMakeLists.txt` — new `bucle_fmt` static library; new `emit_fmt_package` object in `bucle_cppgen`;
  link `bucle_fmt` into the `bucle` executable

Validation:

- `bucle fmt --help` runs and shows all options
- `bucle fmt --language pascalli file.pas` exits cleanly with "no formatter registered for 'pascalli'"
  (correct before FMT-2)

---

#### FMT-2 — PASCALLI formatter

New canonical files (language-developer-authored; never generated):

- `languages/pascalli/fmt/pascalli_fmt.json` — per-node print instructions for all 42 Pascalli AST
  node types; `operatorPrecedence` table for `BinaryOperatorASTNode` and `UnaryOperatorASTNode`
- `languages/pascalli/manifest.json` (modified) — add `fmt` section shown below;
  add `"fmt": { "from": "fmt", "to": "fmt" }` to `submit.artifacts`

```json
"fmt": {
  "enabled": true,
  "main": "languages/pascalli/fmt/pascalli_fmt.json",
  "outRoot": "out/generated/languages/pascalli/fmt",
  "defaults": {
    "indentWidth": 2, "useTabs": false,
    "keywordCase": "lower", "maxLineWidth": 100, "beginOnOwnLine": false
  }
}
```

Generate and submit workflow:

```text
bucle gen --language pascalli --fmt on
bucle submit --language pascalli --what fmt
```

Stable files after submit (do not edit directly — canonical source is `pascalli_fmt.json`):

- `languages/pascalli/fmt/include/bucle/langs/pascalli/fmt/pascalli_formatter.hpp`
- `languages/pascalli/fmt/src/pascalli_formatter.cpp`
- `languages/pascalli/fmt/include/bucle/langs/pascalli/fmt/pascalli_fmt_defaults.hpp`
- `languages/pascalli/fmt/src/pascalli_fmt_defaults.cpp`
- `languages/pascalli/fmt/src/pascalli_fmt_init.cpp`

Files changed:

- `CMakeLists.txt` — new `pascalli_fmt` static library under `languages/pascalli/fmt/`; link into `bucle`

`pascalli_fmt.json` must cover all 42 nodes from `pascalli_ast.json`:

- Values (9): `IdentifierASTNode`, `NumberASTNode`, `StringASTNode`, `BooleanASTNode`,
  `NilLiteralASTNode`, `ArrayAccessASTNode`, `FieldAccessASTNode`, `DereferenceASTNode`,
  `AddressOfASTNode`
- Arithmetic (2): `UnaryOperatorASTNode`, `BinaryOperatorASTNode`
- Conditionals (3): `IfStatementASTNode`, `CaseStatementASTNode`, `CaseStatementItemASTNode`
- Constants (2): `ConstDeclarationBlockASTNode`, `ConstDeclarationItemASTNode`
- Declarations (6): `ProgramDeclarationASTNode`, `UnitDeclarationASTNode`, `UsesClauseASTNode`,
  `InterfaceSectionASTNode`, `ImplementationSectionASTNode`, `SequenceItemASTNode`
- Labels (2): `LabelDeclarationBlockASTNode`, `LabelEntryPointASTNode`
- Loops (4): `WhileStatementASTNode`, `RepeatStatementASTNode`, `ForStatementASTNode`,
  `LoopControlStatementASTNode`
- Parameters (2): `ParamDeclarationBlockASTNode`, `ParamDeclarationItemASTNode`
- Procedures (4): `ProcedureDeclarationASTNode`, `FunctionDeclarationASTNode`,
  `ProcedureCallStatementASTNode`, `FunctionCallASTNode`
- Statements (5): `CompoundStatementASTNode`, `AssignmentStatementASTNode`,
  `GotoStatementASTNode`, `NewStmtASTNode`, `DisposeStmtASTNode`
- Types (15): `TypeSpecificationItemASTNode`, `ArrayTypeSpecificationASTNode`,
  `TypeAliasDeclarationBlockASTNode`, `TypeAliasDeclarationItemASTNode`,
  `RecordTypeSpecificationASTNode`, `FieldDeclarationItemASTNode`, `PointerTypeASTNode`,
  `EnumTypeASTNode`, `EnumValueASTNode`, `SubrangeTypeASTNode`, `ProcedureTypeSpecASTNode`,
  `FunctionTypeSpecASTNode`, `SetTypeSpecASTNode`, `SetLiteralASTNode`, `SetElementRangeASTNode`
- Variables (2): `VarDeclarationBlockASTNode`, `VarDeclarationItemASTNode`

Test harness — new files:

- `tests/pascalli/fmt/` — golden input / expected-output pairs
- `tests/pascalli/fmt/run_fmt.py` — runs `bucle fmt --language pascalli <input>`, diffs against
  `<input>.fmt.golden`; follows the same structure as `run_sem.py`
- Test cases must cover: nested procedures and functions, all statement types, all declaration
  block types, line and block comments, mixed-precedence operator expressions, string literals,
  `case` statement, `for`/`while`/`repeat` loops, record and array types, set literals, pointer
  and deref syntax, `uses` clause, unit structure with `interface`/`implementation` sections

Validation:

1. `bucle gen --language pascalli --fmt on` succeeds; generated files are well-formed C++
2. `bucle submit --language pascalli --what fmt` promotes cleanly without touching canonical files
3. Build succeeds with `pascalli_fmt` target
4. `bucle fmt --language pascalli examples/hello.pas` produces correctly formatted output to stdout
5. `bucle fmt --language pascalli --check examples/hello.pas` exits 0 when the file is already formatted
6. `bucle fmt --language pascalli --in-place examples/hello.pas` rewrites via safe temp-file rename
7. `python tests/pascalli/fmt/run_fmt.py` passes all goldens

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
