<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How-To: Write a Language Grammar for BucharDK

This guide shows how to author grammar files, attach semantic actions (AST Assembler), and use proven idioms for lists, precedence, and disambiguation.

---

## 1) Skeleton of a grammar file

```bnf
// Minimal example
<start> = <stmt_list> '.' ;

<stmt_list> = <stmt> [';' <stmt>]* ;

<stmt> = $ <stmt_tail> ;
<stmt_tail> = '=' <expr> : { }  // make AssignNode
            , "(" [ <expr> ["," <expr>]* ]? ")" : { }  // make CallNode
            ;

<expr>   = <term> [ <add_tail> ]* ;
<add_tail> = '+' <term> : { }  // make Add
           , '-' <term> : { }  // make Sub
           ;
<term>   = <factor> [ <mul_tail> ]* ;
<mul_tail> = '*' <factor> : { }  // make Mul
           , '/' <factor> : { }  // make Div
           ;
<factor> = $ : { }  // make VarNode
         , # : { }  // make NumberNode
         , "(" <expr> ")" ;
```

### Notes

* Nonterminals in `<angle>`; terminals in single or double quotes.
* Placeholders: `$` (identifier), `#` (number), `@` (string), `&` (character).
* A comma separates whole rule bodies. A bracketed group contains a sequence,
  so put a choice in a separate rule, such as `<add_tail>`, and repeat that
  rule. Unquoted parentheses do not group terms; `'('` and `')'` match source
  parentheses.
* Left-factor shared prefixes: `<stmt>` consumes the identifier once, then
  `<stmt_tail>` chooses between `=` and `(`. The parser does not rewind a
  consumed identifier to try another alternative.
* Attach assembler with `: { … }` after the factor or group whose success should trigger it.
* The empty actions mark insertion points; this skeleton checks syntax and
  builds no AST. Fill in node creation, fields, and operand stack operations
  for your AST. The [arithmetic starter](../../examples/bulab/01_arithmetic/arithmetic.bgsyn)
  shows complete actions that build a tree.
* With the default number lexer, separate a statement's final number from the
  terminating dot: `x = 1 .` keeps `.` from becoming part of the number.

---

## 2) Optional vs repetition — choose the right tool

### 2.1 Optional one time

```bnf
<maybe_args> = [ "(" <expr> ["," <expr>]* ")" ]? ;
```

### 2.2 Zero or more

```bnf
<items> = "(" <item> [ "," <item> ]* ")" ;
```

### 2.3 One or more

```bnf
<items1p> = "(" <item> [ "," <item> ]+ ")" ;
```

### 2.4 Explicit empty alternative

```bnf
<maybe> = <something> , empty ;
```

Use `empty` when you want to put an action *only* on the empty choice.

---

## 3) Where to place assembler actions

* **On a terminal or nonterminal** when the action logically belongs to *that atom’s* successful match (e.g., “on reading the identifier, make an `IdentifierNode`”).

* **On a bracketed group** when the action should run once after the whole group completes (or immediately if skipped).
  Examples:

  * finalize list construction,
  * close scope,
  * emit “call finished”.

* **Per iteration in a loop (`*`/`+`)**: put the action on the **last inner factor** inside the group (e.g., on the comma or the closing delimiter).

### Example: building a comma-separated list in source order

```bnf
<arg_list> =
  "("
    <expr> : {
      CREATE RB SequenceItemASTNode;
      SETNODEB ITEM RA;     // RA = ExprNode from inner action
      PUSH RB;              // stack: [head]
      DUP;                  // stack: [head, tail=head]
    }
    [ "," <expr> : {
        POP RA;                 // RA = ExprNode
        POP RB;                 // RB = tail
        POP RC;                 // RC = head
        CREATE RD SequenceItemASTNode;
        SETNODED ITEM RA;       // newTail.ITEM = Expr
        SETNODEB NEXT RD;       // tail.NEXT = newTail
        PUSH RC;                // stack: [head]
        PUSH RD;                // stack: [head, newTail]
      }
    ]*
  ")"
  : { LOG "list done"; } ;
```

* Inner actions create/append nodes.
* The outer group action runs once on exit.

---

## 4) Disambiguation patterns

### 4.1 Variable vs call (no unlimited tails)

```bnf
<afteridentargs> = [ "(" <expr> ["," <expr>]* ")" ]? ;
<identifier>     = $ <afteridentargs> ;
```

Rejects `f()( )` chains while still allowing a single `f(...)`.

### 4.2 Dangling else (typical)

Factor your rules so the preferred association is structurally forced, or use a group with an explicit `empty` on the unwanted branch.

---

## 5) Expression precedence (classic pattern)

```bnf
<expr>   = <sum> ;
<sum>    = <prod> [ <sum_tail> ]* ;
<sum_tail> = '+' <prod> : { }  // make add
           , '-' <prod> : { }  // make sub
           ;
<prod>   = <un> [ <prod_tail> ]* ;
<prod_tail> = '*' <un> : { }  // make mul
            , '/' <un> : { }  // make div
            ;
<un>     = '-' <un> : { }  // make neg
         , <primary> ;
<primary>= # : { }  // make Number
         , $ : { }  // make Var
         , "(" <expr> ")" ;
```

Each tail rule chooses one operator and its right operand; the enclosing loop
repeats that choice. Put node-construction code after the right operand in each
tail alternative to combine it with the left-hand tree built so far. This gives
left associativity: `8 - 3 - 2` builds `(8 - 3) - 2`. Fill the empty action blocks
with your AST construction code, and attach leaf actions to `#` and `$` as needed.

---

## 6) File hygiene & structure

* Put one grammar per file; keep `<start>` at the top for readability.
* Use small nonterminal names (`<expr>`, `<term>`, `<factor>`, `<args>`, …).
* Prefer `[…] ?/*/+` over implicit cycles when clarity matters.
* Use `empty` to document an epsilon branch explicitly (especially when you need an action only on the empty path).

---

## 7) Debugging your grammar

* Turn on printing to verify your graph:

  * The expected shapes:

    * Optional `?` → `entry --alt--> e(out)` and `last --next--> e(out)`
    * Star `*`     → `last --next--> entry` and `entry --alt--> e(out)`
    * Plus `+`     → `last --next--> entry` and `last --alt--> e(out)`
* With `optPrintCode = true`, confirm that actions are attached to the intended nodes (look for `: { … }` snippets in the dump).

---

## 8) Interfacing with your target lexer

* Every `'terminal'` is interned in the **TerminalCatalog** with a stable `TokenId` before code generation/parse.
* Placeholders `#/$/@/&` match number, identifier, string, and character token
  classes respectively; configure the lexer to emit the classes your grammar uses.
* If you need token payloads in AST nodes, use the **AST Assembler** token seeding/resolvers (`PUSHTOKEN/POPTOKEN*`, or default seed mode on `CREATE`).

### 8.1 State the program lexer in the grammar: `#lexer`

A grammar may state the lexer that reads its programs - case sensitivity,
strings, comments - with `#lexer` lines, in the vocabulary of a manifest's
`generator.lexer.spec`:

```text
#lexer identifiersCaseSensitive false
#lexer delimiter {"id":"TK_STRING","name":"TK_STRING","open":"'","close":"'"}
#lexer delimiter {"id":"TK_BLOCKTEXT","name":"TK_BLOCKCOMMENT","open":"(*","close":"*)","isComment":true,"allowNesting":true}
```

* The lexer keeps these lines aside, as it does `#include`, so the rules never
  see them; they may stand anywhere, including in an included module.
* A key they state replaces the manifest's; delimiter lines, if any, replace
  the manifest's delimiters as a whole. Every reader of the grammar - `bucle
  gen` and the dynamic `lex`, `parse` and `compile` - applies them the same
  way, so the generated and the interpreting lexers agree.
* An unknown key or member, a value of the wrong type, or a key stated twice is
  refused at its line.

`bulab`, which reads grammars with no manifest at all, documents the keys in
full: [`../cli/bulab.md`](../cli/bulab.md).

---

## 9) Practical checklist

* [ ] `<start>` defined
* [ ] Ambiguities either intentional or factored out
* [ ] Optional/repetition expressed with `?/*/+` as intended
* [ ] All terminals present in **TerminalCatalog**
* [ ] Actions placed on the **node** that represents the desired completion point
* [ ] Lists build in **source order** (use proven list idioms)
* [ ] Dumps match mental model; cycles and exits look right

---

## 10) FAQ

**Q: I put `: { … }` after a `[…] *` and it ran only once.**
A: That’s correct — group actions on `*`/`+/?` are attached to the **exit**. For per-iteration work, put the action on a node **inside** the group (e.g., the comma, or the item).

**Q: Can I allow either arguments or nothing and still run a “finalize” action?**
A: Yes. Use `[…] ? : { finalize }`. The action runs for the **skip** *and* for the **taken** path.

**Q: How do I run something only when the branch is empty?**
A: Use `empty : { … }` as a distinct alternative and place the action there.
