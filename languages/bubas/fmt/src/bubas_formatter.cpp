// =============================================
// File: languages\bubas\fmt\src\bubas_formatter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/fmt/bubas_formatter.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/fmt/fmt_context.hpp>
#include <ostream>
#include <string>

namespace bucle { namespace langs { namespace bubas { namespace fmt { 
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
        if (local == "UnaryOperatorASTNode" && oper == "not") return 30;
        if (local == "UnaryOperatorASTNode") return 65;
    }
    return ctx.operator_precedence(oper);
}

static char
operator_associativity(const std::string& oper) {
    if (oper == "<") return 'n';
    if (oper == "<=") return 'n';
    if (oper == "<>") return 'n';
    if (oper == "=") return 'n';
    if (oper == ">") return 'n';
    if (oper == ">=") return 'n';
    if (oper == "^") return 'n';
    return 'l';
}

} // namespace

static bool format_node(const ::bucle::ast::BaseASTNode& node, ::bucle::fmt::FmtContext& ctx);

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
format_node(const ::bucle::ast::BaseASTNode& node, ::bucle::fmt::FmtContext& ctx) {
    std::string type_name;
    if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), type_name))
        return false;
    const auto _sep = type_name.rfind("::");
    const std::string& _local = (_sep != std::string::npos) ? type_name.substr(_sep + 2) : type_name;

    if (_local == "ArrayAccessASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "array_var");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "index");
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

    if (_local == "AssignmentASTNode") {
        ctx.emit_keyword("LET");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "target");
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

    if (_local == "CommandCountASTNode") {
        ctx.emit_keyword("COMMANDCOUNT");
        return true;
    }

    if (_local == "DimStatementASTNode") {
        ctx.emit_keyword("DIM");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "ident");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "dimensions");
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

    if (_local == "ForStatementASTNode") {
        ctx.emit_keyword("FOR");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "variable");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_space();
        ctx.emit_token("=");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "from");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_space();
        ctx.emit_keyword("TO");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "to");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        {
            if (get_child_ptr(node, "step"))
                ctx.emit_token(" STEP ");
        }
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "step");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "FunctionCallASTNode") {
        ctx.emit_keyword("FN");
        ctx.emit_space();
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
        ctx.emit_keyword("DEF");
        ctx.emit_space();
        ctx.emit_keyword("FN");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "name");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "parameters");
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
        ctx.emit_space();
        ctx.emit_token("=");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "body");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "GosubStatementASTNode") {
        ctx.emit_keyword("GOSUB");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "target");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "GotoStatementASTNode") {
        ctx.emit_keyword("GOTO");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "target");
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
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "type");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "IfStatementASTNode") {
        ctx.emit_keyword("IF");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "condition");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_space();
        ctx.emit_keyword("THEN");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "then_branch");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(" : ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        return true;
    }

    if (_local == "InputStatementASTNode") {
        ctx.emit_keyword("INPUT");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "target");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "LineNumberASTNode") {
        ctx.emit_comments_before(
            node.hasToken() ? node.getToken().loc.line : 0u,
            node.hasToken() ? node.getToken().loc.column : 0u);
        {
            std::string _s;
            get_scalar(node, "text", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "MillisecondsASTNode") {
        ctx.emit_keyword("MSEC");
        return true;
    }

    if (_local == "NextStatementASTNode") {
        ctx.emit_keyword("NEXT");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "variable");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "NumberASTNode") {
        {
            std::string _s;
            get_scalar(node, "text", _s);
            ctx.emit_token(_s);
        }
        {
            std::string _s;
            get_scalar(node, "text", _s);
            if (_s.empty())
                ctx.emit_keyword("PI");
        }
        return true;
    }

    if (_local == "NumericTypeASTNode") {
        return true;
    }

    if (_local == "NumericUnaryFunctionASTNode") {
        {
            std::string _s;
            get_scalar(node, "name", _s);
            ctx.emit_identifier(_s);
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "arg");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "PrintExpressionItemASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "expression");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "PrintSeparatorItemASTNode") {
        {
            std::string _s;
            get_scalar(node, "symbol", _s);
            ctx.emit_token(_s);
        }
        return true;
    }

    if (_local == "PrintStatementASTNode") {
        ctx.emit_keyword("PRINT");
        {
            if (get_child_ptr(node, "sequence"))
                ctx.emit_token(" ");
        }
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "sequence");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        return true;
    }

    if (_local == "ProgramBlockASTNode") {
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "lines");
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
        return true;
    }

    if (_local == "ProgramLineASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "line_number");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "statements");
            bool first = true;
            while (seq) {
                const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, "item");
                if (item) {
                    if (!first) ctx.emit_token(" : ");
                    format_node(*item, ctx);
                    first = false;
                }
                seq = get_child_ptr(*seq, "next");
            }
        }
        return true;
    }

    if (_local == "RandomNumberASTNode") {
        ctx.emit_keyword("RND");
        return true;
    }

    if (_local == "ReturnStatementASTNode") {
        ctx.emit_keyword("RETURN");
        return true;
    }

    if (_local == "SequenceItemASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "item");
            if (c) format_node(*c, ctx);
        }
        return true;
    }

    if (_local == "ShellCallASTNode") {
        ctx.emit_keyword("SHELL");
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

    if (_local == "StopStatementASTNode") {
        ctx.emit_keyword("STOP");
        return true;
    }

    if (_local == "StringASTNode") {
        ctx.emit_token("\"");
        {
            std::string _s;
            get_scalar(node, "text", _s);
            ctx.emit_token(_s);
        }
        ctx.emit_token("\"");
        return true;
    }

    if (_local == "StringArgNumericFunctionASTNode") {
        {
            std::string _s;
            get_scalar(node, "name", _s);
            ctx.emit_identifier(_s);
        }
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "arg");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        return true;
    }

    if (_local == "StringSliceASTNode") {
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "string");
            if (c) format_node(*c, ctx);
        }
        ctx.emit_token("(");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "from");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_space();
        ctx.emit_keyword("TO");
        ctx.emit_space();
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "to_bound");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token(")");
        return true;
    }

    if (_local == "StringTypeASTNode") {
        ctx.emit_token("$");
        return true;
    }

    if (_local == "StringUnaryFunctionASTNode") {
        {
            std::string _s;
            get_scalar(node, "name", _s);
            ctx.emit_identifier(_s);
        }
        ctx.emit_token("$(");
        {
            const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "arg");
            if (c) format_child_expr(node, *c, ctx, 0);
        }
        ctx.emit_token(")");
        return true;
    }

    if (_local == "TicksASTNode") {
        ctx.emit_keyword("TICKS");
        return true;
    }

    if (_local == "TimerASTNode") {
        ctx.emit_keyword("TIMER");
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

    return false;
}

bool GeneratedBubasFormatter::format(
    const ::bucle::ast::BaseASTNode& root,
    const ::bucle::fmt::CommentMap& comments,
    const ::bucle::fmt::FmtOptions& opts,
    std::ostream& out,
    ::bucle::fmt::FmtResult& result)
{
    ::bucle::fmt::FmtContext ctx(opts, comments, prec_table_, out);
    if (!format_node(root, ctx)) {
        result.error("GeneratedBubasFormatter: unrecognised root node");
        return false;
    }
    ctx.emit_remaining_comments();
    if (opts.trailing_newline) out.put('\n');
    return true;
}

GeneratedBubasFormatter::GeneratedBubasFormatter() {
    prec_table_["*"] = 60;
    prec_table_["+"] = 50;
    prec_table_["-"] = 50;
    prec_table_["/"] = 60;
    prec_table_["<"] = 40;
    prec_table_["<="] = 40;
    prec_table_["<>"] = 40;
    prec_table_["="] = 40;
    prec_table_[">"] = 40;
    prec_table_[">="] = 40;
    prec_table_["^"] = 70;
    prec_table_["and"] = 20;
    prec_table_["not"] = 30;
    prec_table_["or"] = 10;
}

} } } } 