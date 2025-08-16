# AST Assembler Engine — API Reference

```cpp
class ASTAssemblerEngine {
public:
    explicit ASTAssemblerEngine(ASTComputer& computer);

    void run(const std::string& script);

    using Resolver = std::function<std::optional<std::string>()>;
    void bindHashResolver(Resolver r);      // resolves '#'
    void bindDollarResolver(Resolver r);    // resolves '$'
    void clearResolvers();
    void setPlaceholderHash(std::optional<std::string> v = std::nullopt);
    void setPlaceholderDollar(std::optional<std::string> v = std::nullopt);
};
```

## Behavior Notes

* `run` splits by `;` and executes each non‑empty instruction.
* Whitespace trimmed around tokens.
* Errors throw `std::runtime_error` and include opcode context.

## Supported Opcodes

* `CREATE R?, TypeName;`
* `PUSH R?;`
* `POP R?;`
* `SETA/SETB/SETC Field, Value;` (string only; quotes optional)

  * Placeholders: unquoted `#`, `$` → resolved via resolvers/statics. Quoted are literals.
* `SETNODEA/SETNODEB/SETNODEC Field, Rsrc;` (ownership transfer)

## Placeholder Resolution Rules

1. If value is quoted → literal; no resolution.
2. If value equals `#`/`$` →

   * try bound resolver; if returns value → use it;
   * else try static placeholder; if present → use it;
   * else throw.
3. Otherwise use value as‑is.

## Example

```cpp
ASTComputer m; ASTAssemblerEngine e(m);
e.bindHashResolver([&]{ return std::string{"x"}; });
e.bindDollarResolver([&]{ return std::string{"42"}; });

e.run(R"(
  CREATE RB, VariableASTNode; SETB Name, #;
  CREATE RC, NumberASTNode;   SETC Val, $;
)");
```
