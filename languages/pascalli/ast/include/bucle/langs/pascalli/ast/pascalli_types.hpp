// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_types.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_TYPES_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_TYPES_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

class TypeSpecificationItemASTNode : public ::bucle::ast::ReflectableASTNode<TypeSpecificationItemASTNode> {
    std::string tname;
public:
    TypeSpecificationItemASTNode() : tname("") {}
    explicit TypeSpecificationItemASTNode(const std::string& tname);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_tname() const noexcept { return tname; }

    PASCALLI_ACCEPT()
};

class ArrayTypeSpecificationASTNode : public ::bucle::ast::ReflectableASTNode<ArrayTypeSpecificationASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> LOW;
    std::unique_ptr<::bucle::ast::BaseASTNode> HIGH;
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
public:
    ArrayTypeSpecificationASTNode() : LOW(nullptr), HIGH(nullptr), ELEMENT_TYPE(nullptr) {}
    ArrayTypeSpecificationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LOW, std::unique_ptr<::bucle::ast::BaseASTNode> HIGH, std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_LOW() const noexcept { return LOW.get(); }
    const ::bucle::ast::BaseASTNode* get_HIGH() const noexcept { return HIGH.get(); }
    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }

    PASCALLI_ACCEPT()
};

void registerTypesNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_TYPES_HPP
