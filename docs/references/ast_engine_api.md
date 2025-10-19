# AST Assembler Engine — API Reference (v0.3)

The **AST Assembler Engine** parses and executes the assembler-like scripts that drive the **AST Computer**. It translates each instruction into operations on the VM (registers, stack, arena) and handles placeholder substitution.

```cpp
namespace buchar::ast::assembler {

class ASTAssemblerEngine {
public:
    explicit ASTAssemblerEngine(buchar::ast::ASTComputer& computer);

    // Execute a semicolon-separated assembler script.
    // Throws std::runtime_error on the first error.
    void run(const std::string& script);

    // --- Placeholder plumbing --------------------------------------
    using Resolver = std::function<std::optional<std::string>()>;

    // Dynamic resolvers called when an unquoted '#' or '$' is used.
    void bindHashResolver(Resolver r);    // resolves '#'
    void bindDollarResolver(Resolver r);  // resolves '$'
    void clearResolvers();                // unbind both

    // Static values used if a resolver is not bound or returns nullopt.
    // Pass std::nullopt to clear.
    void setPlaceholderHash(std::optional<std::string> v = std::nullopt);
    void setPlaceholderDollar(std::optional<std::string> v = std::nullopt);
};

} // namespace buchar::ast::assembler
```

---

## Behavior Notes

* `run` splits the script by **`;`** and executes each non-empty instruction in order.
* Whitespace around tokens is ignored; **opcodes and identifiers are case-sensitive**.
* On error, the engine throws `std::runtime_error` with the opcode and a brief reason. Execution stops immediately.
* The engine operates against the current **ASTComputer** instance, which uses an **arena + handle** model (registers/stack are non-owning handles; the arena owns nodes).

---

## Supported Opcodes

### Core VM

* `CREATE R?, TypeName;`
  Create a node of `TypeName` and store a **handle** in `R?` (node owned by arena).

* `PUSH R?;`
  Move handle from `R?` to stack (clears `R?`).

* `POP R?;`
  Pop top handle into `R?`.

* `DUP;`
  Duplicate the top stack handle.

* `SWAP;`
  Swap the top two stack handles.

* `OVER;`
  Duplicate the **second** stack handle and push the duplicate on top.

### Field setting (strings)

* `SETA Field, Value;`
* `SETB Field, Value;`
* `SETC Field, Value;`

Set a **string** field on the node in `RA`/`RB`/`RC`.
`Value` may be:

* quoted (`"text"` / `'text'`) → quotes stripped (no escapes),
* bare (`text`),
* **placeholder** `#` or `$` (unquoted) → resolved (see below).

### Field setting (node ownership attach)

* `SETNODEA Field, Rsrc;`
* `SETNODEB Field, Rsrc;`
* `SETNODEC Field, Rsrc;`

Transfer **ownership** of the node referenced by `Rsrc` **from the arena** into `Field` of the node in `RA`/`RB`/`RC`.
The destination field must accept a `std::unique_ptr<BaseASTNode>`.

> **Source-handle behavior:** By default (recommended), the engine/VM **preserves** the source register handle (non-owning) after the attach. Some legacy builds clear it. Use the portable idiom:
>
> ``` asm
> PUSH Rsrc
> SETNODE* Field, Rsrc
> ```
>
> if you need to keep a handle regardless of build mode.

### Token plumbing

* `PUSHTOKEN;` or `PUSHTOKEN ADOPT;` or `PUSHTOKEN COPY;`
  Snapshot current lexer token (from the bound supplier in `ASTComputer`) and push to the pending token stack.

* `POPTOKENA;` / `POPTOKENA ADOPT;` / `POPTOKENA COPY;`

* `POPTOKENB;` / `POPTOKENB ADOPT;` / `POPTOKENB COPY;`

* `POPTOKENC;` / `POPTOKENC ADOPT;` / `POPTOKENC COPY;`

Attach the top pending token to the node in `RA`/`RB`/`RC` using the given mode.

### Logging

* `LOG Value;`

Emit a log line (Ops level) from the assembler. `Value` accepts the same forms as `SET*` (quoted/bare/placeholder). For output, ensure the `ASTComputer` has a logger set and logging compiled in.

---

## Placeholder Resolution Rules

Applicable to `SETA/SETB/SETC` values and to `LOG`:

1. **Quoted** value → treat as **literal** (no resolution).
2. **Exactly** `#` or `$` (unquoted) → resolve:

   * If a **resolver** is bound and returns `std::optional<std::string>{value}`, use it.
   * Else if the corresponding **static placeholder** is set, use it.
   * Else throw: “placeholder `#` (or `$`) is unset”.
3. Otherwise → use the value **as-is**.

> Placeholders are strings (no numeric coercion). If your language wants numbers, parse them later in node semantics.

---

## Errors & Diagnostics

The engine throws `std::runtime_error` with the opcode and a brief reason on:

* Bad or unknown opcode / malformed operands.
* `CREATE` with an unknown `TypeName` (as reported by `ASTComputer`).
* `PUSH` from an empty register / `POP` from an empty stack.
* `SETA/B/C` when the register is empty, the field is unknown or not string-settable, or placeholder resolution fails.
* `SETNODE*` when dest/src are empty, field is not node-settable, or the child is **not in arena** (already moved).
* Token ops used inconsistently (e.g., no node in target register on `POPTOKEN*` is a no-op in most builds; `PUSHTOKEN` without a supplier is also a no-op).

> Exact phrasing may vary slightly (the underlying `ASTComputer` often contributes the final message).

---

## Examples

### 1) Simple variable + number with placeholders

```cpp
using assembler::ASTAssemblerEngine;

ASTComputer m;
m.setLanguageKey("pascalli::");

ASTAssemblerEngine e(m);
e.setPlaceholderHash("x");   // #
e.setPlaceholderDollar("42"); // $

e.run(R"(
  CREATE RB, IdentifierASTNode; SETB identifier, #;
  CREATE RC, NumberASTNode;     SETC value, $;
)");
```

### 2) Source-order list append (portable across attach modes)

```cpp
e.run(R"(
  ; first payload already in RA
  CREATE RB, SequenceItemASTNode; SETNODEB ITEM, RA;
  PUSH RB; DUP;    ; [head, tail=head]

  ; later: append with payload in RA, tail on stack
  POP RB;                              ; RB = tail
  CREATE RC, SequenceItemASTNode; SETNODEC ITEM, RA;

  PUSH RC;                             ; save handle to newTail
  SETNODEB NEXT, RC;                   ; attach newTail to tail
)");
```

### 3) Token plumbing + logging

```cpp
m.bindTokenSupplier([&] { return lexer.current(); });

e.run(R"(
  PUSHTOKEN ADOPT;
  CREATE RA, ConstDeclarationItemASTNode; POPTOKENA ADOPT;
  LOG "const item created";
)");
```

---

## Notes for Integrators

* The engine assumes the **ASTComputer** is already configured (language key, logger, token supplier, default token mode, etc.).
* Scripts are **semicolon-separated**; empty statements are ignored.
* If you need to pre-validate or pre-compile scripts, pair this engine with the IR layer (`ast_assembler_ir.hpp` / `executeIR(...)`). The engine internally mirrors those semantics.

---

## Minimal Setup

```cpp
using namespace buchar::ast;
using namespace buchar::ast::assembler;

ASTComputer machine;
machine.setLanguageKey("pascalli::");
machine.setLogger(&std::cout, ASTComputer::LogLevel::Ops);

ASTAssemblerEngine asmEngine(machine);
asmEngine.setPlaceholderHash("name");
asmEngine.setPlaceholderDollar("3.14");

asmEngine.run(R"(
  CREATE RA, IdentifierASTNode; SETA identifier, #;
  CREATE RB, NumberASTNode;     SETB value, $;
  LOG "Done";
)");
```
