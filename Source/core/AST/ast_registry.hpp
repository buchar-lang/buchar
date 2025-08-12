// ast_registry.hpp
#ifndef REGISTRAR_HPP
#define REGISTRAR_HPP

#include <type_traits>
#include <string>
#include "ast_node_factory.hpp"  // uses BaseASTNode + factory

template<typename ASTNodeT>
struct ASTNodeTypeRegistry {
    static void registerType(const std::string& name) {
        static_assert(std::is_base_of_v<BaseASTNode, ASTNodeT>,
                      "ASTNodeTypeRegistry<T>: T must derive from BaseASTNode");
        static_assert(std::is_default_constructible_v<ASTNodeT>,
                      "ASTNodeTypeRegistry<T>: T must be default-constructible "
                      "(used once to capture nodeTypeId)");
        // Single point of truth: the factory now performs all wiring,
        // including id->name mapping by creating one temporary instance.
        ASTNodeFactory::registerNodeType(name, []{
            return std::make_unique<ASTNodeT>();
        });
    }

    // Optional convenience: infer name from the type identifier (#T).
    static void registerType() {
        registerType(typeName());
    }

private:
    static std::string typeName() {
        // Use preprocessor stringization for a stable, readable name.
        // Call via the macro below for best results.
        return std::string(demangleType());
    }
    static const char* demangleType() {
        // Provide a macro wrapper to pass the exact token as a string.
        // See AST_REGISTER_NODE below.
        return "ASTNodeT";
    }
};

// Convenience macro: uses the token string as the registration name.
#define AST_REGISTER_NODE(T) \
    do { \
        struct _AstReg_##T : ASTNodeTypeRegistry<T> { \
            static const char* demangled() { return #T; } \
        }; \
        /* Glue in the name via the macro */ \
        ASTNodeTypeRegistry<T>::registerType(#T); \
    } while (0)

#endif // REGISTRAR_HPP
