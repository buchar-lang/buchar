// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_symbolic.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_SYMBOLIC_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_SYMBOLIC_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class SymbolicASTNode : public ::bucle::ast::ReflectableASTNode<SymbolicASTNode> {
    std::string operation_name;
    std::string deferred;
    std::unique_ptr<::bucle::ast::BaseASTNode> PARAMS;
    std::unique_ptr<::bucle::ast::BaseASTNode> OPERANDS;
public:
    SymbolicASTNode() : operation_name(""), deferred(""), PARAMS(nullptr), OPERANDS(nullptr) {}
    SymbolicASTNode(const std::string& operation_name, const std::string& deferred, std::unique_ptr<::bucle::ast::BaseASTNode> PARAMS, std::unique_ptr<::bucle::ast::BaseASTNode> OPERANDS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_operation_name() const noexcept { return operation_name; }
    const std::string& get_deferred() const noexcept { return deferred; }
    const ::bucle::ast::BaseASTNode* get_PARAMS() const noexcept { return PARAMS.get(); }
    const ::bucle::ast::BaseASTNode* get_OPERANDS() const noexcept { return OPERANDS.get(); }

    BUCHAR_ACCEPT()
};

class SymbolicParamASTNode : public ::bucle::ast::ReflectableASTNode<SymbolicParamASTNode> {
    std::string key_name;
    std::string binder;
    std::string is_range;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
    std::unique_ptr<::bucle::ast::BaseASTNode> UPPER;
    std::unique_ptr<::bucle::ast::BaseASTNode> NEXT;
public:
    SymbolicParamASTNode() : key_name(""), binder(""), is_range(""), VALUE(nullptr), UPPER(nullptr), NEXT(nullptr) {}
    SymbolicParamASTNode(const std::string& key_name, const std::string& binder, const std::string& is_range, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> UPPER, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_key_name() const noexcept { return key_name; }
    const std::string& get_binder() const noexcept { return binder; }
    const std::string& get_is_range() const noexcept { return is_range; }
    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }
    const ::bucle::ast::BaseASTNode* get_UPPER() const noexcept { return UPPER.get(); }
    const ::bucle::ast::BaseASTNode* get_NEXT() const noexcept { return NEXT.get(); }

    BUCHAR_ACCEPT()
};

void registerSymbolicNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_SYMBOLIC_HPP
