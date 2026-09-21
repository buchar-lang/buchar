<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Chain AST Nodes Using the AST Assembler

This how-to explains the two canonical ways to build **linked lists** of AST nodes in grammar syntax files using the AST Assembler:

* **Reverse-order (prepend) chaining** — simplest; each new element becomes the **new head**.
* **Source-order (append) chaining** — keeps the list in the **same order** as the source code; uses a **tail** handle.

It also shows reliable stack invariants, portable idioms, and small, drop-in snippets you can paste into your grammar rules (right after terminals/nonterminals).

---

## Prereqs (mental model)

* Nodes are **owned** by an internal **arena**.
* **Registers** `RA/RB/RC/RD` and the **stack** carry **non-owning handles** (raw pointers).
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
SETNODE? ITEM Rsrc
SETNODE? NEXT Rsrc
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
    CREATE RB SequenceItemASTNode;        // RB = head
    SETNODEB ITEM RA;
    PUSH RB                                 // [head]
  }
  [ <payload> : {
    POP RA;                                // RA = next payload
    POP RB;                                // RB = old head
    CREATE RC SequenceItemASTNode;        // RC = new head
    SETNODEC ITEM RA;
    SETNODEC NEXT RB;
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
   * `PUSH head; DUP` so the stack becomes `[head, tail=head]`.

2. **Append** each subsequent element:

   * Pop the payload into `RA`, the old tail into `RB`, and the head into `RC`.
   * Create `newTail` in `RD`, then set `newTail.ITEM = payload`.
   * Set `tail.NEXT = newTail`.
   * Push `RC` and `RD` to restore `[head, newTail]`.

### Minimal snippet (drop-in)

```ebnf
<items> =
  <payload> : {
    POP RA;                                  // RA = first payload
    CREATE RB SequenceItemASTNode;          // RB = head
    SETNODEB ITEM RA;
    PUSH RB;                                 // [head]
    DUP;                                     // [head, tail=head]
  }
  [ <payload> : {
    POP RA;                                  // RA = next payload
    POP RB;                                  // RB = tail
    POP RC;                                  // RC = head
    CREATE RD SequenceItemASTNode;          // RD = newTail
    SETNODED ITEM RA;                       // newTail.ITEM = payload
    SETNODEB NEXT RD;                       // tail.NEXT = newTail
    PUSH RC;                                 // [head]
    PUSH RD;                                 // [head, newTail]
  } ]
  : {
    POP RB;                                  // drop tail; leave [head]
  };
```

**Result:** the chain is in **source order**.

The fourth register makes the append invariant explicit: `RC` carries the
existing head while `RD` carries the new tail. No stack-preservation workaround
is needed during the append step.

---

## C) Portable attach idiom (works in all builds)

When you need to keep a handle to the node you’re attaching (e.g., new tail), **always push before attach**:

```asm
PUSH Rsrc
SETNODE? NEXT Rsrc
```

* In **modern builds** (source handle preserved): you now have *two* handles (reg + stack). You can ignore the register or reuse it.
* In **legacy** (source handle cleared): the stack copy is the one you keep.

---

## D) Example: `const` block in source order

```ebnf
<constdeclarationitem> =
  <identifier> '=' <number> ';' : {
    POP RA; POP RB;                         // RA=value, RB=ident
    SETB role declaration;
    CREATE RC ConstDeclarationItemASTNode; // RC=item
    SETNODEC IDENT RB;
    SETNODEC VALUE RA;
    PUSH RC                                 // [item]
  }
;

<constdeclaration> =
  'const' : {
    CREATE RA ConstDeclarationBlockASTNode;
    PUSH RA                                  // [block]
  }
  <constdeclarationitem> : {
    POP RA;                                  // RA = first item
    CREATE RB SequenceItemASTNode;          // RB = head
    SETNODEB ITEM RA;
    PUSH RB; DUP                             // [block, head, tail=head]
  }
  [ <constdeclarationitem> : {
    POP RA; POP RB; POP RC;                  // RA=item, RB=tail, RC=head
    CREATE RD SequenceItemASTNode;          // RD=newTail
    SETNODED ITEM RA;
    SETNODEB NEXT RD;                       // tail.NEXT = newTail
    PUSH RC; PUSH RD                         // [block, head, newTail]
  } ]
  : {
    POP RB; POP RC;                          // drop tail, pop head -> RC
    POP RA;                                  // RA = block
    SETNODEA CONSTANTS RC;                  // block.CONSTANTS = head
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
    POP RA; SETA role 'declaration';
    CREATE RB SequenceItemASTNode;          // head
    SETNODEB ITEM RA;
    PUSH RB
  }
  [ ',' <identifier> : {
    POP RA; SETA role 'declaration';
    POP RB;                                   // old head
    CREATE RC SequenceItemASTNode;           // new head
    SETNODEC ITEM RA;
    SETNODEC NEXT RB;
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

  * Init: `head := cell(item); PUSH head; DUP` -> `[head, tail=head]`
  * Append: `item := POP; tail := POP; head := POP; RD := cell(item); tail.NEXT = RD; PUSH head; PUSH RD`
  * Finish: `POP tail` (leave `head`)

* **Portable attach:** `PUSH Rsrc; SETNODE? NEXT Rsrc`

With these patterns, your grammar snippets remain short, local to the rule nodes, and resilient across engine configurations.
