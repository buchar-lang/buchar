# AST Computer — API Reference

```cpp
enum class Register { RA, RB, RC };

class ASTComputer {
public:
    ASTComputer();

    void create(Register reg, const std::string& nodeType);
    void push(Register reg);
    void pop(Register reg);

    // String field set
    void setField(Register reg, const std::string& field, const std::string& value);

    // Link from another register (raw pointer set + clear src)
    void setField(Register dest, const std::string& field, Register src);

    // Move unique_ptr from src into dest.field (preferred for ownership)
    void setNode(Register dest, const std::string& field, Register src);

    std::unique_ptr<BaseASTNode> take(Register reg);
    BaseASTNode* getRegister(Register reg) const;
};
```

## Semantics

* **create**: overwrites existing reg content.
* **push/pop**: move semantics between reg and stack.
* **setField(reg, field, value)**: quotes stripped if present; calls string setter.
* **setField(dest, field, src)**: sets pointer field to child’s raw pointer and clears `src`.
* **setNode(dest, field, src)**: moves ownership into the field (child becomes owned by parent) and clears `src`.
* **take**: extracts ownership from a register.

## Exceptions

* Pushing from empty register; popping from empty stack.
* Bad register tag (internal programming error).
* Destination/source empty for link/move operations.
* Unknown node type in `create`.
