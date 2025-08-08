**Filename:** `AST-Assembler-Instruction-Set.md`

```markdown
# AST Assembler — Instruction Set (v0.2)

A tiny, assembler-like scripting language for constructing and wiring AST nodes inside a 3-register, stack-based **AST Computer**.

---

## 1) Machine Model

- **Registers:** `RA`, `RB`, `RC` (each holds **one** AST node)
- **Stack:** last-in-first-out stack of AST nodes
- **Node storage:** registers and stack hold **owning** handles to nodes (`std::unique_ptr<BaseASTNode>` in the reference implementation)

**Ownership semantics**

- Moving a node **out of** a register/stack slot leaves that slot **empty**.
- Child fields (e.g., `LHS`, `RHS`, `Child`) should be `std::unique_ptr<BaseASTNode>` so ownership can be transferred safely.

---

## 2) Script Format

- A script is a **sequence of instructions** separated by **semicolons** (`;`).
- Whitespace around tokens is ignored.
- **Case-sensitive** opcodes and identifiers; use the forms below exactly.
- **Registers:** `RA`, `RB`, `RC`.

### 2.1 Values in `SETA/SETB/SETC`

`Value` is always assigned as **string** (no numeric coercion). It can be one of:

1) **Quoted string**
   - `"hello"` or `'hello'` — surrounding quotes are stripped; no escape processing by default.

2) **Bare string**
   - `hello_world` — used as-is (trimmed).

3) **Parser placeholders (NEW)**  
   - `#` or `$` — special single-token placeholders that the **host parser/engine** resolves to its internal variables at runtime.
   - If a placeholder is **quoted** (e.g., `"#"`), it is treated as a literal `#`, not a placeholder.

**Placeholder semantics**

- `#` → **hash slot** (e.g., a parser’s current *identifier* token).
- `$` → **dollar slot** (e.g., a parser’s current *literal* or *value* token).
- The engine exposes two substitution slots internally; the host can set them before (or between) `run()` calls.  
  If a placeholder is used and the corresponding slot is **unset**, the engine should raise a runtime error.

> Implementation hint: provide APIs such as `setPlaceholderHash(std::string)` and `setPlaceholderDollar(std::string)` or a generic `setPlaceholder(char symbol, std::string)`.

---

## 3) Instruction Reference

### CREATE
```

CREATE R?, TypeName;

```
**Effect:** Create a new AST node of type `TypeName` and store it in `R?`.

**Preconditions:** Destination register may be empty or occupied (it will be overwritten).

**Errors:** Unknown `TypeName` (not registered in `ASTNodeFactory`).

---

### PUSH
```

PUSH R?;

```
**Effect:** Move the node from `R?` **onto** the stack (LIFO).

**Preconditions:** `R?` is **non-empty**.

**Postconditions:** `R?` becomes **empty**; stack grows by one.

**Errors:** `PUSH` on an empty register.

---

### POP
```

POP R?;

```
**Effect:** Pop the **top** node from the stack **into** `R?`.

**Preconditions:** Stack is **non-empty**.

**Postconditions:** Stack shrinks by one; `R?` now holds the popped node (overwriting any prior content).

**Errors:** `POP` on an empty stack.

---

### SETA / SETB / SETC (string field set)
```

SETA FieldName, Value;
SETB FieldName, Value;
SETC FieldName, Value;

```
**Effect:** Set a **string** field on the node stored in register `RA`, `RB`, or `RC` respectively.

- `Value` may be a quoted/bare string, or a **placeholder** `#` / `$`.
- Placeholders are resolved to the engine’s internal substitution variables at runtime; see §2.1.

**Preconditions:** Target register is **non-empty**; `FieldName` is string-settable.

**Errors:** Target register empty; field not found or not string-settable; placeholder used but corresponding slot is unset.

---

### SETNODEA / SETNODEB / SETNODEC (node → field move)
```

SETNODEA FieldName, Rsrc;
SETNODEB FieldName, Rsrc;
SETNODEC FieldName, Rsrc;

```
**Effect:** Move the node from source register `Rsrc` **into** field `FieldName` of the node in destination register `RA`/`RB`/`RC`.

- This is an **ownership transfer**: the parent takes ownership (`unique_ptr`) and **`Rsrc` becomes empty**.

**Preconditions:**
- Destination register is **non-empty**.
- Source register is **non-empty**.
- Destination node has a field named `FieldName` of type **`std::unique_ptr<BaseASTNode>`** (or compatible), with a descriptor setter that accepts a moved-in `unique_ptr`.

**Errors:** Destination/source empty; field not found; field is not node-settable.

---

## 4) Examples

### 4.1 Build `21 + 7` (classic)

```asm
CREATE RA, BinaryOperatorASTNode;
SETA   Operator, "+";

CREATE RB, NumberASTNode;
SETB   Val, "21";

CREATE RC, NumberASTNode;
SETC   Val, "7";

SETNODEA LHS, RB;   ; RA.LHS <- move(RB)
SETNODEA RHS, RC;   ; RA.RHS <- move(RC)
```

Result:

* `RA` holds `BinaryOperatorASTNode` with `LHS=Number(21)`, `RHS=Number(7)`.
* `RB`, `RC` are empty.

---

### 4.2 Using placeholders `#` and `$`

Assume the host parser populated:

* `#` = `x` (an identifier),
* `$` = `42` (a literal value as text).

```asm
CREATE RB, VariableASTNode;
SETB   Name, #;        ; Name = "x"

CREATE RC, NumberASTNode;
SETC   Val, $;         ; Val = "42"

CREATE RA, UnaryOperatorASTNode;
SETA   Operator, "-";
SETNODEA Child, RC;     ; RA.Child <- move(RC)
```

> If `SETB Name, "#";` is used (quoted), the field receives the literal `#`, **not** the placeholder value.

---

### 4.3 Use the stack to park a node

```asm
CREATE RB, VariableASTNode;
SETB   Name, "temp";
PUSH   RB;                   ; stack: [ Variable("temp") ], RB empty

CREATE RB, NumberASTNode;
SETB   Val, "2";

POP    RC;                   ; RC <- Variable("temp"), stack now empty
```

---

## 5) Error Scenarios

* `PUSH R?;` with empty `R?` → runtime error (empty register).
* `POP R?;` with empty stack → runtime error (empty stack).
* `CREATE R?, UnknownType;` → runtime error (unknown type).
* `SETA/SETB/SETC` on non-string field → runtime error (unsupported setter).
* `SETA/SETB/SETC` with `#`/`$` when the corresponding placeholder slot is unset → runtime error.
* `SETNODE*` to non-`unique_ptr<BaseASTNode>` field → runtime error (unsupported node setter).

Implementations should report instruction text and position in diagnostics.

---

## 6) Implementation Notes

* **String setters:** `SETA/SETB/SETC` must always call the **string** overload (`setFieldStr` or equivalent). No numeric coercion in the assembler.

* **Quoting:** Strip matching leading/trailing `'` or `"`; no escape processing by default. If you need escapes, extend the grammar explicitly.

* **Placeholders:**
  
  * Treat `#` and `$` as **exact** single-token values (unquoted) that resolve to internal strings.
  
  * Provide engine APIs such as:
    
    * `void setPlaceholderHash(std::string v);`  // sets `#`
    * `void setPlaceholderDollar(std::string v);` // sets `$`
  
  * If unresolved, throw a clear error: e.g., `SETB Name, #; // error: placeholder # is unset`.

* **Ownership model:** Registers/stack store `std::unique_ptr<BaseASTNode>`. `CREATE`, `PUSH`, `POP`, `SETNODE*` are **move** operations.

* **Field descriptors (child nodes):**
  
  * Store child fields as `std::unique_ptr<BaseASTNode>`.
  * `setterAny(void* obj, void* valPtr)` should **move** from `*static_cast<std::unique_ptr<BaseASTNode>*>(valPtr)` into the node’s field.
  * `getterAny(void* obj, void*& out)` should set `out = field.get(); return out != nullptr;`

* **Engine → Computer for `SETNODE*`:**
  
  * Pass the **address of the source register’s `unique_ptr`** into the field setter so the node can steal ownership.

---

## 7) Mini Grammar (EBNF-ish)

```
Script        := { Stmt ';' } ;
Stmt          := Create | Push | Pop | SetStr | SetNode ;

Create        := 'CREATE' Reg ',' TypeName ;
Push          := 'PUSH'   Reg ;
Pop           := 'POP'    Reg ;

SetStr        := ('SETA' | 'SETB' | 'SETC') Field ',' StrValue ;
SetNode       := ('SETNODEA' | 'SETNODEB' | 'SETNODEC') Field ',' Reg ;

Reg           := 'RA' | 'RB' | 'RC' ;
Field         := Identifier ;
TypeName      := Identifier ;
Identifier    := letter { letter | digit | '_' } ;

StrValue      := Placeholder | Quoted | Bare ;
Placeholder   := '#' | '$' ;            // NEW
Quoted        := ('"' { any-but-quote } '"')
               | ('\'' { any-but-quote } '\'') ;
Bare          := { any-non-comma-non-semicolon-trimmed } ;
```

*(Whitespace allowed around tokens; case-sensitive identifiers. Quoted `"#"`/`"$"` are literals, not placeholders.)*

---

## 8) Quick Reference

| Instruction            | Meaning                              |
| ---------------------- | ------------------------------------ |
| `CREATE R?, Type`      | Create node of `Type` into `R?`      |
| `PUSH R?`              | Move `R?` onto stack                 |
| `POP R?`               | Pop stack top into `R?`              |
| `SETA Field, Value`    | Set **string** field on node in `RA` |
| `SETB Field, Value`    | Set **string** field on node in `RB` |
| `SETC Field, Value`    | Set **string** field on node in `RC` |
| `SETNODEA Field, Rsrc` | Move `Rsrc` node into `RA.Field`     |
| `SETNODEB Field, Rsrc` | Move `Rsrc` node into `RB.Field`     |
| `SETNODEC Field, Rsrc` | Move `Rsrc` node into `RC.Field`     |

**Value forms for `SETx`:** `"text"`, `'text'`, `text`, `#`, `$`
`#` / `$` resolve to engine-provided parser variables; quoted `"#"`/`"$"` are literal strings.

---

```

```
