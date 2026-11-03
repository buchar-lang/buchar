// =============================================
// File: languages\buchar\fmt\src\buchar_formatter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/fmt/buchar_formatter.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/fmt/fmt_context.hpp>
#include <ostream>
#include <string>

namespace bucle { namespace langs { namespace buchar { namespace fmt { 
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

static const char*
node_terminator(const ::bucle::ast::BaseASTNode& node) {
    std::string type_name;
    if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), type_name))
        return "";
    const auto sep = type_name.rfind("::");
    const std::string local = (sep != std::string::npos)
        ? type_name.substr(sep + 2) : type_name;
    if (local == "ArrayTypeASTNode") return ";";
    if (local == "AssignmentASTNode") return ";";
    if (local == "AssocTypeASTNode") return ";";
    if (local == "AugAssignASTNode") return ";";
    if (local == "BasedimDeclASTNode") return ";";
    if (local == "CallASTNode") return ";";
    if (local == "DefTypeSpecASTNode") return ";";
    if (local == "DimDeclASTNode") return ";";
    if (local == "DimNameASTNode") return ";";
    if (local == "DynArrayTypeASTNode") return ";";
    if (local == "EnumTypeASTNode") return ";";
    if (local == "ExpressionDeclASTNode") return ";";
    if (local == "ExpressionGroupDeclASTNode") return ";";
    if (local == "FixedStringTypeASTNode") return ";";
    if (local == "GroupedValueDeclASTNode") return ";";
    if (local == "LetValueDeclASTNode") return ";";
    if (local == "ListTypeASTNode") return ";";
    if (local == "LoopControlASTNode") return ";";
    if (local == "MemberExprASTNode") return ";";
    if (local == "ModuleDeclarationASTNode") return ";";
    if (local == "PrefixDeclASTNode") return ";";
    if (local == "PrimitiveTypeASTNode") return ";";
    if (local == "QuantityArrayTypeASTNode") return ";";
    if (local == "QuantityTypeASTNode") return ";";
    if (local == "RefTypeASTNode") return ";";
    if (local == "ReturnASTNode") return ";";
    if (local == "SetTypeASTNode") return ";";
    if (local == "SparseArrayTypeASTNode") return ";";
    if (local == "SparseMatrixTypeASTNode") return ";";
    if (local == "StaticArrayTypeASTNode") return ";";
    if (local == "SymbolicASTNode") return ";";
    if (local == "TupleTypeASTNode") return ";";
    if (local == "TupleUnpackASTNode") return ";";
    if (local == "UnitDeclASTNode") return ";";
    if (local == "UsesDeclarationASTNode") return ";";
    if (local == "VarValueDeclASTNode") return ";";
    if (local == "ViewTypeASTNode") return ";";
    return "";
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
        if (local == "UnaryOpASTNode" && oper == "not") return 16;
        if (local == "CallASTNode") return 90;
        if (local == "DimUnaryOpASTNode") return 60;
        if (local == "MemberExprASTNode") return 90;
        if (local == "SubscriptASTNode") return 90;
        if (local == "UnaryOpASTNode") return 80;
        if (local == "VariantAsASTNode") return 75;
        if (local == "VariantIsASTNode") return 25;
    }
    return ctx.operator_precedence(oper);
}

static char
operator_associativity(const std::string& oper) {
    if (oper == "!=") return 'n';
    if (oper == "<") return 'n';
    if (oper == "<=") return 'n';
    if (oper == "==") return 'n';
    if (oper == ">") return 'n';
    if (oper == ">=") return 'n';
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
    get_scalar(parent, "op", parent_oper);
    get_scalar(child,  "op", child_oper);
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
    if (name == "expression_target") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "formals"))
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "formals");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "formals"))
                ctx.emit_token(")");
        }
        return true;
    }
    if (name == "with_binding") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(" := ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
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

    if (_local == "ArgItemASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "name"))
                ctx.emit_token("=");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "ArrayConstructorASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "args");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token(")");
        }
        return true;
    }

    if (_local == "ArrayLiteralASTNode") {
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

    if (_local == "ArrayTypeASTNode") {
        ctx.emit_keyword("array");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("]");
        return true;
    }

    if (_local == "AssignmentASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "target");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(" = ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "AssocConstructorASTNode") {
        ctx.emit_keyword("assoc");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "key_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(", ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("]");
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "args");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token(")");
        }
        return true;
    }

    if (_local == "AssocTypeASTNode") {
        ctx.emit_keyword("assoc");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "key_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(", ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("]");
        return true;
    }

    if (_local == "AugAssignASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "target");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "op", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "BaseNameItemASTNode") {
        {
            std::string _s;
            get_scalar(node, "dim_name", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "BasedimDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("basedim");
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "system_name", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_token(" = ");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "bases");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(" ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        return true;
    }

    if (_local == "BinaryOpASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "lhs");
            if (c) format_child_expr(node, *c, ctx, 'l');
        }
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "op", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "rhs");
            if (c) format_child_expr(node, *c, ctx, 'r');
        }
        return true;
    }

    if (_local == "BoolLiteralASTNode") {
        {
            std::string _s;
            get_scalar(node, "text", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "CallASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "callee");
            if (c) format_child_expr(node, *c, ctx, 'l');
        }
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "args");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token(")");
        return true;
    }

    if (_local == "CaseItemASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("case");
        ctx.emit_space();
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
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            if (seq) {
                ctx.push_indent();
                while (seq) {
                    ctx.emit_newline();
                    format_node(*seq, ctx);
                    seq = get_child_ptr(*seq, "next");
                }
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
        return true;
    }

    if (_local == "CharLiteralASTNode") {
        {
            std::string _s;
            get_scalar(node, "text", _s);
            const std::string _delimiter = "'";
            ctx.emit_token(_delimiter);
            bool _escaped = false;
            for (const char ch : _s) {
                if (_delimiter.find(ch) != std::string::npos && !_escaped)
                    ctx.emit_token("\\");
                ctx.emit_token(std::string(1, ch));
                if (ch == '\\') _escaped = !_escaped;
                else _escaped = false;
            }
            ctx.emit_token(_delimiter);
        }
        return true;
    }

    if (_local == "ConversionRuleASTNode") {
        ctx.emit_keyword("rule");
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "dst_dim", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_token(" = ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "factor");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "DefFunctionDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("def");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "params");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token(")");
        {
            if (get_child_ptr(node, "return_type"))
                ctx.emit_token(" -> ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "return_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            bool first = true;
            while (seq) {
                if (!first) {
                    ctx.emit_newline();
                }
                format_node(*seq, ctx);
                first = false;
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
        ctx.emit_token("::");
        return true;
    }

    if (_local == "DefParamASTNode") {
        {
            std::string _s;
            get_scalar(node, "mode", _s);
            if (_s == "ref")
                ctx.emit_keyword("ref");
        }
        {
            std::string _s;
            get_scalar(node, "mode", _s);
            if (_s == "ref")
                ctx.emit_token(" ");
        }
        {
            std::string _s;
            get_scalar(node, "mode", _s);
            if (_s == "own")
                ctx.emit_keyword("own");
        }
        {
            std::string _s;
            get_scalar(node, "mode", _s);
            if (_s == "own")
                ctx.emit_token(" ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(": ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "DefTypeSpecASTNode") {
        ctx.emit_keyword("def");
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "params");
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
        ctx.emit_token(") -> ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "return_type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "DeriveDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("derive");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "formals");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token(") -> (");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "outputs");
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
        ctx.emit_token("):");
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
        ctx.emit_token(";");
        {
            const ::bucle::ast::BaseASTNode* c = &node;
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        ctx.emit_newline();
        ctx.emit_token("::");
        return true;
    }

    if (_local == "DimBinaryOpASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "lhs");
            if (c) format_child_expr(node, *c, ctx, 'l');
        }
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "op", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "rhs");
            if (c) format_child_expr(node, *c, ctx, 'r');
        }
        return true;
    }

    if (_local == "DimDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("dim");
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "name", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_token(" = ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "dim_expr");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "DimNameASTNode") {
        {
            std::string _s;
            get_scalar(node, "name", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "DimNumberASTNode") {
        {
            std::string _s;
            get_scalar(node, "value", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "DimPowerASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "base");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token("^(");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "exponent");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token(")");
        return true;
    }

    if (_local == "DimUnaryOpASTNode") {
        {
            std::string _s;
            get_scalar(node, "op", _s);
            ctx.emit_token(_s);
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "operand");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "DynArrayConstructorASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "args");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token(")");
        }
        return true;
    }

    if (_local == "DynArrayTypeASTNode") {
        {
            std::string _s;
            get_scalar(node, "spelling", _s);
            if (_s.empty())
                ctx.emit_keyword("dynarray");
        }
        {
            std::string _s;
            get_scalar(node, "spelling", _s);
            if (_s == "vector")
                ctx.emit_keyword("vector");
        }
        {
            std::string _s;
            get_scalar(node, "spelling", _s);
            if (_s == "matrix")
                ctx.emit_keyword("matrix");
        }
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "dims"))
                ctx.emit_token(", ");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "dims");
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

    if (_local == "EnumTypeASTNode") {
        ctx.emit_keyword("enum");
        ctx.emit_token("[");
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
        ctx.emit_token("]");
        return true;
    }

    if (_local == "EnumValueASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "ident");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "ExpressionDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("expr");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "formals"))
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "formals");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "formals"))
                ctx.emit_token(")");
        }
        ctx.emit_token(" = ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "body");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "ExpressionGroupDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("expr");
        ctx.emit_token(" {");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "targets");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(", ");
                    format_variant("expression_target", *item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token("} = ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "body");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "FieldDeclASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(": ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "default"))
                ctx.emit_token(" = ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "default");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "FinalizationBlockASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("finalization");
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            bool first = true;
            while (seq) {
                if (!first) {
                    ctx.emit_newline();
                }
                format_node(*seq, ctx);
                first = false;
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
        ctx.emit_token("::");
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

    if (_local == "ForASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("for");
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "mutability", _s);
            if (_s == "ref")
                ctx.emit_keyword("ref");
        }
        {
            std::string _s;
            get_scalar(node, "mutability", _s);
            if (_s == "ref")
                ctx.emit_token(" ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "indices"))
                ctx.emit_token(" at ");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "indices");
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
        ctx.emit_token(" in ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "range");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        {
            if (get_child_ptr(node, "where"))
                ctx.emit_token(" where ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "where");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            bool first = true;
            while (seq) {
                if (!first) {
                    ctx.emit_newline();
                }
                format_node(*seq, ctx);
                first = false;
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
        ctx.emit_token("::");
        return true;
    }

    if (_local == "FormalParamASTNode") {
        {
            std::string _s;
            get_scalar(node, "name", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "GroupedValueDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            std::string _s;
            get_scalar(node, "mutability", _s);
            if (_s == "false")
                ctx.emit_keyword("let");
        }
        {
            std::string _s;
            get_scalar(node, "mutability", _s);
            if (_s == "true")
                ctx.emit_keyword("var");
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "names");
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
        ctx.emit_token(": ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(" = ");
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
        return true;
    }

    if (_local == "IdentifierASTNode") {
        {
            std::string _s;
            get_scalar(node, "name", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "IfASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "cond");
            if (c && c->hasToken())
                ctx.emit_comments_before(c->getToken().loc.line, c->getToken().loc.column);
        }
        ctx.emit_keyword("if");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "cond");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "then_body");
            bool first = true;
            while (seq) {
                if (!first) {
                    ctx.emit_newline();
                }
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            const ::bucle::ast::BaseASTNode* c = &node;
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "else_body");
            if (seq) {
                ctx.emit_newline();
                ctx.emit_keyword("else:");
                ctx.push_indent();
                while (seq) {
                    ctx.emit_newline();
                    format_node(*seq, ctx);
                    seq = get_child_ptr(*seq, "next");
                }
                ctx.pop_indent();
            }
        }
        ctx.push_indent();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "else_body");
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        ctx.emit_newline();
        ctx.emit_token("::");
        return true;
    }

    if (_local == "InitializationBlockASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("initialization");
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            bool first = true;
            while (seq) {
                if (!first) {
                    ctx.emit_newline();
                }
                format_node(*seq, ctx);
                first = false;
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
        ctx.emit_token("::");
        return true;
    }

    if (_local == "LetValueDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("let");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "type"))
                ctx.emit_token(": ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "type"))
                ctx.emit_token(" = ");
        }
        {
            if (!get_child_ptr(node, "type"))
                ctx.emit_token(" := ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        {
            if (get_child_ptr(node, "source_unit"))
                ctx.emit_token(" in ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "source_unit");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "ListConstructorASTNode") {
        ctx.emit_keyword("list");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("]");
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "args");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token(")");
        }
        return true;
    }

    if (_local == "ListTypeASTNode") {
        ctx.emit_keyword("list");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("]");
        return true;
    }

    if (_local == "ListingLiteralASTNode") {
        ctx.emit_token("{");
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
        ctx.emit_token("}");
        return true;
    }

    if (_local == "LoopControlASTNode") {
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

    if (_local == "MatchASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("match");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "items");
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
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "otherwise");
            std::string _present;
            get_scalar(node, "has_else", _present);
            if (seq || _present == "true") {
                ctx.emit_newline();
                ctx.emit_keyword("else:");
                ctx.push_indent();
                while (seq) {
                    ctx.emit_newline();
                    format_node(*seq, ctx);
                    seq = get_child_ptr(*seq, "next");
                }
                ctx.pop_indent();
            }
        }
        ctx.push_indent();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "otherwise");
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        {
            const ::bucle::ast::BaseASTNode* c = &node;
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        ctx.emit_newline();
        ctx.emit_token("::");
        return true;
    }

    if (_local == "MemberExprASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "object");
            if (c) format_child_expr(node, *c, ctx, 'l');
        }
        ctx.emit_token(".");
        {
            std::string _s;
            get_scalar(node, "member_name", _s);
            ctx.emit_token(_s);
        }
        {
            std::string _s;
            get_scalar(node, "bracket_kind", _s);
            if (_s == "()")
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "args");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            std::string _s;
            get_scalar(node, "bracket_kind", _s);
            if (_s == "()")
                ctx.emit_token(")");
        }
        {
            std::string _s;
            get_scalar(node, "bracket_kind", _s);
            if (_s == "[]")
                ctx.emit_token("[");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "bracket_args");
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
        {
            std::string _s;
            get_scalar(node, "bracket_kind", _s);
            if (_s == "[]")
                ctx.emit_token("]");
        }
        return true;
    }

    if (_local == "ModuleDeclarationASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("module");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "path");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(".");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        return true;
    }

    if (_local == "NumberLiteralASTNode") {
        {
            std::string _s;
            get_scalar(node, "text", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "PrefixDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("prefix");
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "name", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_token(" = ");
        {
            std::string _s;
            get_scalar(node, "factor", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "PrimitiveTypeASTNode") {
        {
            std::string _s;
            get_scalar(node, "name", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "ProgramASTNode") {
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "decls");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    format_node(*item, ctx);
                    const char* term = node_terminator(*item);
                    if (*term) ctx.emit_token(term);
                    ctx.emit_newline();
                    (void)first; first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        return true;
    }

    if (_local == "QuantityArrayTypeASTNode") {
        ctx.emit_keyword("quantity");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "dim_expr");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(", ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "size_node");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("]");
        return true;
    }

    if (_local == "QuantityTypeASTNode") {
        ctx.emit_keyword("quantity");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "dim_expr");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("]");
        return true;
    }

    if (_local == "RebaseDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("rebase");
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "target_name", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            bool first = true;
            while (seq) {
                if (!first) {
                    ctx.emit_newline();
                }
                format_node(*seq, ctx);
                first = false;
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
        ctx.emit_token("::");
        return true;
    }

    if (_local == "RecordTypeBodyASTNode") {
        ctx.emit_keyword("record");
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "fields");
            bool first = true;
            while (seq) {
                if (!first) {
                    ctx.emit_token(";");
                    ctx.emit_newline();
                }
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token(";");
        {
            const ::bucle::ast::BaseASTNode* c = &node;
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        ctx.emit_newline();
        ctx.emit_token("::");
        return true;
    }

    if (_local == "RefExprASTNode") {
        ctx.emit_keyword("ref");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "operand");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "RefTypeASTNode") {
        ctx.emit_keyword("ref");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("]");
        return true;
    }

    if (_local == "ReturnASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("return");
        {
            if (get_child_ptr(node, "value"))
                ctx.emit_token(" ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "RulesDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("rules");
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "source_name", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_token(" -> ");
        {
            std::string _s;
            get_scalar(node, "target_name", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "rules");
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
        ctx.emit_token(";");
        {
            const ::bucle::ast::BaseASTNode* c = &node;
            if (c && c->hasEndLoc())
                ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);
        }
        ctx.pop_indent();
        ctx.emit_newline();
        ctx.emit_token("::");
        return true;
    }

    if (_local == "SequenceItemASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "item");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "SetConstructorASTNode") {
        ctx.emit_keyword("set");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("]");
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "args");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token(")");
        }
        return true;
    }

    if (_local == "SetTypeASTNode") {
        ctx.emit_keyword("set");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("]");
        return true;
    }

    if (_local == "ShowDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("show");
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "target_name", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            bool first = true;
            while (seq) {
                if (!first) {
                    ctx.emit_newline();
                }
                format_node(*seq, ctx);
                first = false;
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
        ctx.emit_token("::");
        return true;
    }

    if (_local == "SliceSpecASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "lower");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        {
            std::string _s;
            get_scalar(node, "is_range", _s);
            if (_s == "true")
                ctx.emit_token(" .. ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "upper");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "SparseArrayTypeASTNode") {
        ctx.emit_keyword("sparsearray");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "dims"))
                ctx.emit_token(", ");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "dims");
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

    if (_local == "SparseMatrixConstructorASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "args");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token(")");
        }
        return true;
    }

    if (_local == "SparseMatrixTypeASTNode") {
        ctx.emit_keyword("sparsematrix");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "dims"))
                ctx.emit_token(", ");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "dims");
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

    if (_local == "StaticArrayTypeASTNode") {
        ctx.emit_keyword("array");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(", ");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "dims");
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

    if (_local == "StmtItemASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "stmt");
            if (c) format_node(*c, ctx);
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "stmt");
            if (c) {
                const char* term = node_terminator(*c);
                if (*term) ctx.emit_token(term);
            }
        }
        return true;
    }

    if (_local == "StringLiteralASTNode") {
        {
            std::string _s;
            get_scalar(node, "text", _s);
            std::string _delimiter = "\"";
            ctx.emit_token(_delimiter);
            bool _escaped = false;
            for (const char ch : _s) {
                if (_delimiter.find(ch) != std::string::npos && !_escaped)
                    ctx.emit_token("\\");
                ctx.emit_token(std::string(1, ch));
                if (ch == '\\') _escaped = !_escaped;
                else _escaped = false;
            }
            ctx.emit_token(_delimiter);
        }
        return true;
    }

    if (_local == "StringSliceASTNode") {
        ctx.emit_keyword("string");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "specs");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token("](");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "source");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token(")");
        return true;
    }

    if (_local == "SubscriptASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "object");
            if (c) format_child_expr(node, *c, ctx, 'l');
        }
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "indices");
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

    if (_local == "SymbolicASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_token("@");
        {
            std::string _s;
            get_scalar(node, "operation_name", _s);
            ctx.emit_token(_s);
        }
        {
            if (get_child_ptr(node, "params"))
                ctx.emit_token("[");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "params");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "params"))
                ctx.emit_token("]");
        }
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "operands");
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

    if (_local == "SymbolicParamASTNode") {
        {
            std::string _s;
            get_scalar(node, "key_name", _s);
            ctx.emit_token(_s);
        }
        {
            std::string _s;
            get_scalar(node, "binder", _s);
            if (_s == "eq")
                ctx.emit_token(" = ");
        }
        {
            std::string _s;
            get_scalar(node, "binder", _s);
            if (_s == "colon")
                ctx.emit_token(":");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        {
            std::string _s;
            get_scalar(node, "is_range", _s);
            if (_s == "true")
                ctx.emit_token(" .. ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "upper");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "TupleLiteralASTNode") {
        ctx.emit_token("(");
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
        ctx.emit_token(")");
        return true;
    }

    if (_local == "TupleTypeASTNode") {
        ctx.emit_keyword("tuple");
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

    if (_local == "TupleUnpackASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            std::string _s;
            get_scalar(node, "mutability", _s);
            if (_s == "false")
                ctx.emit_keyword("let");
        }
        {
            std::string _s;
            get_scalar(node, "mutability", _s);
            if (_s == "true")
                ctx.emit_keyword("var");
        }
        {
            std::string _s;
            get_scalar(node, "declare", _s);
            if (_s == "true")
                ctx.emit_token(" ");
        }
        {
            std::string _s;
            get_scalar(node, "declare", _s);
            if (_s == "true")
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "targets");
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
        {
            std::string _s;
            get_scalar(node, "declare", _s);
            if (_s == "true")
                ctx.emit_token(")");
        }
        {
            if (get_child_ptr(node, "type"))
                ctx.emit_token(": ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "type"))
                ctx.emit_token(" = ");
        }
        {
            std::string _s;
            get_scalar(node, "declare", _s);
            if (!get_child_ptr(node, "type") && _s == "true")
                ctx.emit_token(" := ");
        }
        {
            std::string _s;
            get_scalar(node, "declare", _s);
            if (_s == "false")
                ctx.emit_token(" = ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "TypeCaseItemASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("case");
        ctx.emit_space();
        ctx.emit_keyword("type");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(":");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            if (seq) {
                ctx.push_indent();
                while (seq) {
                    ctx.emit_newline();
                    format_node(*seq, ctx);
                    seq = get_child_ptr(*seq, "next");
                }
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
        return true;
    }

    if (_local == "TypeDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("type");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(" = ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "body");
            if (c) format_node(*c, ctx);
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "body");
            if (c) {
                const char* term = node_terminator(*c);
                if (*term) ctx.emit_token(term);
            }
        }
        return true;
    }

    if (_local == "UnaryOpASTNode") {
        {
            std::string _s;
            get_scalar(node, "op", _s);
            if (_s == "not")
                ctx.emit_keyword("not");
        }
        {
            std::string _s;
            get_scalar(node, "op", _s);
            if (_s == "not")
                ctx.emit_token(" ");
        }
        {
            std::string _s;
            get_scalar(node, "op", _s);
            if (_s == "+")
                ctx.emit_token("+");
        }
        {
            std::string _s;
            get_scalar(node, "op", _s);
            if (_s == "-")
                ctx.emit_token("-");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "operand");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "UnitDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("unit");
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "name", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_token(" = ");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "dim_expr");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "UsesDeclarationASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("import");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "path");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(".");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            std::string _s;
            get_scalar(node, "alias", _s);
            if (!_s.empty())
                ctx.emit_token(" as ");
        }
        {
            std::string _s;
            get_scalar(node, "alias", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "UsingDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("using");
        ctx.emit_space();
        {
            std::string _s;
            get_scalar(node, "system_name", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            bool first = true;
            while (seq) {
                if (!first) {
                    ctx.emit_newline();
                }
                format_node(*seq, ctx);
                first = false;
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
        ctx.emit_token("::");
        return true;
    }

    if (_local == "VarValueDeclASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("var");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "type"))
                ctx.emit_token(": ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        {
            if (!get_child_ptr(node, "type"))
                ctx.emit_token(" := ");
        }
        {
            if (get_child_ptr(node, "type") &&
                get_child_ptr(node, "value"))
                ctx.emit_token(" = ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        {
            if (get_child_ptr(node, "source_unit"))
                ctx.emit_token(" in ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "source_unit");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "VariantAsASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_space();
        ctx.emit_keyword("as");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "VariantIsASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "value");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_space();
        ctx.emit_keyword("is");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "ViewConstructorASTNode") {
        ctx.emit_keyword("view");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token(", ");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "specs");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token("]");
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token("(");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "args");
            bool first = true;
            while (seq) {
                if (!first) ctx.emit_token(", ");
                format_node(*seq, ctx);
                first = false;
                seq = get_child_ptr(*seq, "next");
            }
        }
        {
            if (get_child_ptr(node, "args"))
                ctx.emit_token(")");
        }
        return true;
    }

    if (_local == "ViewTypeASTNode") {
        ctx.emit_keyword("view");
        ctx.emit_token("[");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "element_type");
            if (c) format_node(*c, ctx);
        }
        {
            if (get_child_ptr(node, "dims"))
                ctx.emit_token(", ");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "dims");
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

    if (_local == "WhileASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "cond");
            if (c && c->hasToken())
                ctx.emit_comments_before(c->getToken().loc.line, c->getToken().loc.column);
        }
        ctx.emit_keyword("while");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "cond");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            bool first = true;
            while (seq) {
                if (!first) {
                    ctx.emit_newline();
                }
                format_node(*seq, ctx);
                first = false;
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
        ctx.emit_token("::");
        return true;
    }

    if (_local == "WithASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        ctx.emit_keyword("with");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "bindings");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token("; ");
                    format_variant("with_binding", *item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        ctx.emit_token(":");
        ctx.push_indent();
        ctx.emit_newline();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "body");
            bool first = true;
            while (seq) {
                if (!first) {
                    ctx.emit_newline();
                }
                format_node(*seq, ctx);
                first = false;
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
        ctx.emit_token("::");
        return true;
    }

    return false;
}

bool GeneratedBucharFormatter::format(
    const ::bucle::ast::BaseASTNode& root,
    const ::bucle::fmt::CommentMap& comments,
    const ::bucle::fmt::FmtOptions& opts,
    std::ostream& out,
    ::bucle::fmt::FmtResult& result)
{
    ::bucle::fmt::FmtContext ctx(opts, comments, prec_table_, out);
    if (!format_node(root, ctx)) {
        result.error("GeneratedBucharFormatter: unrecognised root node");
        return false;
    }
    ctx.emit_remaining_comments();
    if (opts.trailing_newline) out.put('\n');
    return true;
}

GeneratedBucharFormatter::GeneratedBucharFormatter() {
    prec_table_["!="] = 20;
    prec_table_["%"] = 50;
    prec_table_["*"] = 50;
    prec_table_["+"] = 40;
    prec_table_["-"] = 40;
    prec_table_["/"] = 50;
    prec_table_["//"] = 50;
    prec_table_["<"] = 20;
    prec_table_["<<"] = 30;
    prec_table_["<="] = 20;
    prec_table_["=="] = 20;
    prec_table_[">"] = 20;
    prec_table_["><"] = 50;
    prec_table_[">="] = 20;
    prec_table_[">>"] = 30;
    prec_table_["^"] = 70;
    prec_table_["and"] = 14;
    prec_table_["nand"] = 14;
    prec_table_["not"] = 16;
    prec_table_["or"] = 10;
    prec_table_["shl"] = 30;
    prec_table_["shr"] = 30;
    prec_table_["xor"] = 12;
}

} } } } 