// =============================================
// File: languages\buchar\sem\src\block_integrity_pass.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/sem/block_integrity_pass.hpp>

#include <bucle/compiler/sem/passes/registry.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>

#include <memory>
#include <string>

namespace bucle::langs::buchar::sem {

namespace {

using Action = ::bucle::ast::BaseASTNode::VisitCtl::Action;

// Returns the short type name (e.g. "UsingDeclASTNode") for a node.
std::string node_type_name(const ::bucle::ast::BaseASTNode& n) {
    std::string full;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), full);
    const auto pos = full.rfind("::");
    return (pos == std::string::npos) ? full : full.substr(pos + 2);
}

// Returns true if the named child field is non-null.
bool has_child(const ::bucle::ast::BaseASTNode& n, const char* field) {
    const ::bucle::ast::BaseASTNode* child = nullptr;
    return n.getField(field, child) && child != nullptr;
}

// Reads the "name" scalar from a NAME child node (IdentifierASTNode).
std::string read_child_name(const ::bucle::ast::BaseASTNode& n) {
    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    if (!n.getField("NAME", nameNode) || !nameNode) return {};
    std::string text;
    nameNode->getFieldStr("name", text);
    return text;
}

// Reads a scalar field directly from the node.
std::string read_scalar(const ::bucle::ast::BaseASTNode& n, const char* field) {
    std::string text;
    n.getFieldStr(field, text);
    return text;
}

struct IntegrityVisitor : ::bucle::ast::BaseASTNode::IVisitor {
    ::bucle::sem::Context& sem;

    explicit IntegrityVisitor(::bucle::sem::Context& s) : sem(s) {}

    Action pre(const ::bucle::ast::BaseASTNode& node, int /*depth*/) override {
        const std::string kind = node_type_name(node);

        // Null BODY means the closing '.' was missing (parse failed before the
        // commit-point action could wire BODY). <block_body_either> wires a
        // sentinel StmtItemASTNode for valid empty bodies, so non-null BODY
        // is never a false positive here.
        // TypeDeclASTNode is exempt from empty-body support (<field_list>
        // requires ≥1 field regardless).
        if (kind == "UsingDeclASTNode") {
            if (!has_child(node, "BODY")) {
                const std::string nm = read_scalar(node, "system_name");
                emit(node, "unterminated 'using " + nm + ":' block — missing closing '.'");
            }
        } else if (kind == "InitializationBlockASTNode") {
            if (!has_child(node, "BODY")) {
                emit(node, "unterminated 'initialization:' block — missing closing '.'");
            }
        } else if (kind == "FinalizationBlockASTNode") {
            if (!has_child(node, "BODY")) {
                emit(node, "unterminated 'finalization:' block — missing closing '.'");
            }
        } else if (kind == "DefFunctionDeclASTNode") {
            if (!has_child(node, "BODY")) {
                const std::string nm = read_child_name(node);
                emit(node, "unterminated 'def " + nm + "():' block — missing closing '.'");
            }
        } else if (kind == "ShowDeclASTNode") {
            if (!has_child(node, "BODY")) {
                const std::string nm = read_scalar(node, "target_name");
                emit(node, "unterminated 'show " + nm + ":' block — missing closing '.'");
            }
        } else if (kind == "RebaseDeclASTNode") {
            if (!has_child(node, "BODY")) {
                const std::string nm = read_scalar(node, "target_name");
                emit(node, "unterminated 'rebase " + nm + ":' block — missing closing '.'");
            }
        } else if (kind == "ForASTNode") {
            if (!has_child(node, "BODY")) {
                emit(node, "unterminated 'for ... in ...:' block — missing closing '.'");
            }
        } else if (kind == "TypeDeclASTNode") {
            if (!has_child(node, "BODY")) {
                const std::string nm = read_child_name(node);
                emit(node, "unterminated 'type " + nm + "' record block — missing closing '.'");
            }
        }

        return Action::Continue;
    }

    void emit(const ::bucle::ast::BaseASTNode& node, std::string msg) {
        sem.errors.push_back({node.getToken().loc, 1, std::move(msg)});
    }
};

} // namespace

bool BlockIntegrityPass::run(::bucle::ast::BaseASTNode& root,
                              ::bucle::passes::ASTPassContext& ctx) {
    if (!ctx.sem) return true;
    IntegrityVisitor v(*ctx.sem);
    root.traverse(v);
    return ctx.sem->errors.empty();
}

void BlockIntegrityPass::registerFactory() {
    ::bucle::passes::registerAstPassFactory(
        "BucharBlockIntegrityAST",
        []() { return std::make_unique<BlockIntegrityPass>(); });
}

} // namespace bucle::langs::buchar::sem
