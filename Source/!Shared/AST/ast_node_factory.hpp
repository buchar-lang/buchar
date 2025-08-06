// ast_node_factory.hpp
#ifndef AST_NODE_FACTORY_HPP
#define AST_NODE_FACTORY_HPP

#include "ast_kernel.hpp"
#include <unordered_map>
#include <functional>
#include <stdexcept>
#include <string>
#include <memory>

class ASTNodeFactory {
public:
    using Creator = std::function<std::unique_ptr<BaseASTNode>()>;

    static void registerNodeType(const std::string& name, Creator fn) {
        registry()[name] = std::move(fn);
    }

    static std::unique_ptr<BaseASTNode> create(const std::string& name) {
        auto& reg = registry();
        auto it = reg.find(name);
        if (it == reg.end()) {
            throw std::runtime_error("Unknown AST node type: " + name);
        }
        return (it->second)();
    }

private:
    static std::unordered_map<std::string, Creator>& registry() {
        static std::unordered_map<std::string, Creator> inst;
        return inst;
    }
};

#endif // AST_NODE_FACTORY_HPP