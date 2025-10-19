# Chain AST Nodes Using the AST Assembler

This how-to explains the two canonical ways to build **linked lists** of AST nodes in grammar syntax files using the AST Assembler:

* **Reverse-order (prepend) chaining** — simplest; each new element becomes the **new head**.
* **Source-order (append) chaining** — keeps the list in the **same order** as the source code; uses a **tail** handle.

It also shows reliable stack invariants, portable idioms, and small, drop-in snippets you can paste into your grammar rules (right after terminals/nonterminals).

---

## Prereqs (mental model)

* Nodes are **owned** by an internal **arena**.
* **Registers** `RA/RB/RC` and the **stack** carry **non-owning handles** (raw pointers).
* `CREATE` makes a node (owned by the arena) and places a **handle** in a register.
* `SETNODE*` **moves ownership** of the source node **from the arena** into the parent’s child field (`unique_ptr<...>`).
  By default, the **source register handle is preserved** (non-owning) after the attach. Some legacy builds consume (clear) it; see the “portable attach” idiom below.

Useful stack helpers:

* `DUP` — duplicate the top handle.
* `SWAP` — swap the top two handles.
* `OVER` — duplicate the second handle to the top.
* `LOG "text"` — print to the AST Computer’s log (if enabled).

---

## Your list node shape

All examples assume a conventional list cell:

``` asm
SequenceItemASTNode
  - ITEM : node (child)
  - NEXT : SequenceItemASTNode (child)
```

You’ll see these set with:

``` asm
SETNODE? ITEM, Rsrc
SETNODE? NEXT, Rsrc
```

---

## A) Reverse-order chaining (prepend)

**When to use:** you don’t care about preserving source order (or you’ll reverse later). This is the shortest, most robust pattern.

### Algorithm (prepend)

1. For the **first** element:

   * Build the item node (the payload produced by the subrule).
   * Create a list cell; set `ITEM = payload`; `PUSH` it as the **head**.

2. For **each next** element:

   * Pop the **old head**.
   * Create a **new head**; set `ITEM = payload`, `NEXT = oldHead`.
   * `PUSH` the new head.

### Minimal snippet (drop-in, append)

```ebnf
<items> =
  <payload> : {
    POP RA;                                // RA = first payload
    CREATE RB, SequenceItemASTNode;        // RB = head
    SETNODEB ITEM, RA;
    PUSH RB                                 // [head]
  }
  [ <payload> : {
    POP RA;                                // RA = next payload
    POP RB;                                // RB = old head
    CREATE RC, SequenceItemASTNode;        // RC = new head
    SETNODEC ITEM, RA;
    SETNODEC NEXT, RB;
    PUSH RC                                 // [new head]
  } ];
```

**Result:** the chain is in **reverse** of the input order.

---

## B) Source-order chaining (append with tail)

**When to use:** you need the list in **the same order** as the source code.

We maintain **two handles on the stack**:

* **head** (bottom)
* **tail** (top)

### Invariant during repetition

* Between items, the **top of stack** holds **both**: `[..., head, tail]`.

### Algorithm (append)

1. **Initialize** with the first element:

   * Build first cell as `head`.
   * `PUSH head; DUP` so the top of stack becomes `[head, head]` (tail=head).

2. **Append** each subsequent element (portable pattern):

   * You have `[..., head, tail]` on the stack and the next **payload** in `RA`.
   * Create `newTail`, set `newTail.ITEM = payload`.
   * **PUSH `newTail`** (keep a handle regardless of legacy/modern attach mode).
   * `SETNODE tail.NEXT = newTail`.
   * Now the pushed `newTail` is still on top → it becomes the new **tail**.
   * Ensure the **head** stays below tail (use `OVER`, `SWAP` if needed).

### Minimal snippet (drop-in)

```ebnf
<items> =
  <payload> : {
    POP RA;                                  // RA = first payload
    CREATE RB, SequenceItemASTNode;          // RB = head
    SETNODEB ITEM, RA;
    PUSH RB;                                 // [head]
    DUP;                                     // [head, tail=head]
  }
  [ <payload> : {
    POP RA;                                  // RA = next payload
    POP RB;                                  // RB = tail
    CREATE RC, SequenceItemASTNode;          // RC = newTail
    SETNODEC ITEM, RA;                       // newTail.ITEM = payload

    PUSH RC;                                 // save handle to newTail (portable)
    SETNODEB NEXT, RC;                       // tail.NEXT = newTail

    ; Optional: ensure [head, newTail] on stack.
    ; If your parser inserts extra pushes/pops, use SWAP/OVER as needed.
  } ]
  : {
    POP RB;                                  // drop tail; leave [head]
  };
```

**Result:** the chain is in **source order**.

> **Why the `PUSH RC` before `SETNODEB NEXT, RC`?**
> In legacy builds the attach may clear the source register; pushing first keeps a handle alive, so the algorithm works in both behaviors.

---

## C) Portable attach idiom (works in all builds)

When you need to keep a handle to the node you’re attaching (e.g., new tail), **always push before attach**:

```asm
PUSH Rsrc
SETNODE? NEXT, Rsrc
```

* In **modern builds** (source handle preserved): you now have *two* handles (reg + stack). You can ignore the register or reuse it.
* In **legacy** (source handle cleared): the stack copy is the one you keep.

---

## D) Example: `const` block in source order

```ebnf
<constdeclarationitem> =
  <identifier> '=' <number> ';' : {
    POP RA; POP RB;                         // RA=value, RB=ident
    SETB role, declaration;
    CREATE RC, ConstDeclarationItemASTNode; // RC=item
    SETNODEC IDENT, RB;
    SETNODEC VALUE, RA;
    PUSH RC                                 // [item]
  }
;

<constdeclaration> =
  'const' : {
    CREATE RA, ConstDeclarationBlockASTNode;
    PUSH RA                                  // [block]
  }
  <constdeclarationitem> : {
    POP RA;                                  // RA = first item
    CREATE RB, SequenceItemASTNode;          // RB = head
    SETNODEB ITEM, RA;
    PUSH RB; DUP                             // [block, head, tail=head]
  }
  [ <constdeclarationitem> : {
    POP RA; POP RB;                          // RA=item, RB=tail
    CREATE RC, SequenceItemASTNode;          // RC=newTail
    SETNODEC ITEM, RA;

    PUSH RC;                                 // portable keep
    SETNODEB NEXT, RC;                       // tail.NEXT = newTail
  } ]
  : {
    POP RB; POP RC;                          // drop tail, pop head -> RC
    POP RA;                                  // RA = block
    SETNODEA CONSTANTS, RC;                  // block.CONSTANTS = head
    PUSH RA                                  // [block]
  }
;
```

---

## E) Example: variables list (reverse order)

If source order isn’t important for identifiers, prepend:

```ebnf
<variablessequence> =
  <identifier> : {
    POP RA; SETA role, 'declaration';
    CREATE RB, SequenceItemASTNode;          // head
    SETNODEB ITEM, RA;
    PUSH RB
  }
  [ ',' <identifier> : {
    POP RA; SETA role, 'declaration';
    POP RB;                                   // old head
    CREATE RC, SequenceItemASTNode;           // new head
    SETNODEC ITEM, RA;
    SETNODEC NEXT, RB;
    PUSH RC
  } ];
```

To switch to source order, just convert it to the **head/tail** pattern above.

---

## F) Debugging with `LOG`

You can sprinkle `LOG` to verify your invariants:

```asm
LOG "init [head, tail]";
LOG "append: have [head, tail, item]";
```

Make sure the AST Computer has logging enabled (e.g., `setLogger(&std::cout, Ops)`).

---

## G) Pitfalls & fixes

* **“PUSH from empty R?”**
  You tried to push a register you already cleared (or never filled). Recheck the sequence; add `LOG` to confirm the control flow.
* **“SETNODE dest empty / src empty”**
  Wrong register popped or a missing push. Verify you’re popping in the same order you pushed.
* **“child not in arena (already moved?)”**
  You tried to attach a node **twice**; once it’s a child, it’s no longer in the arena. Use the **portable attach** idiom if you need to keep a handle for later.
* **Order flipped**
  You used the prepend pattern. Switch to the head/tail append pattern.

---

## H) Cheatsheet

* **Prepend (reverse order):**

  * First: `head := cell(item)` → `PUSH head`
  * Next: `oldHead := POP; newHead := cell(item); newHead.NEXT = oldHead; PUSH newHead`

* **Append (source order):**

  * Init: `head := cell(item); PUSH head; DUP` → `[head, tail=head]`
  * Append: `tail := POP; newTail := cell(item); PUSH newTail; tail.NEXT = newTail`
  * Finish: `POP tail` (leave `head`)

* **Portable attach:** `PUSH Rsrc; SETNODE? NEXT, Rsrc`

With these patterns, your grammar snippets remain short, local to the rule nodes, and resilient across engine configurations.
