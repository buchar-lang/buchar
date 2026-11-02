<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST Computer — API Reference (v0.4)

The **AST Computer** is a tiny, register+stack VM used by the AST Assembler to create nodes, wire fields, and manage tokens. It uses an **arena** for ownership and treats registers/stack as **non-owning handles**.

---

## Headers & Types (overview)

```cpp
#include <bucle/compiler/frontend/ast/ast_computer.hpp>
#include <functional>
#include <memory>
#include <string>
#include <vector>

namespace bucle::ast {

enum class Register { RA, RB, RC, RD };

class BaseASTNode; // forward (owned in arena)

enum class TokenSeedMode {
    None,        // no token attached on CREATE
    CopyFull,    // copy full token on CREATE
    CopyLocOnly, // copy id/kind/loc only
    AdoptFull    // move/adopt token on CREATE
};

class ASTComputer {
public:
    // --- Logging -----------------------------------------------------
    enum class LogLevel : uint8_t { Error = 0, Ops = 1, Verbose = 2 };

    ASTComputer();

    void setLogger(std::ostream* os, LogLevel lvl = LogLevel::Ops) noexcept;
    void setLogLevel(LogLevel lvl) noexcept;
    void clearLogger() noexcept;

    // --- Language / Node creation -----------------------------------
    // Set once before first CREATE. Normalized to "lang::".
    void setLanguageKey(std::string langKey);
    const std::string& languagePrefix() const noexcept;

    // Create node into a register (handle). Uses default token mode.
    void create(Register reg, const std::string& nodeType);
    // Create with per-call token seed override.
    void create(Register reg, const std::string& nodeType, TokenSeedMode overrideMode);

    // --- Token plumbing ---------------------------------------------
    using TokenSupplier = std::function<bucle::lex::Token()>;

    void bindTokenSupplier(TokenSupplier s);
    void setDefaultCreateTokenMode(TokenSeedMode m);

    // One-shot override for the next CREATE (high priority).
    void seedNextCreateWithToken(bucle::lex::Token t, bool adopt = true);

    // Snapshot current token to pending seed stack.
    void pushToken(bool adopt = true);
    // Attach top pending seed to node in a register (adopt/copy).
    void popToken(Register r, bool adopt = true);
    // Record the current token's location as the node's closing location.
    void endToken(Register r);

    // --- Core stack machine -----------------------------------------
    void push(Register reg); // move handle from reg -> stack (reg cleared)
    void pop(Register reg);  // move handle from stack -> reg

    // Stack helpers (handles only)
    void dup();              // duplicate top handle
    void swap();             // swap top two handles
    void over();             // duplicate 2nd handle to top

    // --- Field setting ----------------------------------------------
    // String field set (dequotes if quoted).
    void setField(Register reg, const std::string& field, const std::string& value);

    // Owning attach: move the node referenced by `src` *from the arena*
    // into `dest.field` (unique_ptr). Source register handle is preserved
    // by default (non-owning), or cleared if legacy mode is enabled.
    void setField(Register dest, const std::string& field, Register src);
    void setNode (Register dest, const std::string& field, Register src); // same semantics; clarity alias

    // --- Logging utility from assembler ------------------------------
    void logMessage(const std::string& message);

    // --- Introspection / lifecycle ----------------------------------
    // Transfer ownership of the node referenced by the register *out* of the arena.
    std::unique_ptr<BaseASTNode> take(Register reg);

    // Non-owning peek of a register handle (may be nullptr).
    BaseASTNode* getRegister(Register reg) const;

    // Clear everything (registers, stack, arena).
    void clear() noexcept;
    // Clear pieces:
    void clearRegister(Register reg) noexcept;
    void clearStack() noexcept;

    // Helpers
    bool stackEmpty() const noexcept;
    std::size_t stackSize() const noexcept;
    bool empty(Register reg) const noexcept;

    // Optional: toggle legacy “consume source handle on attach” behavior.
    // Default is to *preserve* the handle after SETNODE/SETFIELD(dest<-src).
    void setPreserveHandleOnAttach(bool on) noexcept;

private:
    // ... (arena, stacks, internals not shown)
};

} // namespace bucle::ast
```

> **Note:** The concrete method set `setPreserveHandleOnAttach(bool)` is recommended and typically available in modern builds; if your tree does not yet expose it, the default behavior is **to preserve** the source handle after attach.

---

## Semantics

### Arena + handles

* All nodes created by `create()` are **owned by the arena**.
* **Registers** and the **stack** carry **non-owning handles** (`BaseASTNode*`) to arena nodes.
* `push()` moves a **handle** reg → stack (and clears the reg). `pop()` moves a **handle** stack → reg.

### Node creation & tokens

* `create(reg, type)` constructs `languagePrefix() + type` via `ASTNodeFactory`, stores a handle in `reg`, and (optionally) attaches a token according to:

  * the default mode (`setDefaultCreateTokenMode`), or
  * the one-shot override (`seedNextCreateWithToken`).
* `pushToken(adopt|copy)` snapshots the **current lexer token** (from `bindTokenSupplier`) to a pending stack; `popToken(R?, adopt|copy)` attaches the pending token to the node in that register.
* `endToken(R?)` records the current lexer token's location as the node's **closing location** (`BaseASTNode::getEndLoc`). It is not a field, so AST dumps never show it; the formatter reads it to keep a comment before the closer.

### Field setting

* `setField(reg, field, value)`:

  * Dequotes `'...'` / `"..."` if present (no escape processing).
  * Calls the node’s **string** setter for `field`.

* `setField(dest, field, src)` / `setNode(dest, field, src)`:

  * **Owning attach:** extracts the node referenced by `src` from the **arena** and moves it into `dest.field` (expects a `unique_ptr<...>` child field).
  * **Source handle behavior (default):** the `src` register **remains a non-owning handle** to the attached node (intuitive for list building).
  * **Legacy/strict mode:** if enabled via `setPreserveHandleOnAttach(false)`, `src` is **cleared** after attach.

> If you attempt to attach the **same node twice**, the second attempt will fail with an error like “child not in arena (already moved)”.

### Logging

* `logMessage(text)` writes at **Ops** level if a logger is bound (`setLogger`) and logging is compiled in (not `BUCHAR_ASTCOMPUTER_LOGGING_OFF`).

### Lifecycle

* `clear()` clears registers, stack, and arena (destroying all nodes).
* `take(reg)` transfers ownership **out of the arena** for the node referenced by `reg`. Returns `nullptr` if not found (e.g., already moved into a parent or already taken).

---

## Exceptions (thrown as `std::runtime_error`)

* `push()` with empty register.
* `pop()` with empty stack.
* `create()` without language key set, or for unknown node type.
* `setField(reg, field, value)` with empty `reg`, unknown field, or incompatible setter.
* `setField/ setNode(dest, field, src)` with empty dest or src; non-node field; child not found in arena (already moved).
* Token ops: missing supplier (quiet no-op for `pushToken`), or invalid attach target.
* Stack helpers: `dup()` on empty stack; `swap()/over()` when stack has < 2 elements.

---

## Usage Patterns

### A) Source-order list with explicit `head` and `tail`

**Goal:** build a `SequenceItemASTNode` chain in source order, keeping `head` on stack and updating `tail`.

```asm
; first element in RA
CREATE RB SequenceItemASTNode
SETNODEB ITEM RA
PUSH RB         ; [head]
DUP             ; [head, tail=head]

; append step (stack before: [... head, tail, item])
POP RA          ; RA = item
POP RB          ; RB = tail
POP RC          ; RC = head
CREATE RD SequenceItemASTNode   ; RD = newTail
SETNODED ITEM RA                ; newTail.ITEM = item
SETNODEB NEXT RD                ; tail.NEXT = newTail
PUSH RC         ; [head]
PUSH RD         ; [head, newTail]
```

When done, drop `tail` so only `head` is returned to the caller.

### B) Token seeding around CREATE

```cpp
machine.bindTokenSupplier( [&lexer]{ return lexer.currentToken(); } );
machine.setDefaultCreateTokenMode(TokenSeedMode::CopyLocOnly);

// or per-node override
machine.seedNextCreateWithToken(myTok, /*adopt=*/true);
machine.create(Register::RA, "MyNode", TokenSeedMode::AdoptFull);
```

### C) Diagnostic logging from assembler

```asm
LOG "Building const block…";
```

Ensure `setLogger(&std::cout, ASTComputer::LogLevel::Ops)` is set and logging compiled in.

---

## Migration notes (pre-arena → arena)

* **Old model:** registers/stack owned `unique_ptr` directly.
* **New model (recommended):** arena owns nodes; registers/stack are **handles**.
* `setNode/ setField(dest<-src)` now move **from the arena** into the parent.
  To keep a handle around for list appends, either:

  * rely on the **default preserved-handle** behavior, or
  * `PUSH` the handle **before** `SETNODE` (portable across both behaviors).

---

## Minimal example

```cpp
ASTComputer m;
m.setLogger(&std::cout, ASTComputer::LogLevel::Ops);
m.setLanguageKey("pascalli::");

m.create(Register::RA, "NumberASTNode");
m.setField(Register::RA, "value", "3.14");

m.create(Register::RB, "ConstDeclarationItemASTNode");
m.setNode (Register::RB, "VALUE", Register::RA);  // RB.VALUE <- (Number 3.14)

// RB now references the item node; RA may be null (legacy) or preserved (modern).
```

---

This document reflects the **arena + handles** implementation and the four-register instruction set (token plumbing, `DUP/SWAP/OVER`, `LOG`) used by BUCLE's AST Assembler.
