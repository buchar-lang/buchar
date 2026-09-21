<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How to add a new language to BUCLE

A step-by-step practical guide derived from implementing BUBAS
(ZX Spectrum-flavoured Tiny BASIC) alongside the existing PASCALLI frontend.
Follow the phases in order; each phase has a defined validation checkpoint before
you proceed.

---

## Phase 0 — Decisions before writing a single file

Answer these questions and record the decisions. They affect every downstream phase.

| Question | Why it matters |
|---|---|
| Are newlines syntactically significant? | If yes, set `emitNewline: true` in the manifest and use `nl` in grammar rules. If no, newlines are whitespace and can be ignored. |
| Are identifiers case-sensitive? | Sets `identifiersCaseSensitive` in the manifest and determines keyword matching behaviour. |
| Do keywords contain non-identifier characters (e.g. `CHR$`)? | Such tokens must be registered as non-keyword terminals (not keywords), and will be case-sensitive unless the manifest delimiters section overrides this. |
| Does the language use `#include` or other preprocessor directives? | Set `handleDirectives` accordingly. For most languages that are not C-like, set `false`. |
| What is the top-level AST shape? | Decide how a complete program file maps to one root AST node before writing any grammar rules. |
| Does the language need a line-dispatch jump model (GOTO-style), a call-tree model (Pascal-style), or both? | Determines the BIR lowering architecture. |

---

## Phase 1 — Manifest

Create `languages/<lang>/manifest.json`. Use an existing manifest as a starting point
(PASCALLI for a compiler-style language, BUBAS for a line-oriented interpreter-style language).

Critical fields to configure correctly:

```json
{
  "language": "<lang>",
  "generator": {
    "lexer": {
      "identifiersCaseSensitive": false,
      "spec": {
        "identifiersCaseSensitive": false,
        "skipCommentsToWhitespace": true,
        "handleDirectives": false,
        "emitNewline": true,
        "delimiters": [
          { "id": "TK_STRING", "open": "\"", "close": "\"", "allowEscapes": true },
          { "id": "TK_BLOCKTEXT", "open": "REM", "close": "\\n", "isComment": true }
        ]
      }
    }
  }
}
```

**`emitNewline`** propagates to: the generated hardcoded lexspec, and all three CLI engines
(lex/parse/compile) in dynamic mode. It must be set in the manifest, not only in C++ code.

**Grammar main path** must point to a `.bgsyn` file:
```json
"grammar": { "main": "languages/<lang>/grammar/<lang>.bgsyn" }
```

---

## Phase 2 — Grammar (BGSYN files)

### File layout

```
languages/<lang>/grammar/
  <lang>.bgsyn          ← root file; includes modules; defines <start>
  modules/
    <lang>_values.bgsyn       ← identifier, number, string leaf rules
    <lang>_arithmetics.bgsyn  ← expressions
    <lang>_strings.bgsyn      ← string expressions and built-ins
    <lang>_statements.bgsyn   ← statements and program structure
```

The root file only includes modules and defines `<start>`:
```bgsyn
#include "modules/<lang>_arithmetics.bgsyn"
#include "modules/<lang>_strings.bgsyn"
#include "modules/<lang>_statements.bgsyn"

<start> = <program> ;
```

### Common assembler pitfalls

**Binary operator pattern** — the operator node must be created BEFORE the right-hand
operand is parsed, so the stack order is `[lhs, op_node, rhs]` and can be popped as
`POP RA / POP RB / POP RC`:

```bgsyn
<additive_expression> =
    <multiplicative_expression>
    [ <additive_operator> <multiplicative_expression> : {
            POP RA;   // RA = rhs
            POP RB;   // RB = operator node (created by <additive_operator>)
            POP RC;   // RC = lhs
            SETNODEB LHS RC;
            SETNODEB RHS RA;
            PUSH RB
        }
    ]* ;

<additive_operator> =
    '+' : { CREATE RA BinaryOperatorASTNode; SETA oper '+'; PUSH RA }
    ,
    '-' : { CREATE RA BinaryOperatorASTNode; SETA oper '-'; PUSH RA }
    ;
```

The AST Computer also exposes `RD`. Use it as the temporary new-tail register
for source-order linked-list appends so `RC` can preserve the head explicitly:
`POP RA; POP RB; POP RC; CREATE RD ...; SETNODED ITEM RA; SETNODEB NEXT RD;
PUSH RC; PUSH RD`.

**Never use bare `$` + `POP`** — bare `$` in a grammar rule matches an identifier token
but does NOT push an `IdentifierASTNode`. Use `<identifier>` (the nonterminal rule) when
you need to pop the node:
```bgsyn
// WRONG:
'fn' $ : { POP RA; ... }

// CORRECT:
'fn' <identifier> : { POP RA; ... }
```

**Semicolons inside assembler string literals are statement separators** — avoid `;` as
a literal value. Use a text identifier instead:
```bgsyn
// WRONG: SETA separator ';';   ← ';' terminates the instruction early
// CORRECT:
SETA separator 'semicolon';
```

**`nl` in nested group loops** — `[ [nl]* <rule> ]*` causes the inner `[nl]*` altNode
(which should point to `<rule>`) to be overwritten by the outer `*` exit epsilon. Remove
the redundant inner `[nl]*` when the inner rule already ends with `nl [nl]*`:
```bgsyn
// WRONG (inner [nl]* corrupts the outer loop graph):
[ [nl]* <program_line> ]* 

// CORRECT — <program_line> already ends with nl [nl]*:
[ <program_line> ]*
```

**`<numeric_function_call>` argument scope** — built-in functions like `SQR` and `ABS`
should accept a `<unary_expression>` (not just `<numeric_primary>`) so that `ABS -5` works:
```bgsyn
<numeric_function_call> =
    <numeric_unary_function> <unary_expression> : { ... }
    ;
```

**Keyword name collisions** — grammar terminals like `'FN'` and `'fn'` both canonicalize
to enum name `TK_FN`. Use a single consistent casing across all grammar files. With
`identifiersCaseSensitive: false`, the lexer matches both cases regardless.

### Validation checkpoint

Run:
```
bucle gen --language <lang>
```

Fix any errors before proceeding. Common errors at this stage:
- Enum name collisions (use consistent casing)
- Invalid assembler opcodes (semicolons in string values)
- `<start>` references an undefined rule

---

## Phase 3 — AST node system

Create `languages/<lang>/ast/<lang>_ast.json`. Organise nodes into batches that correspond
to grammar source files — one batch produces one `.hpp`/`.cpp` pair:

```json
{
  "language": "<lang>",
  "cppNamespace": "bucle::langs::<lang>::ast",
  "visitorNamespace": "bucle::langs::<lang>::lowering",
  "visitorName": "I<Lang>Visitor",
  "batches": [
    {
      "name": "<lang>_values",
      "registerFunction": "registerValuesNodes",
      "nodes": [
        { "name": "IdentifierASTNode", "fields": [
            { "name": "identifier", "kind": "scalar", "type": "string" },
            { "name": "role", "kind": "scalar", "type": "string" }
        ]}
      ]
    }
  ]
}
```

**Field alignment checklist** — for each `CREATE X` / `SETNODE X FIELD` in the grammar,
verify the JSON has a matching `{ "name": "FIELD", "kind": "child" }` in that node.
For each `SET X scalar`, verify `{ "name": "scalar", "kind": "scalar", "type": "string"|"double" }`.
Mismatches surface only at runtime, not at compile time.

**Nodes to always include** in the values batch:
- `SequenceItemASTNode` (fields: `ITEM`, `NEXT`) — general linked-list node used across all layers

---

## Phase 4 — Code generation, wiring, and build system

### Step 1 — Generate all artifacts

```
bucle gen --language <lang>
```

### Step 2 — Submit available artifacts

For a schema-v2 manifest with complete enabled emitters, submit the exact
inventory with `--what all`. During initial bring-up, submit available artifacts
individually:

```
bucle submit --language <lang> --what ast
bucle submit --language <lang> --what lexer
bucle submit --language <lang> --what parser
bucle submit --language <lang> --what cmake
bucle bootstrap --language <lang>
bucle submit --language <lang> --what tools
```

### Step 3 — Write canonical stub files

The generated `<lang>_init.cmake` references several files that are not produced by `bucle gen`.
These must exist as stubs for the build to succeed:

| File | Minimum content |
|---|---|
| `languages/<lang>/lowering/src/context.cpp` | Include `context.hpp`; empty namespace body |
| `languages/<lang>/lowering/src/bir_lowerer.cpp` | Include `bir_lowerer.hpp`; empty namespace body |
| `languages/<lang>/lowering/src/lowering_engine.cpp` | Include `lowering_engine.hpp`; stub `generated_lower_entry()` body |
| `languages/<lang>/lowering/include/.../lowering_engine.hpp` | Declare `generated_lower_entry()` (mirror PASCALLI's signature) |
| `languages/<lang>/sem/src/passes.cpp` | Include `passes.hpp`; define `register_<lang>_semantic_passes()` as empty function |
| `languages/<lang>/sem/include/.../passes.hpp` | Declare `register_<lang>_semantic_passes()` |

Also populate `languages/<lang>/lowering/include/.../default_visitor.hpp` with no-op
overrides for every `visit()` method declared in `visitor_api.hpp`. The generated scaffold
leaves this class empty (abstract), which prevents compilation.

### Step 4 — Wire into CMakeLists.txt

Three targeted changes:

```cmake
# 1. Add to enabled languages (note: CACHE variable — use -D on first add)
set(BUCLE_ENABLED_LANGS "buchar;pascalli;<lang>" CACHE STRING "...")

# 2. Include generated cmake fragment (after pascalli_init.cmake)
include("${BUCLE_LANG_DIR}/<lang>/cmake/<lang>_init.cmake" OPTIONAL)

# 3. Add cut CLI
bucle_add_cut_cli("<lang>")
```

**Important:** `BUCLE_ENABLED_LANGS` is a CMake CACHE variable. The `set(... CACHE ...)` without
`FORCE` does not overwrite an existing cache entry. On the first addition of a new language,
run cmake with an explicit `-D` override to update the cache:

```
cmake --preset llvm-mingw-release-dev -DBUCLE_ENABLED_LANGS="buchar;pascalli;<lang>"
```

### Validation checkpoint

```
cmake --build --preset build-llvm-mingw-release-dev -- -j 1
<lang> lex --help
```

---

## Phase 5 — Testing infrastructure

### Directory layout

```
tests/<lang>/
  programs/       ← hand-written source files, one feature per file
  golden/         ← expected AST dump, one .txt per program
  harness/
    run_parse.py        ← compare actual vs golden; exit 0 = all pass
    update_golden.py    ← bootstrap or refresh golden files
```

### Coverage checklist for initial test programs

Write at least one test file per major grammar construct:

- Literals and basic assignment
- Control flow: GOTO / jump targets
- Subroutine call and return
- Loops (without and with step / increment)
- Conditionals
- Aggregate structures (arrays, records)
- User-defined functions / procedures
- String operations
- Expression coverage: arithmetic, relational, boolean, power, built-in functions

### Harness contract

`run_parse.py` drives `<lang> parse --print-ast`, strips non-deterministic header lines
(those containing absolute paths or mode descriptions), and diffs output against the golden.

`update_golden.py --write-missing` captures goldens for files that do not yet have one;
running without the flag overwrites all.

### Grammar bugs typically discovered at this phase

- Nested `[nl]*` inside `[...]*` loops corrupting the NFA (see Phase 2)
- LET/assignment targets missing subscript support (`let a(1) = x`)
- Built-in function argument scope too narrow (`ABS -5` failing)

---

## Phase 6 — BIR lowering (compiler backend)

Not required for parser-level testing, but needed for any execution. Follow the pipeline
parity rules in CLAUDE.md (P1–P6) throughout.

### Recommended sub-phase order

**BIR-1 — Simple statements** (LET, PRINT, STOP)
- Variable table (name → BIR local)
- Expression evaluator (literals, binary/unary ops)
- Runtime stubs: output, newline

**BIR-2 — Conditionals** (IF/THEN)
- Boolean expression lowering
- BIR conditional branch

**BIR-3 — Control flow** (GOTO / GOSUB / RETURN)
- Line-number → block-label map built from program AST
- For GOTO-style languages: state-machine dispatch loop
  ```cpp
  int pc = FIRST_LINE;
  while (true) {
      switch (pc) {
          case 10: ...; pc = 20; break;
          case 20: ...; pc = next; break;
      }
  }
  ```
- GOSUB: push `pc_return` onto a runtime stack, set `pc` to target
- RETURN: pop and set `pc`

**BIR-4 — Iteration** (FOR / NEXT or equivalent loops)
- Loop records: `{var, limit, step, loop_entry_pc}`
- Vacuous-loop detection at FOR time

**BIR-5 — Aggregate data** (arrays, records)
- Flat array allocation; row-major index calculation

**BIR-6 — String operations**
- String storage model (heap / arena / ref-counted)
- Concatenation and built-in string functions

**BIR-7 — User-defined functions / procedures**
- One BIR function per definition
- Calling convention; string vs numeric return type

**BIR-8 — Runtime polish**
- INPUT, error codes, math library linkage (libm)
- Any language-specific runtime records (FOR stack, GOSUB stack)

### After each BIR sub-phase

1. Run `tests/<lang>/harness/run_parse.py` — parser must remain 10/10.
2. Add an execution golden for the sub-phase's test programs.
3. Verify dynamic == hardcoded pipeline parity (P6 rule).

---

## Quick-reference: files to create per new language

```
languages/<lang>/
  manifest.json
  grammar/
    <lang>.bgsyn
    modules/<lang>_*.bgsyn
  ast/
    <lang>_ast.json
  lowering/
    include/bucle/langs/<lang>/lowering/
      context.hpp         (generated by bucle gen init)
      default_visitor.hpp (scaffold — must be populated manually)
      bir_lowerer.hpp     (generated)
      lowering_engine.hpp (canonical stub)
      visitor_api.hpp     (generated by bucle gen ast)
      postorder.hpp       (generated)
      lower_hook_registry.hpp (generated)
    src/
      context.cpp         (canonical stub)
      bir_lowerer.cpp     (canonical stub)
      lowering_engine.cpp (canonical stub)
      dynamic_lowerer.cpp (generated by bucle gen init)
      lower_hooks.cpp     (generated)
  sem/
    include/bucle/langs/<lang>/sem/
      passes.hpp          (canonical stub)
      json_hooks.hpp      (created by bucle bootstrap)
    src/
      passes.cpp          (canonical stub)
      json_hooks.cpp      (created by bucle bootstrap)
  interface/
    include/bucle/langs/<lang>/interface/
      provider_adapter.hpp        (generated)
      lowering_entrypoint.hpp     (generated)
    src/
      provider_adapter.cpp        (generated)
      bubas_control_panel.cpp     (generated)
      lowering_entrypoint.cpp     (generated)
  cmake/
    <lang>_init.cmake     (generated by bucle gen init)
  tools/<lang>/
    cli/   commands/       (generated by bucle gen tools)
tests/<lang>/
  programs/  golden/  harness/
```

---

## Key commands reference

```bash
# Generate all artifacts from manifest + grammar + ast json
bucle gen --language <lang>

# Submit individual artifact groups (avoid --what all before lowering/sem exist)
bucle submit --language <lang> --what lexer
bucle submit --language <lang> --what parser
bucle submit --language <lang> --what ast
bucle submit --language <lang> --what cmake
bucle bootstrap --language <lang>
bucle submit --language <lang> --what tools

# Build (canonical release path)
cmake --build --preset build-llvm-mingw-release-dev -- -j 1

# Lex a source file (verify token stream)
<lang> lex <file>

# Parse a source file and print AST
<lang> parse --print-ast <file>

# Bootstrap goldens
python tests/<lang>/harness/update_golden.py --write-missing

# Run parse harness
python tests/<lang>/harness/run_parse.py

# Run PASCALLI regression harness (after any infrastructure change)
python tests/harness/test.py run pascalli compile --strategy parity --build dev
```
