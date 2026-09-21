<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How-To: Use the AST Assembler during Parsing

This walkthrough shows the current AST assembler flow during parsing:

```text
assembler source -> compileScript(...) -> executeIR(...) -> ASTComputer
```

## 1) Setup

```cpp
registerArithmeticNodes();

bucle::ast::ASTComputer machine;
machine.setLanguageKey("pascalli::");

bucle::ast::assembler::Program program;
bucle::ast::assembler::CompileError cerr;
const std::string script =
    "CREATE RB VariableASTNode; SETB Name $;";

if (!bucle::ast::assembler::compileScript(script, program, {}, &cerr)) {
    // handle compile error
}

bucle::ast::assembler::ExecOptions opt;
opt.dollarResolver = [&parser]() { return parser.currentIdentifier(); };
opt.hashResolver   = [&parser]() { return parser.currentLexeme(); };
opt.atResolver     = [&parser]() { return parser.currentLexeme(); };
```

## 2) Example: parse a primary expression

```cpp
switch (tok.kind) {
case Token::Ident: {
    bucle::ast::assembler::Program p;
    bucle::ast::assembler::compileScript(
        "CREATE RB VariableASTNode; SETB Name $;",
        p);
    bucle::ast::assembler::executeIR(p, machine, opt);
    break;
}
case Token::Number: {
    bucle::ast::assembler::Program p;
    bucle::ast::assembler::compileScript(
        "CREATE RB NumberASTNode; SETB Val #;",
        p);
    bucle::ast::assembler::executeIR(p, machine, opt);
    break;
}
}
```

## 3) Example: build a binary expression `lhs + rhs`

```cpp
bucle::ast::assembler::Program p;
bucle::ast::assembler::compileScript(R"(
  CREATE RA BinaryOperatorASTNode;
  SETA Operator "+";
  SETNODEA LHS RB;
  SETNODEA RHS RC;
)", p);

bucle::ast::assembler::executeIR(p, machine, opt);
```

## 4) Stack usage

The AST Computer exposes four registers: `RA`, `RB`, `RC`, and `RD`. For
source-order list appends, use `RD` as the temporary new-tail register while
`RC` carries the existing head.

```cpp
bucle::ast::assembler::Program p;
bucle::ast::assembler::compileScript("PUSH RB; POP RC;", p);
bucle::ast::assembler::executeIR(p, machine, opt);
```

## 5) Error diagnostics

* `compileScript(...)` reports assembler syntax problems.
* `executeIR(...)` reports runtime execution problems such as missing placeholders or bad operands.

## 6) Case-insensitive fields

AST field lookup is case-insensitive in the AST kernel. The assembler layer forwards field names; the receiving AST node descriptors normalize field lookup.

## 7) Tips

* Reuse compiled assembler IR when the same snippet executes repeatedly.
* Keep parser-side resolver wiring explicit, especially for `$`, `#`, and `@`.
* Use `--log-ast-engine` in CLI flows when you want to log AST engine activity during parsing.
