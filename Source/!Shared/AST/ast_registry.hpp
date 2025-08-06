// ast_registry.hpp
#ifndef REGISTRAR_HPP
#define REGISTRAR_HPP

#include "ast_node_factory.hpp"

template<typename ASTNodeT>
struct ASTNodeTypeRegistry {
    static void registerType(const std::string& name) {
        ASTNodeFactory::registerNodeType(name, []() {
            return std::make_unique<ASTNodeT>();
        });
    }
};

#endif // REGISTRAR_HPP