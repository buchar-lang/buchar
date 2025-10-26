# BucharDK Grammar Language (BNF) — Reference (v0.4)

A compact, declarative grammar notation used by **SyntaxParser** to build an NFA-like rule graph (**TNode**/**TRule**) and to hook tiny **AST Assembler** snippets that construct the final AST via the **ASTComputer**.

---

## 1) Lexical conventions (the grammar *meta*-language)

* **Nonterminal**: `<name>`
* **Terminal (literal)**: `'spelling'` (single quotes)
* **Placeholders** (match a *class* of tokens from the target lexer):

  * `#`  → number token (e.g., `TK_NUMBER`)
  * `$`  → identifier token (e.g., `TK_IDENTIFIER`)
  * `&`  → string/quoted token (e.g., `TK_STRING`)
* **Alternation**: `,`  (read “or”)
* **Sequencing**: whitespace (write items next to each other)
* **Rule assignment**: `=`
* **Rule terminator**: `;` (regular) or `.` (also allowed; typically the last rule)
* **Optional group**: `[ … ]` with **postfix quantifiers**:

  * `[…] ?`  → zero or one
  * `[…] *`  → zero or more
  * `[…] +`  → one or more
  * **Bare `[…]`** uses a parser option (see §4.4). Default: **`*`** for backward compatibility.
* **Explicit epsilon**: `empty` (a keyword) — chooses the empty path directly.
* **Assembler snippet** (semantic action) after any *factor* or *group*:
  `: { … assembler … }`

> The grammar file is tokenized by a fixed **SYNTAX** lexer (see `makeSyntaxSpec()`).

---

## 2) Abstract model built by the SyntaxParser

The parser compiles each rule into a linked, NFA-like graph of **TNode**:

```cpp
struct TNode {
  std::shared_ptr<TNode> nextNode;  // sequence edge (“then”)
  std::shared_ptr<TNode> altNode;   // alternative/skip/exit edge
  buchar::lex::TokenId terminalId;  // TK_EMPTY (epsilon), TK_NONTERM, or a real terminal id
  std::string terminalLexeme;       // debug spelling for terminals
  PRule nonterminalSymbol;          // non-null if TK_NONTERM
  assembler::Program codeIR;        // compiled AST Assembler for this node
  std::string codeRaw;              // optional raw code (for dumps)
  NodeOrigin origin;                // file/line/source info
};

struct TRule {
  std::string ruleName;
  std::shared_ptr<TNode> inputNode; // entry of the rule graph
  std::shared_ptr<TRule> nextRule;  // singly-linked list of rules
  NodeOrigin origin;
};
```

Semantics:

* **Sequence** wires with `nextNode`.
* **Alternation / choice / skip** wires with `altNode`.
* **Epsilon** is a node with `terminalId == TK_EMPTY`.
* Graphs may contain **cycles** (e.g., for `*` and `+`).

---

## 3) Factor kinds and how they compile

A **factor** is one of:

1. **Terminal**: `'spelling'`
   Creates a terminal node with a stable TokenId looked up/registered in the **TerminalCatalog**.

2. **Nonterminal**: `<name>`
   Creates a nonterminal node pointing to the named **TRule** (forward references allowed).

3. **Placeholder**: `#` `$` `&`
   Creates a node that matches the respective token class.

4. **Grouped expression**: `[ Term ]` with optional postfix `?/*/+`

   * **`?`** → an optional branch (entry **alt** to `out-ε`, taken path `last → out-ε`)
   * **`*`** → loop (`last →next entry`), skip (`entry →alt out-ε`)
   * **`+`** → loop or exit (`last →next entry` and `last →alt out-ε`)
   * **Bare `[]`** uses the configurable default (see §4.4).

5. **Explicit epsilon**: `empty`
   Creates a TK_EMPTY node.

Each factor or group may carry an **Assembler** snippet via `: { … }`.

---

## 4) Assembler attachment and execution timing

### 4.1 Where can I attach code?

* After **terminal**, **nonterminal**, or **placeholder**:

  ```bnf
  <ident> = $ : { CREATE RA IdentifierASTNode; SETA name $; };
  ```

  The snippet is compiled and stored on **that node**.

* After a **group** (`[ … ]`, with or without `?/*/+`):
  the snippet is attached to the **group’s exit node** (the out-epsilon for `?/*/+`, or the group’s last node for “exactly-one” grouping).

* After **empty**:
  the snippet is stored on that epsilon node.

### 4.2 When does the code run?

* **Node-success event**: When the runtime parser (your CodeParser) **successfully matches** a node and follows its success edge, its snippet (if any) is executed on the **ASTComputer** *before* traversing onward.

* For **groups**:

  * `[…] ? : { … }` runs **once** whether the group is **skipped** or **taken** (fires at exit).
  * `[…] * : { … }` runs **once on exit** from the repetition (or immediately for zero iterations).
  * `[…] + : { … }` runs **once on exit** (never zero iterations).
  * To do **per-iteration** work, put the snippet on the **last inner factor** (e.g., the closing `')'`).

* For **`empty : { … }`**: runs iff that epsilon alternative is chosen.

### 4.3 ASTComputer recap

The **ASTComputer** is a tiny, register+stack machine with an owning arena. Snippets use opcodes like `CREATE`, `SETNODE*`, `PUSH/POP`, etc., to build the AST in place. See *AST Assembler — Instruction Set* for details.

Typical lifecycle during parsing:

1. Match a node in the grammar graph.
2. If the node carries `codeIR`, execute it on the ASTComputer (using the currently bound resolvers for `#/$/&`, token seeding modes, etc.).
3. Follow `nextNode` (success) or `altNode` (chosen alternative/skip) as dictated by the parse.

### 4.4 Default meaning of bare `[…]`

Parser option:

```cpp
enum class BracketDefault { Star, Optional, ExactlyOne };
// default for backward compatibility:
BracketDefault bracketDefault_ = BracketDefault::Star;

// API
void SyntaxParser::setBracketDefault(BracketDefault);
```

* **Star**: `[…]` ≡ `[…] *`
* **Optional**: `[…]` ≡ `[…] ?`
* **ExactlyOne**: `[…]` is just grouping (no epsilon or loop)

---

## 5) Examples

### 5.1 Disambiguating identifier vs. call

```bnf
<afteridentargs>  = [ "(" <identifier> ["," <identifier>]* ")" ]? ;
<identifier>      = "f" <afteridentargs> ;
<start>           = <identifier> [';' <identifier>]* '.' ;
```

* Only **zero or one** argument list is allowed after `f`.
* The `*` on the final bracket makes the tail `; id` list.

### 5.2 Explicit empty alternative

```bnf
<maybe_args>      = "(" <identifier> ["," <identifier>]* ")" , empty ;
```

Equivalent to `[…] ?` but explicit. `empty : { … }` actions fire only on the empty branch.

### 5.3 Per-iteration action in a list

```bnf
<args> = "(" <expr> [ "," <expr> : { LOG "next item"; } ]* ")" 
       : { LOG "done list"; } ;
```

* The inner `:{…}` runs each time a comma+item is consumed.
* The outer `:{…}` runs once when the group exits.

---

## 6) Rule structure & file format

* Each rule:

  ```bnf
  <name> = Expression ;
  ```

  or ends with `.` (equivalent terminator).

* The **start rule** is `<start>`. A forward declaration is created automatically; the definition must appear.

* Multiple files and includes are handled by the **LexerEngine** include paths; `NodeOrigin` records file/line for diagnostics and dumps.

---

## 7) Diagnostics & printing

* **Undefined nonterminals** are reported after parsing the file.
* The `PrintRules/PrintNodes` utilities pretty-print the rule graph and show:

  * node ids `[nX]`,
  * terminal spellings (`'foo'`),
  * nonterminals (`[name]`),
  * `e` for epsilon, and
  * cycles/links (`-> … (cycle)`).
* With `optPrintCode=true`, a one-line snippet of attached assembler is displayed next to nodes.

---

## 8) Runtime interaction with the target lexer

* Terminals `'spelling'` are interned/registered via **TerminalCatalog** (stable `TokenId`).
* Placeholders `#/$/&` rely on the target **CodeParser** / **LexerEngine** to accept the corresponding token classes.
* Snippets may use token seeding / resolvers to copy/adopt token data into AST nodes.

---

## 9) Reserved words and tokens (grammar language)

`< > ' ' = ; , [ ] ? * + empty : { }` and the placeholder atoms `# $ &` are reserved by the grammar language.

---

## 10) Versioning

This document describes **v0.4** of the BucharDK grammar language, introducing:

* Postfix quantifiers `?/*/+` for bracketed groups,
* `empty` keyword,
* Group-exit attachment rule for assembler snippets,
* Configurable default for bare `[…]`.
