# AST Node Factory & Registrar — API Reference

```cpp
class ASTNodeFactory {
public:
    using Creator = std::function<std::unique_ptr<BaseASTNode>()>;

    static void registerNodeType(const std::string& name, Creator fn);
    static std::unique_ptr<BaseASTNode> create(const std::string& name);
};

template<typename ASTNodeT>
struct ASTNodeTypeRegistry {
    static void registerType(const std::string& name) {
        ASTNodeFactory::registerNodeType(name, [](){
            return std::make_unique<ASTNodeT>();
        });
    }
};
```

## Notes

* `registerNodeType` overwrites any previous mapping with the same name.
* `create` throws on unknown type.
* Registration is typically done at startup (e.g., `registerArithmeticNodes()`).
