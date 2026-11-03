// =============================================
// File: languages\pascalli\fmt\src\pascalli_formatter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/fmt/pascalli_formatter.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/fmt/fmt_context.hpp>
#include <ostream>
#include <string>

namespace bucle { namespace langs { namespace pascalli { namespace fmt { 
namespace {

static const ::bucle::ast::BaseASTNode*
get_child_ptr(const ::bucle::ast::BaseASTNode& node, const char* field) {
    for (const auto& f : node.getFieldDescriptors()) {
        if (f.name == field && f.getterAny) {
            void* p = nullptr;
            f.getterAny(const_cast<::bucle::ast::BaseASTNode*>(&node), p);
            return static_cast<const ::bucle::ast::BaseASTNode*>(p);
        }
    }
    return nullptr;
}

static void
get_scalar(const ::bucle::ast::BaseASTNode& node, const char* field, std::string& out) {
    for (const auto& f : node.getFieldDescriptors()) {
        if (f.name == field && f.getterStr) {
            f.getterStr(const_cast<::bucle::ast::BaseASTNode*>(&node), out);
            return;
        }
    }
}

static int
node_precedence(const ::bucle::ast::BaseASTNode& node,
                const std::string& oper,
                const ::bucle::fmt::FmtContext& ctx) {
    std::string type_name;
    if (::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), type_name)) {
        const auto sep = type_name.rfind("::");
        const std::string local = (sep != std::string::npos)
            ? type_name.substr(sep + 2) : type_name;
        if (local == "UnaryOperatorASTNode") return 80;
    }
    return ctx.operator_precedence(oper);
}

static char
operator_associativity(const std::string& oper) {
    (void)oper;
    return 'l';
}

} // namespace

static bool format_node(const ::bucle::ast::BaseASTNode& node, ::bucle::fmt::FmtContext& ctx);

static bool format_variant(const std::string& name, const ::bucle::ast::BaseASTNode& node, ::bucle::fmt::FmtContext& ctx);

static void
format_child_expr(const ::bucle::ast::BaseASTNode& parent,
                   const ::bucle::ast::BaseASTNode& child,
                   ::bucle::fmt::FmtContext& ctx,
                   char side) {
    std::string parent_oper, child_oper;
    get_scalar(parent, "oper", parent_oper);
    get_scalar(child,  "oper", child_oper);
    for (std::string* oper : {&parent_oper, &child_oper})
        for (char& ch : *oper)
            if (ch >= 'A' && ch <= 'Z') ch = static_cast<char>(ch - 'A' + 'a');
    const int pp = node_precedence(parent, parent_oper, ctx);
    const int cp = node_precedence(child, child_oper, ctx);
    bool needs_parens = false;
    if (pp > 0 && cp > 0) {
        const char assoc = operator_associativity(parent_oper);
        needs_parens = cp < pp
            || (cp == pp && (side == 0 || assoc == 'n' || (side == 'l') == (assoc == 'r')));
    }
    if (needs_parens) ctx.emit_token("(");
    format_node(child, ctx);
    if (needs_parens) ctx.emit_token(")");
}

static bool
format_variant(const std::string& name, const ::bucle::ast::BaseASTNode& node, ::bucle::fmt::FmtContext& ctx) {
    if (name == "for_direction") {
        {
            std::string _s;
            get_scalar(node, "value", _s);
            if (_s == "1")
                ctx.emit_keyword("to");
        }
        {
            std::string _s;
            get_scalar(node, "value", _s);
            if (_s == "-1")
                ctx.emit_keyword("down to");
        }
        return true;
    }
    if (name == "routine_directive") {
        std::string type_name;
        ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), type_name);
        const auto sep = type_name.rfind("::");
        if (((sep != std::string::npos) ? type_name.substr(sep + 2) : type_name) != "StringASTNode")
            return format_node(node, ctx);
        {
            std::string _s;
            get_scalar(node, "text", _s);
            if (_s == "forward")
                ctx.emit_keyword("forward");
        }
        {
            std::string _s;
            get_scalar(node, "text", _s);
            if (_s == "external")
                ctx.emit_keyword("external");
        }
        return true;
    }
    return false;
}

static bool
format_node(const ::bucle::ast::BaseASTNode& node, ::bucle::fmt::FmtContext& ctx) {
    std::string type_name;
    if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), type_name))
        return false;
    const auto _sep = type_name.rfind("::");
    const std::string& _local = (_sep != std::string::npos) ? type_name.substr(_sep + 2) : type_name;

    if (_local == "AddressOfASTNode") {
        ctx.emit_token("@");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "variable");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "ArrayAccessASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "array_var");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "index");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token("]");
        return true;
    }

    if (_local == "ArrayTypeSpecificationASTNode") {
        ctx.emit_keyword("array");
        ctx.emit_space();
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "low");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token("..");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "high");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token("]");
        ctx.emit_space();
        ctx.emit_keyword("of");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "AssignmentStatementASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "lhs");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_space();
        ctx.emit_token(":=");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "rhs");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "BinaryOperatorASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "lhs");
            if (c) format_child_expr(node, *c, ctx, 'l');
        }
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "oper", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "rhs");
            if (c) format_child_expr(node, *c, ctx, 'r');
        }
        return true;
    }

    if (_local == "BooleanASTNode") {
        {
            std::string _s;
            get_scalar(node, "value", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "CaseStatementASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("case");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_space();
        ctx.emit_keyword("of");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "case_items");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) { ctx.emit_token(""); ctx.emit_newline(); }
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "case_items");
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "otherwise");
            if (c) {
                ctx.emit_newline();
                ctx.emit_keyword("otherwise");
                ctx.push_indent();
                ctx.emit_newline();
                format_node(*c, ctx);
                ctx.pop_indent();
            }
        }
        ctx.push_indent();
        {
            const ::bucle::ast::BaseASTNode* c = &node;
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        ctx.emit_newline();
        ctx.emit_keyword("end");
        return true;
    }

    if (_local == "CaseStatementItemASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "selectors");
            if (c && c->hasToken())
                ctx.emit_comments_before(c->getToken().loc.line, c->getToken().loc.column);
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "selectors");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(", ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token(":");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "statement");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(";");
        return true;
    }

    if (_local == "CompoundStatementASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("begin");
        ctx.push_indent();
        {
            if (get_child_ptr(node, "statements"))
                ctx.emit_newline();
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "statements");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) { ctx.emit_token(";"); ctx.emit_newline(); }
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            const ::bucle::ast::BaseASTNode* c = &node;
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        ctx.emit_newline();
        ctx.emit_keyword("end");
        return true;
    }

    if (_local == "ConstDeclarationBlockASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("const");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "constants");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) { ctx.emit_token(";"); ctx.emit_newline(); }
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "constants"))
                ctx.emit_token(";");
        }
        ctx.pop_indent();
        return true;
    }

    if (_local == "ConstDeclarationItemASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "ident");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_space();
        ctx.emit_token("=");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "DereferenceASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "pointer");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("^");
        return true;
    }

    if (_local == "DisposeStmtASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("dispose");
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "pointer_var");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(")");
        return true;
    }

    if (_local == "EnumTypeASTNode") {
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "values");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(", ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token(")");
        return true;
    }

    if (_local == "EnumValueASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "ident");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "FieldAccessASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "record_var");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(".");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "field_name");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "FieldDeclarationItemASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "ident");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_space();
        ctx.emit_token(":");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "FixedStringTypeASTNode") {
        ctx.emit_keyword("string");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "capacity");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token("]");
        return true;
    }

    if (_local == "ForStatementASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("for");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "variable");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_space();
        ctx.emit_token(":=");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "initialization");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "step_value");
            if (c) format_variant("for_direction", *c, ctx);
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "condition");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_space();
        ctx.emit_keyword("do");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "body");
            if (c) format_node(*c, ctx);
        }
        ctx.pop_indent();
        return true;
    }

    if (_local == "FunctionCallASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "callee");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "arguments");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(", ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token(")");
        return true;
    }

    if (_local == "FunctionDeclarationASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("function");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "ident");
            if (c) format_node(*c, ctx);
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "parameters");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_space();
        ctx.emit_token(":");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "returntype");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(";");
        {
            if (get_child_ptr(node, "implementation"))
                ctx.emit_newline();
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "implementation");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) { ctx.emit_token("\n"); ctx.emit_newline(); }
                    format_variant("routine_directive", *item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "implementation"))
                ctx.emit_token(";");
        }
        return true;
    }

    if (_local == "FunctionTypeSpecASTNode") {
        ctx.emit_keyword("function");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "parameters");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_space();
        ctx.emit_token(":");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "return_type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "GotoStatementASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("goto");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "label");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "IdentifierASTNode") {
        {
            std::string _s;
            get_scalar(node, "identifier", _s);
            ctx.emit_identifier(_s);
        }
        return true;
    }

    if (_local == "IfStatementASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("if");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "condition");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_space();
        ctx.emit_keyword("then");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "then_branch");
            if (c) format_node(*c, ctx);
        }
        {
            const ::bucle::ast::BaseASTNode* c = &node;
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "else_branch");
            if (c) {
                ctx.emit_newline();
                ctx.emit_keyword("else");
                ctx.push_indent();
                ctx.emit_newline();
                format_node(*c, ctx);
                ctx.pop_indent();
            }
        }
        return true;
    }

    if (_local == "ImplementationSectionASTNode") {
        {
            if (get_child_ptr(node, "declarations"))
                ctx.emit_newline();
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "declarations");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) { ctx.emit_token("\n"); ctx.emit_newline(); }
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        return true;
    }

    if (_local == "InterfaceSectionASTNode") {
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "declarations");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) { ctx.emit_token("\n"); ctx.emit_newline(); }
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "declarations"))
                ctx.emit_token("\n");
        }
        return true;
    }

    if (_local == "LabelDeclarationBlockASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("label");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "labels");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(", ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.pop_indent();
        ctx.emit_token(";");
        return true;
    }

    if (_local == "LabelEntryPointASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "label");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(":");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "statement");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "LoopControlStatementASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            std::string _s;
            get_scalar(node, "type", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "NewStmtASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("new");
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "pointer_var");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(")");
        return true;
    }

    if (_local == "NilLiteralASTNode") {
        ctx.emit_keyword("nil");
        return true;
    }

    if (_local == "NumberASTNode") {
        {
            std::string _s;
            get_scalar(node, "text", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "ParamDeclarationBlockASTNode") {
        {
            if (get_child_ptr(node, "parameters"))
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "parameters");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token("; ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "parameters"))
                ctx.emit_token(")");
        }
        return true;
    }

    if (_local == "ParamDeclarationItemASTNode") {
        {
            std::string _s;
            get_scalar(node, "mode", _s);
            ctx.emit_token(_s);
        }
        {
            std::string _s;
            get_scalar(node, "mode", _s);
            if (!_s.empty())
                ctx.emit_token(" ");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "identifiers");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(", ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_space();
        ctx.emit_token(":");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "PointerTypeASTNode") {
        ctx.emit_token("^");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "ProcedureCallStatementASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "callee");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "arguments");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(", ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token(")");
        return true;
    }

    if (_local == "ProcedureDeclarationASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("procedure");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "ident");
            if (c) format_node(*c, ctx);
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "parameters");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(";");
        {
            if (get_child_ptr(node, "implementation"))
                ctx.emit_newline();
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "implementation");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) { ctx.emit_token("\n"); ctx.emit_newline(); }
                    format_variant("routine_directive", *item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "implementation"))
                ctx.emit_token(";");
        }
        return true;
    }

    if (_local == "ProcedureTypeSpecASTNode") {
        ctx.emit_keyword("procedure");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "parameters");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "ProgramDeclarationASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("program");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(";");
        ctx.emit_newline();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "uses");
            if (c) format_node(*c, ctx);
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "declarations");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    format_node(*item, ctx);
                    ctx.emit_token("\n");
                    ctx.emit_newline();
                    (void)first; first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "main");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(".");
        return true;
    }

    if (_local == "RecordTypeSpecificationASTNode") {
        ctx.emit_keyword("record");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "fields");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) { ctx.emit_token(";"); ctx.emit_newline(); }
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "fields"))
                ctx.emit_token(";");
        }
        {
            const ::bucle::ast::BaseASTNode* c = &node;
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        ctx.emit_newline();
        ctx.emit_keyword("end");
        return true;
    }

    if (_local == "RepeatStatementASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("repeat");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) { ctx.emit_token(";"); ctx.emit_newline(); }
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "body");
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        ctx.emit_newline();
        ctx.emit_keyword("until");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "condition");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "SequenceItemASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "item");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "SetElementRangeASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "low");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token("..");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "high");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "SetLiteralASTNode") {
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "elements");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(", ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token("]");
        return true;
    }

    if (_local == "SetTypeSpecASTNode") {
        ctx.emit_keyword("set");
        ctx.emit_space();
        ctx.emit_keyword("of");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "StringASTNode") {
        {
            std::string _s;
            get_scalar(node, "text", _s);
            std::string _delimiter = "'";
            ctx.emit_token(_delimiter);
            ctx.emit_token(_s);
            ctx.emit_token(_delimiter);
        }
        return true;
    }

    if (_local == "SubrangeTypeASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "low");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token("..");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "high");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "TypeAliasDeclarationBlockASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("type");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "aliases");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) { ctx.emit_token(";"); ctx.emit_newline(); }
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "aliases"))
                ctx.emit_token(";");
        }
        ctx.pop_indent();
        return true;
    }

    if (_local == "TypeAliasDeclarationItemASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "ident");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_space();
        ctx.emit_token("=");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "TypeSpecificationItemASTNode") {
        {
            std::string _s;
            get_scalar(node, "tname", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "UnaryOperatorASTNode") {
        {
            std::string _s;
            get_scalar(node, "oper", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "operand");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "UnitDeclarationASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("unit");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(";");
        ctx.emit_newline();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "uses");
            if (c) format_node(*c, ctx);
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "interface");
            if (c && c->hasToken())
                ctx.emit_comments_before(c->getToken().loc.line, c->getToken().loc.column);
        }
        ctx.emit_keyword("interface");
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "interface");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "implementation");
            if (c && c->hasToken())
                ctx.emit_comments_before(c->getToken().loc.line, c->getToken().loc.column);
        }
        ctx.emit_keyword("implementation");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "implementation");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "initialization"))
                ctx.emit_newline();
        }
        {
            if (get_child_ptr(node, "initialization"))
                ctx.emit_newline();
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "initialization");
            if (c && c->hasToken())
                ctx.emit_comments_before(c->getToken().loc.line, c->getToken().loc.column);
        }
        {
            if (get_child_ptr(node, "initialization"))
                ctx.emit_keyword("initialization");
        }
        ctx.push_indent();
        {
            if (get_child_ptr(node, "initialization"))
                ctx.emit_newline();
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "initialization");
            if (c) format_node(*c, ctx);
        }
        ctx.pop_indent();
        {
            if (get_child_ptr(node, "finalization"))
                ctx.emit_newline();
        }
        {
            if (get_child_ptr(node, "finalization"))
                ctx.emit_newline();
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "finalization");
            if (c && c->hasToken())
                ctx.emit_comments_before(c->getToken().loc.line, c->getToken().loc.column);
        }
        {
            if (get_child_ptr(node, "finalization"))
                ctx.emit_keyword("finalization");
        }
        ctx.push_indent();
        {
            if (get_child_ptr(node, "finalization"))
                ctx.emit_newline();
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "finalization");
            if (c) format_node(*c, ctx);
        }
        ctx.pop_indent();
        ctx.emit_newline();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* c = &node;
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.emit_keyword("end");
        ctx.emit_token(".");
        return true;
    }

    if (_local == "UsesClauseASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("uses");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "units");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(", ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.pop_indent();
        ctx.emit_token(";");
        ctx.emit_newline();
        ctx.emit_newline();
        return true;
    }

    if (_local == "VarDeclarationBlockASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("var");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "variables");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) { ctx.emit_token(";"); ctx.emit_newline(); }
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "variables"))
                ctx.emit_token(";");
        }
        ctx.pop_indent();
        return true;
    }

    if (_local == "VarDeclarationItemASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "identifiers");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(", ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_space();
        ctx.emit_token(":");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "WhileStatementASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("while");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "condition");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_space();
        ctx.emit_keyword("do");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "body");
            if (c) format_node(*c, ctx);
        }
        ctx.pop_indent();
        return true;
    }

    return false;
}

bool GeneratedPascalliFormatter::format(
    const ::bucle::ast::BaseASTNode& root,
    const ::bucle::fmt::CommentMap& comments,
    const ::bucle::fmt::FmtOptions& opts,
    std::ostream& out,
    ::bucle::fmt::FmtResult& result)
{
    ::bucle::fmt::FmtContext ctx(opts, comments, prec_table_, out);
    if (!format_node(root, ctx)) {
        result.error("GeneratedPascalliFormatter: unrecognised root node");
        return false;
    }
    ctx.emit_remaining_comments();
    if (opts.trailing_newline) out.put('\n');
    return true;
}

GeneratedPascalliFormatter::GeneratedPascalliFormatter() {
    prec_table_["*"] = 60;
    prec_table_["+"] = 50;
    prec_table_["-"] = 50;
    prec_table_["/"] = 60;
    prec_table_["<"] = 40;
    prec_table_["<<"] = 60;
    prec_table_["<="] = 40;
    prec_table_["<>"] = 40;
    prec_table_["="] = 40;
    prec_table_[">"] = 40;
    prec_table_[">="] = 40;
    prec_table_[">>"] = 60;
    prec_table_["and"] = 60;
    prec_table_["div"] = 60;
    prec_table_["in"] = 40;
    prec_table_["mod"] = 60;
    prec_table_["or"] = 50;
    prec_table_["shl"] = 60;
    prec_table_["shr"] = 60;
    prec_table_["xor"] = 50;
}

} } } } 