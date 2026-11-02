<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST Assembler — Instruction Set (v0.5)

A tiny, assembler-like scripting language for constructing and wiring AST nodes inside a 4-register, stack-based **AST Computer**.

---

## 1) Machine Model

* **Registers:** `RA`, `RB`, `RC`, `RD` (each holds a **non-owning handle** to an AST node).
* **Stack:** LIFO stack of **non-owning handles** (raw pointers) to AST nodes.
* **Arena:** a hidden **owning pool** that holds all nodes created by `CREATE`. Parents (AST nodes) own their children via `std::unique_ptr<BaseASTNode>` fields.

### Ownership & handle semantics

* **Arena owns** every node created with `CREATE`.
* **Registers/stack** carry **non-owning** handles (raw pointers) to arena-managed nodes.
* `PUSH` / `POP` move **handles** (not ownership). After `PUSH R?`, the register is cleared to signal the handle moved to the stack top.
* `SETNODE*` **transfers ownership** of the source node **from the arena** into the destination node’s child field (a `unique_ptr<...>`).

#### Source handle after `SETNODE*` / `SETFIELD(dest<-src)` (node attach)

* **Default (recommended):** the **source register handle is preserved** (still points to the attached node, non-owning).
  This is intuitive and lets you `PUSH` it afterwards if you want to keep a handle (e.g., when maintaining a tail pointer).
* **Legacy/consuming mode:** implementations may clear the **source register** after the attach. If enabled, you must `PUSH` the source handle **before** calling `SETNODE*` when you still need it.

> If you attempt to attach the *same* node again, the engine will fail with “child not in arena (already moved)” since ownership has already been transferred.

---

## 2) Script Format

* A script is a **sequence of instructions** separated by **semicolons** (`;`).
* Whitespace around tokens is ignored.
* **Case-sensitive** opcodes and identifiers; use the forms below exactly.
* **Registers:** `RA`, `RB`, `RC`, `RD`.

### 2.1 Values in `SETA/SETB/SETC/SETD` and `LOG`

`Value` is treated as **string**. It can be:

1. **Quoted string** — `"hello"` or `'hello'` (outer quotes stripped; no escapes by default).
2. **Bare string** — `hello_world` (used as-is, trimmed).
3. **Placeholders** — `#`, `$`, and `@` (unquoted) resolved by the host at runtime (see §6.3).
   If quoted (`"#"`), treated as a literal.

---

## 3) Instruction Reference

### CREATE

```asm
CREATE R? TypeName;
```

Create a new AST node of type `TypeName` and store a **handle** in `R?`. The node itself is owned by the **arena**.

Errors: unknown `TypeName`.

---

### PUSH

```asm
PUSH R?;
```

Move the **handle** from `R?` onto the stack (LIFO).
Post: `R?` becomes **empty**; stack grows by one.

Errors: pushing an empty register.

---

### POP

```asm
POP R?;
```

Pop the **top handle** from the stack into `R?` (overwriting previous content).

Errors: popping an empty stack.

---

### DUP

```asm
DUP;
```

Duplicate the **top handle** of the stack (non-owning).

Errors: empty stack.

---

### SWAP

```asm
SWAP;
```

Swap the **top two handles** on the stack.

Errors: stack has < 2 elements.

---

### OVER

```asm
OVER;
```

Duplicate the **second** stack element and push that duplicate on top.

Errors: stack has < 2 elements.

---

### SETA / SETB / SETC / SETD  (string field set)

```asm
SETA FieldName Value;
SETB FieldName Value;
SETC FieldName Value;
SETD FieldName Value;
```

Set a **string** field on the node in `RA`/`RB`/`RC`/`RD` respectively.
`Value` may be quoted/bare or a placeholder (`#`/`$`/`@`).

Errors: empty target register; field not string-settable; unresolved placeholder.

---

### SETNODEA / SETNODEB / SETNODEC / SETNODED  (node → field attach)

```asm
SETNODEA FieldName Rsrc;
SETNODEB FieldName Rsrc;
SETNODEC FieldName Rsrc;
SETNODED FieldName Rsrc;
```

Transfer **ownership** of the node (currently in the **arena**) referenced by `Rsrc` into `FieldName` of the node in `RA`/`RB`/`RC`/`RD`.

* Destination child field must be `std::unique_ptr<BaseASTNode>` (or compatible).
* In **default/modern** builds, the **`Rsrc` handle is preserved** (non-owning) after the attach; in **legacy** mode it is cleared.

Errors: empty destination/source; field not node-settable; node already moved (not in arena).

> **Portable idiom (works in both modes):**
> If you need to keep a handle to the newly created node after attaching it as `NEXT`, do:
>
> ``` asm
> CREATE RC SequenceItemASTNode
> ...init RC...
> PUSH RC          // save handle
> SETNODEB NEXT RC  // attach (may clear RC in legacy mode)
> ```
>
> The saved stack handle remains valid either way.

---

### PUSHTOKEN / POPTOKEN

```asm
PUSHTOKEN [ADOPT|COPY];
POPTOKENA [ADOPT|COPY];
POPTOKENB [ADOPT|COPY];
POPTOKENC [ADOPT|COPY];
POPTOKEND [ADOPT|COPY];
```

* `PUSHTOKEN` snapshots the current **lexer token** (from the bound supplier) and pushes it onto an internal **pending seed stack** (mode: `ADOPT` or `COPY`).
* `POPTOKEN*` attaches the **top pending token** to the node in the selected register (`RA/RB/RC/RD`) using the chosen mode.

If no token supplier is set, `PUSHTOKEN` is a no-op. If there’s no pending token at `POPTOKEN*`, it’s a no-op.

---

### ENDTOKEN

```asm
ENDTOKENA;
ENDTOKENB;
ENDTOKENC;
ENDTOKEND;
```

Record the current **lexer token's location** as the closing location of the node in the selected register, beside the token it already carries. Put it in the action of the construct's closing keyword (`end`, `until`, `::`), or of a nonterminal whose lookahead is that keyword. The closing location is not a field: AST dumps and the AST contract never see it, and `bucle fmt` reads it to keep a comment written before the closer in front of it.

If no token supplier is set, or the register is empty, it's a no-op.

---

### LOGREG / LOGREGALL

```asm
LOGREG Reg [Reg] [Reg] [Reg];
LOGREGALL;
```

`LOGREG` logs one to four selected registers. The compiler stores the selection
as a bit mask (`RA=1`, `RB=2`, `RC=4`, `RD=8`) and the executor logs selected
registers in canonical order. `LOGREGALL` logs all four registers.

---

### LOG

```asm
LOG "message text";
LOG $;
LOG #;
LOG @;
```

Emit a log line at **Ops** level. The operand is a **Value** (quoted/bare or placeholder). Placeholders resolve via the host’s resolvers.

> Ensure your engine calls `setLogger(stream, LogLevel::Ops|Verbose)` and is built **without** `BUCHAR_ASTCOMPUTER_LOGGING_OFF`.

---

## 4) Common Patterns (source-order lists)

These idioms build a singly-linked list (`SequenceItemASTNode`) in **source order** using the stack for handles only.

### 4.1 Initialize `[head, tail]`

```asm
// assume RA holds the first payload node
CREATE RB SequenceItemASTNode;
SETNODEB ITEM RA;
PUSH RB;        // [head]
DUP;            // [head, tail=head]
```

### 4.2 Append one element (portable across attach modes)

Stack invariant before append: `[...] head, tail, item`

```asm
POP RA;                 // RA = item
POP RB;                 // RB = tail
POP RC;                 // RC = head
CREATE RD SequenceItemASTNode;   // RD = newTail
SETNODED ITEM RA;       // newTail.ITEM = item
SETNODEB NEXT RD;       // tail.NEXT = newTail
PUSH RC;                // [head]
PUSH RD;                // [head, newTail]
```

Repeat as needed; the top of stack remains `newTail`. When finished, **drop `tail`** (if you keep both `head, tail` on stack) so the caller receives only `head`.

---

## 5) Error Scenarios

* `PUSH R?` when `R?` is empty → runtime error.
* `POP R?` when stack is empty → runtime error.
* `CREATE R?, UnknownType` → runtime error.
* `SETx Field, Value` on a non-string field → runtime error.
* `SETx Field, #/$/@` when placeholder is unset → runtime error.
* `SETNODE*` to a non-node field → runtime error.
* `SETNODE*` on a node that was already moved from the arena → runtime error (“not in arena”).

Implementations should report the failing instruction op/position in diagnostics.

---

## 6) Implementation Notes

### 6.1 Handles & arena

* Registers and stack hold **raw pointers** (`BaseASTNode*`) to arena-owned nodes.
* `clear()` clears registers and stack and destroys all nodes by clearing the arena.

### 6.2 Token seeding

* `CREATE` can be configured with a **default token seed mode** (`None`, `CopyFull`, `CopyLocOnly`, `AdoptFull`).
* `PUSHTOKEN/POPTOKEN*` provide explicit, per-node token attachment control.

### 6.3 Placeholders (`#`, `$`, `@`)

* Treated as exact single tokens when **unquoted**. Resolved through host-supplied resolvers.
* If **quoted**, they are just literal `#`, `$`, `@`.

#### `$` --- Identifier placeholder

* It accepts and consumes the token representing an identifier.

#### `#` --- Number placeholder

* It accepts and consumes the token representing a number.

#### `@` --- String placeholder

* It accepts and consumes the token representing quoted string.

---

## 7) Mini Grammar (EBNF-ish)

```asm
Script        := { Stmt ';' } ;
Stmt          := Create | Push | Pop | Dup | Swap | Over
               | SetStr | SetNode | PushTok | PopTok | EndTok | Log
               | LogIndent | LogStack | LogReg | LogRegAll ;

Create        := 'CREATE' Reg TypeName ;
Push          := 'PUSH'   Reg ;
Pop           := 'POP'    Reg ;
Dup           := 'DUP' ;
Swap          := 'SWAP' ;
Over          := 'OVER' ;

SetStr        := ('SETA' | 'SETB' | 'SETC' | 'SETD') Field StrValue ;
SetNode       := ('SETNODEA' | 'SETNODEB' | 'SETNODEC' | 'SETNODED') Field Reg ;

PushTok       := 'PUSHTOKEN' [ 'ADOPT' | 'COPY' ] ;
PopTok        := ('POPTOKENA' | 'POPTOKENB' | 'POPTOKENC' | 'POPTOKEND') [ 'ADOPT' | 'COPY' ] ;
EndTok        := 'ENDTOKENA' | 'ENDTOKENB' | 'ENDTOKENC' | 'ENDTOKEND' ;

Log           := 'LOG' StrValue ;
LogIndent     := 'LOGINDENT' ('UP' | 'DOWN' | 'RESET' | Integer) ;
LogStack      := 'LOGSTACK' ;
LogReg        := 'LOGREG' Reg { Reg } ;
LogRegAll     := 'LOGREGALL' ;

Reg           := 'RA' | 'RB' | 'RC' | 'RD' ;
Field         := Identifier ;
TypeName      := Identifier ;
Identifier    := letter { letter | digit | '_' } ;

StrValue      := Placeholder | Quoted | Bare ;
Placeholder   := '#' | '$' | '@' ;
Quoted        := ('"' { any-but-quote } '"')
               | ('\'' { any-but-quote } '\'') ;
Bare          := { any-non-comma-non-semicolon-trimmed } ;
```

*(Whitespace allowed around tokens; case-sensitive identifiers. Quoted `"#"`/`"$"`/`"@"` are literals.)*

---

## 8) Quick Reference

| Instruction                | Meaning                              |                                           |
| -------------------------- | ------------------------------------ | ----------------------------------------- |
| `CREATE R? Type`          | Create node; put **handle** in `R?`  |                                           |
| `PUSH R?`                  | Move handle from `R?` to stack       |                                           |
| `POP R?`                   | Pop top handle into `R?`             |                                           |
| `DUP`                      | Duplicate top stack handle           |                                           |
| `SWAP`                     | Swap top two stack handles           |                                           |
| `OVER`                     | Duplicate 2nd stack handle to top    |                                           |
| `SETA Field Value`        | Set **string** field on node in `RA` |                                           |
| `SETB Field Value`        | Set **string** field on node in `RB` |                                           |
| `SETC Field Value`        | Set **string** field on node in `RC` |                                           |
| `SETD Field Value`        | Set **string** field on node in `RD` |                                           |
| `SETNODEA Field Rsrc`     | Attach node (owning) to `RA.Field`   |                                           |
| `SETNODEB Field Rsrc`     | Attach node (owning) to `RB.Field`   |                                           |
| `SETNODEC Field Rsrc`     | Attach node (owning) to `RC.Field`   |                                           |
| `SETNODED Field Rsrc`     | Attach node (owning) to `RD.Field`   |                                           |
| `PUSHTOKEN [ADOPT\|COPY]`  | Push current lexer token to pending seeds |                                           |
| `POPTOKENA [..]`           | Attach pending token to node in `RA` |                                           |
| `POPTOKENB [..]`           | Attach pending token to node in `RB` |                                           |
| `POPTOKENC [..]`           | Attach pending token to node in `RC` |                                           |
| `POPTOKEND [..]`           | Attach pending token to node in `RD` |                                           |
| `ENDTOKENA`..`ENDTOKEND`   | Record current token's location as the node's closing location |                                           |
| `LOG StrValue`             | Log a message (placeholders allowed) |                                           |
| `LOGINDENT [UP\|DOWN\|RESET\|<num>]`             | Increases/decreases/resets the level of logindentation  |                                           |
| `LOGSTACK`                 | Dumps a list of AST nodes stored in the stack |                                           |
| `LOGREG Reg [Reg] [Reg] [Reg]` | Log selected registers (one to four arguments) |                                           |
| `LOGREGALL`                | Dumps a list of AST nodes stored in all registers |                                           |

**Values for `SETx`/`LOG`:** `"text"`, `'text'`, `text`, `#`, `$`, `@`.

---

## 9) Changelog

* **v0.5**

  * Added `ENDTOKENA`..`ENDTOKEND`, which record a node's closing location
    (BUCLE/FMT-7).

* **v0.4**

  * Added the fourth register, `RD`, throughout the machine model.
  * Added `SETD`, `SETNODED`, and `POPTOKEND`.
  * Documented `LOGREG` support for one to four registers and `RD=8`.
  * Replaced the old `DUP`-based append example with the explicit
    `POP RC` / `CREATE RD` / `PUSH RC` / `PUSH RD` idiom used by current grammars.

* **v0.3**

  * Clarified **arena + non-owning handles** model.
  * Added `DUP`, `SWAP`, `OVER`, `LOG`.
  * Documented `PUSHTOKEN` / `POPTOKEN*`.
  * Specified **source-handle preservation** after `SETNODE*` (with note about legacy consuming mode).
  * Added robust, source-order list patterns.

* **v0.2**

  * Registers/stack described as owning (`unique_ptr`) — **obsolete** in favor of arena+handles.
