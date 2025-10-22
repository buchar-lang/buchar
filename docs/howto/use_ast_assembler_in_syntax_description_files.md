# How‑To: Use the AST Assembler during Parsing

This walkthrough shows how a parser can wire AST fragments using the assembler engine and **placeholders** for current tokens.

## 1) Setup

```cpp
registerArithmeticNodes();
ASTComputer machine;
ASTAssemblerEngine engine(machine);

// Hook placeholders to the parser state
// for parsing numbers
engine.bindHashResolver([&parser]{ return parser.currentIdentifier(); });
// for parsing identifiers
engine.bindDollarResolver([&parser]{ return parser.currentLiteralText(); });
// for parsing quoted strings
engine.bindAtResolver([&parser]{ return parser.currentLiteralText(); });
```

## 2) Example: parse a primary expression

```cpp
// Suppose the current token kind decides which node to create
switch (tok.kind) {
case Token::Ident: {
    engine.run("CREATE RB, VariableASTNode; SETB Name, #;");
    break;
}
case Token::Number: {
    engine.run("CREATE RB, NumberASTNode; SETB Val, $;");
    break;
}
// ...
}
```

## 3) Example: build a binary expression `lhs + rhs`

```cpp
// Assume RB holds lhs, RC holds rhs after parsing subexpressions
engine.run(R"(
  CREATE RA, BinaryOperatorASTNode;
  SETA   Operator, "+";
  SETNODEA LHS, RB;
  SETNODEA RHS, RC;
)"
);
// RA now owns the full expression tree; RB and RC are empty
```

## 4) Stack usage (parking a node)

```cpp
engine.run("PUSH RB; /* … parse something else … */ POP RC;");
```

## 5) Error Diagnostics

* If placeholders are used but unset, the engine throws with a clear message.
* Bad opcodes/registers/args are reported with the instruction text.

## 6) Case‑Insensitive Fields

Your parser can uppercase field names freely; the kernel stores field descriptors in lowercase and lowercases lookup keys.

## 7) Tips

* For large scripts, consider issuing instructions in smaller batches so you can pinpoint errors.
* Keep node registrations centralized (e.g., one `registerXXXNodes()` per domain).
* If you need non‑string assignments, add typed opcodes (e.g., `SETI` for integers) rather than overloading `SETx`.
