// =============================================
// File: src/gen/emit_fmt_package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_fmt_package.hpp>

#include "embedded_templates.hpp"
#include <bucle/gen/gen_common.hpp>
#include <bucle/gen/tpl_render.hpp>
#include <bucle/fmt/fmt_opcode.hpp>
#include <bucle/util/fs_utils.hpp>

#include <algorithm>
#include <cctype>
#include <filesystem>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cppgen::fmtgen {

namespace {

// ── file writing ──────────────────────────────────────────────────────────────

bool write_file(const fs::path& path, const std::string& body, std::string* err) {
    std::string fsErr;
    if (!::bucle::cli::fsutil::ensure_parent_dir(path, &fsErr)) {
        if (err) *err = fsErr;
        return false;
    }
    std::ofstream out(path, std::ios::binary | std::ios::trunc);
    if (!out) {
        if (err) *err = "cannot open output file: " + path.string();
        return false;
    }
    out << body;
    if (!out) {
        if (err) *err = "failed to write: " + path.string();
        return false;
    }
    return true;
}

// ── name helpers ─────────────────────────────────────────────────────────────

static std::string to_pascal(const std::string& lang) {
    // "pascalli" -> "Pascalli"
    if (lang.empty()) return lang;
    std::string s = lang;
    s[0] = static_cast<char>(std::toupper(static_cast<unsigned char>(s[0])));
    return s;
}

static std::string to_upper(const std::string& s) {
    std::string u = s;
    for (auto& c : u) c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
    return u;
}

static std::string to_lower(const std::string& s) {
    std::string l = s;
    for (auto& c : l) c = static_cast<char>(std::tolower(static_cast<unsigned char>(c)));
    return l;
}

// Field names in FieldDescriptor are stored lowercase; the fmt.json uses UPPERCASE.
// Lower the field name so the generated get_child_ptr/get_scalar calls match.
static std::string field_lower(const std::string& f) { return to_lower(f); }

// ── keyword_case enum string ──────────────────────────────────────────────────

static const char* keyword_case_enum(const ::bucle::fmt::KeywordCase kc) {
    switch (kc) {
        case ::bucle::fmt::KeywordCase::Lower:    return "::bucle::fmt::KeywordCase::Lower";
        case ::bucle::fmt::KeywordCase::Upper:    return "::bucle::fmt::KeywordCase::Upper";
        case ::bucle::fmt::KeywordCase::Preserve: return "::bucle::fmt::KeywordCase::Preserve";
    }
    return "::bucle::fmt::KeywordCase::Lower";
}

// ── emit one instruction as a C++ statement ───────────────────────────────────

static void emit_instruction(std::ostream& os,
                              const ::bucle::fmt::FmtPackage& pkg,
                              const ::bucle::fmt::FmtInstruction& instr,
                              const std::string& indent) {
    using Op = ::bucle::fmt::FmtOpcode;

    switch (instr.opcode) {
        case Op::EmitCommentsBefore:
            os << indent << "ctx.emit_comments_before(\n";
            os << indent << "    node.hasToken() ? node.getToken().loc.line : 0u,\n";
            os << indent << "    node.hasToken() ? node.getToken().loc.column : 0u);\n";
            break;

        case Op::EmitCommentsBeforeChild:
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    if (c && c->hasToken())\n";
            os << indent << "        ctx.emit_comments_before(c->getToken().loc.line, c->getToken().loc.column);\n";
            os << indent << "}\n";
            break;

        case Op::EmitCommentsBeforeEnd:
            // No field: the node's own closer; a field: that child's closer.
            os << indent << "{\n";
            if (instr.arg0.empty()) {
                os << indent << "    const ::bucle::ast::BaseASTNode* c = &node;\n";
            } else {
                os << indent << "    const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "
                   << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            }
            os << indent << "    if (c && c->hasEndLoc())\n";
            os << indent << "        ctx.emit_comments_before_end(c->getEndLoc().line, c->getEndLoc().column);\n";
            os << indent << "}\n";
            break;

        case Op::EmitKeyword:
            os << indent << "ctx.emit_keyword(" << ::bucle::gen::cxx_string_literal(instr.arg0) << ");\n";
            break;

        case Op::EmitToken:
            os << indent << "ctx.emit_token(" << ::bucle::gen::cxx_string_literal(instr.arg0) << ");\n";
            break;

        case Op::EmitSpace:
            os << indent << "ctx.emit_space();\n";
            break;

        case Op::EmitNewline:
            os << indent << "ctx.emit_newline();\n";
            break;

        case Op::PushIndent:
            os << indent << "ctx.push_indent();\n";
            break;

        case Op::PopIndent:
            os << indent << "ctx.pop_indent();\n";
            break;

        case Op::VisitChild:
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    if (c) format_node(*c, ctx);\n";
            os << indent << "}\n";
            break;

        case Op::VisitChildExpr:
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    if (c) format_child_expr(node, *c, ctx, "
               << (instr.arg1 == "left" ? "'l'" : instr.arg1 == "right" ? "'r'" : "0") << ");\n";
            os << indent << "}\n";
            break;

        case Op::VisitSequence: {
            const bool is_separator = (instr.arg2 == "separator");
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    bool first = true;\n";
            os << indent << "    while (seq) {\n";
            os << indent << "        const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, \"item\");\n";
            os << indent << "        if (item) {\n";
            // BUCLE/FMT-8: an optional variant formats each item instead.
            const std::string format_item = instr.arg3.empty()
                ? std::string("format_node(*item, ctx);")
                : "format_variant(" + ::bucle::gen::cxx_string_literal(instr.arg3) + ", *item, ctx);";
            if (is_separator) {
                // separator: put the separator BETWEEN items
                os << indent << "            if (!first) { ctx.emit_token("
                   << ::bucle::gen::cxx_string_literal(instr.arg1) << "); ctx.emit_newline(); }\n";
                os << indent << "            " << format_item << "\n";
                os << indent << "            first = false;\n";
            } else {
                // Fixed or per-hook terminator: put it AFTER each item, then newline.
                os << indent << "            " << format_item << "\n";
                if (instr.arg2 == "hook_terminator") {
                    os << indent << "            const char* term = node_terminator(*item);\n";
                    os << indent << "            if (*term) ctx.emit_token(term);\n";
                } else if (!instr.arg1.empty()) {
                    os << indent << "            ctx.emit_token("
                       << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
                }
                os << indent << "            ctx.emit_newline();\n";
                os << indent << "            (void)first; first = false;\n";
            }
            os << indent << "        }\n";
            os << indent << "        seq = get_child_ptr(*seq, \"next\");\n";
            os << indent << "    }\n";
            os << indent << "}\n";
            break;
        }

        case Op::VisitInlineSequence:
            // Like visit_sequence but emits only the separator token between items — no emit_newline().
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    bool first = true;\n";
            os << indent << "    while (seq) {\n";
            os << indent << "        const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, \"item\");\n";
            os << indent << "        if (item) {\n";
            if (!instr.arg1.empty()) {
                os << indent << "            if (!first) ctx.emit_token("
                   << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
            }
            os << indent << "            format_node(*item, ctx);\n";
            os << indent << "            first = false;\n";
            os << indent << "        }\n";
            os << indent << "        seq = get_child_ptr(*seq, \"next\");\n";
            os << indent << "    }\n";
            os << indent << "}\n";
            break;

        case Op::EmitIdentifier:
            os << indent << "{\n";
            os << indent << "    std::string _s;\n";
            os << indent << "    get_scalar(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ", _s);\n";
            os << indent << "    ctx."
               << (pkg.preserveIdentifierCase ? "emit_token" : "emit_identifier")
               << "(_s);\n";
            os << indent << "}\n";
            break;

        case Op::EmitScalar:
            os << indent << "{\n";
            os << indent << "    std::string _s;\n";
            os << indent << "    get_scalar(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ", _s);\n";
            os << indent << "    ctx.emit_token(_s);\n";
            os << indent << "}\n";
            break;

        case Op::EmitString:
            os << indent << "{\n";
            os << indent << "    std::string _s;\n";
            os << indent << "    get_scalar(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ", _s);\n";
            os << indent << "    std::string _delimiter = "
               << ::bucle::gen::cxx_string_literal(pkg.stringDelimiter) << ";\n";
            if (!pkg.alternateStringDelimiter.empty()) {
                os << indent << "    const std::string _alternate = "
                   << ::bucle::gen::cxx_string_literal(pkg.alternateStringDelimiter) << ";\n";
                os << indent << "    if (_s.find(_delimiter) != std::string::npos &&\n";
                os << indent << "        _s.find(_alternate) == std::string::npos)\n";
                os << indent << "        _delimiter = _alternate;\n";
            }
            os << indent << "    ctx.emit_token(_delimiter);\n";
            if (pkg.stringEscape == "backslash") {
                os << indent << "    bool _escaped = false;\n";
                os << indent << "    for (const char ch : _s) {\n";
                os << indent << "        if (_delimiter.find(ch) != std::string::npos && !_escaped)\n";
                os << indent << "            ctx.emit_token(\"\\\\\");\n";
                os << indent << "        ctx.emit_token(std::string(1, ch));\n";
                os << indent << "        if (ch == '\\\\') _escaped = !_escaped;\n";
                os << indent << "        else _escaped = false;\n";
                os << indent << "    }\n";
            } else {
                os << indent << "    ctx.emit_token(_s);\n";
            }
            os << indent << "    ctx.emit_token(_delimiter);\n";
            os << indent << "}\n";
            break;

        // A character literal. Its payload is one character, so there is no
        // alternate-delimiter choice to make: the only escaping question is the
        // delimiter itself and the backslash that escapes it, which the
        // package's stringEscape policy already answers for a string.
        case Op::EmitChar:
            os << indent << "{\n";
            os << indent << "    std::string _s;\n";
            os << indent << "    get_scalar(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ", _s);\n";
            os << indent << "    const std::string _delimiter = "
               << ::bucle::gen::cxx_string_literal(pkg.charDelimiter) << ";\n";
            os << indent << "    ctx.emit_token(_delimiter);\n";
            if (pkg.stringEscape == "backslash") {
                os << indent << "    bool _escaped = false;\n";
                os << indent << "    for (const char ch : _s) {\n";
                os << indent << "        if (_delimiter.find(ch) != std::string::npos && !_escaped)\n";
                os << indent << "            ctx.emit_token(\"\\\\\");\n";
                os << indent << "        ctx.emit_token(std::string(1, ch));\n";
                os << indent << "        if (ch == '\\\\') _escaped = !_escaped;\n";
                os << indent << "        else _escaped = false;\n";
                os << indent << "    }\n";
            } else {
                os << indent << "    ctx.emit_token(_s);\n";
            }
            os << indent << "    ctx.emit_token(_delimiter);\n";
            os << indent << "}\n";
            break;

        case Op::VisitChildGuarded:
            // If child non-null: newline (at outer depth), keyword, push_indent, newline (at inner depth), visit, pop_indent.
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    if (c) {\n";
            os << indent << "        ctx.emit_newline();\n";
            os << indent << "        ctx.emit_keyword(" << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
            os << indent << "        ctx.push_indent();\n";
            os << indent << "        ctx.emit_newline();\n";
            os << indent << "        format_node(*c, ctx);\n";
            os << indent << "        ctx.pop_indent();\n";
            os << indent << "    }\n";
            os << indent << "}\n";
            break;

        case Op::VisitNodeSequenceGuarded:
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            // BUCLE/FMT-8: an optional scalar keeps the block when its body is
            // empty - BUCHAR's `match` records an empty `else:` as has_else.
            if (instr.arg2.empty()) {
                os << indent << "    if (seq) {\n";
            } else {
                os << indent << "    std::string _present;\n";
                os << indent << "    get_scalar(node, "
                   << ::bucle::gen::cxx_string_literal(field_lower(instr.arg2)) << ", _present);\n";
                os << indent << "    if (seq || _present == \"true\") {\n";
            }
            os << indent << "        ctx.emit_newline();\n";
            os << indent << "        ctx.emit_keyword(" << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
            os << indent << "        ctx.push_indent();\n";
            os << indent << "        while (seq) {\n";
            os << indent << "            ctx.emit_newline();\n";
            os << indent << "            format_node(*seq, ctx);\n";
            os << indent << "            seq = get_child_ptr(*seq, \"next\");\n";
            os << indent << "        }\n";
            os << indent << "        ctx.pop_indent();\n";
            os << indent << "    }\n";
            os << indent << "}\n";
            break;

        case Op::EmitTokenIfChild:
            // If child is non-null: emit the token.
            os << indent << "{\n";
            os << indent << "    if (get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << "))\n";
            os << indent << "        ctx.emit_token(" << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
            os << indent << "}\n";
            break;

        case Op::EmitNewlineIfChild:
            // If child is non-null: break the line, as emit_newline does.
            os << indent << "{\n";
            os << indent << "    if (get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << "))\n";
            os << indent << "        ctx.emit_newline();\n";
            os << indent << "}\n";
            break;

        case Op::EmitKeywordIfChild:
            // If child is non-null: emit the keyword, case-normalized.
            os << indent << "{\n";
            os << indent << "    if (get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << "))\n";
            os << indent << "        ctx.emit_keyword(" << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
            os << indent << "}\n";
            break;

        case Op::EmitTokenIfNoChild:
            os << indent << "{\n";
            os << indent << "    if (!get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << "))\n";
            os << indent << "        ctx.emit_token(" << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
            os << indent << "}\n";
            break;

        case Op::EmitTokenIfScalar:
        case Op::EmitKeywordIfScalar:
            os << indent << "{\n";
            os << indent << "    std::string _s;\n";
            os << indent << "    get_scalar(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ", _s);\n";
            os << indent << "    if (_s == "
               << ::bucle::gen::cxx_string_literal(instr.arg1) << ")\n";
            os << indent << "        ctx."
               << (instr.opcode == Op::EmitKeywordIfScalar ? "emit_keyword(" : "emit_token(")
               << ::bucle::gen::cxx_string_literal(instr.arg2) << ");\n";
            os << indent << "}\n";
            break;

        case Op::EmitTokenIfNonemptyScalar:
            os << indent << "{\n";
            os << indent << "    std::string _s;\n";
            os << indent << "    get_scalar(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ", _s);\n";
            os << indent << "    if (!_s.empty())\n";
            os << indent << "        ctx.emit_token("
               << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
            os << indent << "}\n";
            break;

        case Op::EmitKeywordIfEmptyScalar:
            os << indent << "{\n";
            os << indent << "    std::string _s;\n";
            os << indent << "    get_scalar(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ", _s);\n";
            os << indent << "    if (_s.empty())\n";
            os << indent << "        ctx.emit_keyword("
               << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
            os << indent << "}\n";
            break;

        case Op::EmitChildTerminator:
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    if (c) {\n";
            os << indent << "        const char* term = node_terminator(*c);\n";
            os << indent << "        if (*term) ctx.emit_token(term);\n";
            os << indent << "    }\n";
            os << indent << "}\n";
            break;

        case Op::EmitTokenIfNoChildAndScalar:
            os << indent << "{\n";
            os << indent << "    std::string _s;\n";
            os << indent << "    get_scalar(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg1)) << ", _s);\n";
            os << indent << "    if (!get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ") && _s == "
               << ::bucle::gen::cxx_string_literal(instr.arg2) << ")\n";
            os << indent << "        ctx.emit_token("
               << ::bucle::gen::cxx_string_literal(instr.arg3) << ");\n";
            os << indent << "}\n";
            break;

        case Op::EmitTokenIfChildren:
            os << indent << "{\n";
            os << indent << "    if (get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ") &&\n";
            os << indent << "        get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg1)) << "))\n";
            os << indent << "        ctx.emit_token("
               << ::bucle::gen::cxx_string_literal(instr.arg2) << ");\n";
            os << indent << "}\n";
            break;

        case Op::VisitNodeSequence: {
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    bool first = true;\n";
            os << indent << "    while (seq) {\n";
            if (instr.arg2 == "separator") {
                os << indent << "        if (!first) {\n";
                if (!instr.arg1.empty()) {
                    os << indent << "            ctx.emit_token("
                       << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
                }
                os << indent << "            ctx.emit_newline();\n";
                os << indent << "        }\n";
                os << indent << "        format_node(*seq, ctx);\n";
                os << indent << "        first = false;\n";
            } else {
                os << indent << "        format_node(*seq, ctx);\n";
                if (instr.arg2 == "hook_terminator") {
                    os << indent << "        const char* term = node_terminator(*seq);\n";
                    os << indent << "        if (*term) ctx.emit_token(term);\n";
                } else if (!instr.arg1.empty()) {
                    os << indent << "        ctx.emit_token("
                       << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
                }
                os << indent << "        ctx.emit_newline();\n";
                os << indent << "        (void)first; first = false;\n";
            }
            os << indent << "        seq = get_child_ptr(*seq, \"next\");\n";
            os << indent << "    }\n";
            os << indent << "}\n";
            break;
        }

        case Op::VisitInlineNodeSequence:
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    bool first = true;\n";
            os << indent << "    while (seq) {\n";
            if (!instr.arg1.empty()) {
                os << indent << "        if (!first) ctx.emit_token("
                   << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
            }
            os << indent << "        format_node(*seq, ctx);\n";
            os << indent << "        first = false;\n";
            os << indent << "        seq = get_child_ptr(*seq, \"next\");\n";
            os << indent << "    }\n";
            os << indent << "}\n";
            break;

        case Op::VisitInlineSequenceAs:
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    bool first = true;\n";
            os << indent << "    while (seq) {\n";
            os << indent << "        const ::bucle::ast::BaseASTNode* item = get_child_ptr(*seq, \"item\");\n";
            os << indent << "        if (item) {\n";
            if (!instr.arg1.empty()) {
                os << indent << "            if (!first) ctx.emit_token("
                   << ::bucle::gen::cxx_string_literal(instr.arg1) << ");\n";
            }
            os << indent << "            format_variant("
               << ::bucle::gen::cxx_string_literal(instr.arg2) << ", *item, ctx);\n";
            os << indent << "            first = false;\n";
            os << indent << "        }\n";
            os << indent << "        seq = get_child_ptr(*seq, \"next\");\n";
            os << indent << "    }\n";
            os << indent << "}\n";
            break;

        case Op::VisitChildAs:
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* c = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    if (c) format_variant("
               << ::bucle::gen::cxx_string_literal(instr.arg2) << ", *c, ctx);\n";
            os << indent << "}\n";
            break;

        case Op::VisitNodeSequenceIndented:
            os << indent << "{\n";
            os << indent << "    const ::bucle::ast::BaseASTNode* seq = get_child_ptr(node, "
               << ::bucle::gen::cxx_string_literal(field_lower(instr.arg0)) << ");\n";
            os << indent << "    if (seq) {\n";
            os << indent << "        ctx.push_indent();\n";
            os << indent << "        while (seq) {\n";
            os << indent << "            ctx.emit_newline();\n";
            os << indent << "            format_node(*seq, ctx);\n";
            os << indent << "            seq = get_child_ptr(*seq, \"next\");\n";
            os << indent << "        }\n";
            os << indent << "        ctx.pop_indent();\n";
            os << indent << "    }\n";
            os << indent << "}\n";
            break;
    }
}

// ── emit formatter.cpp ────────────────────────────────────────────────────────

static std::string emit_formatter_source(const ::bucle::fmt::FmtPackage& pkg,
                                          const FmtEmitOptions& opt,
                                          const std::string& relPath) {
    const std::string pascal = to_pascal(pkg.language);
    const std::string CLASS  = "Generated" + pascal + "Formatter";
    const std::string hdrInc = "bucle/langs/" + pkg.language + "/fmt/" + pkg.language + "_formatter.hpp";
    bool hasTerminators = false;
    for (const auto& [nodeType, hook] : ::bucle::gen::sorted_by_key(pkg.hooks)) {
        (void)nodeType;
        if (!hook.terminator.empty()) {
            hasTerminators = true;
            break;
        }
    }

    std::ostringstream os;

    os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
           {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});

    os << "#include <" << hdrInc << ">\n\n";
    os << "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n";
    os << "#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>\n";
    os << "#include <bucle/fmt/fmt_context.hpp>\n";
    os << "#include <ostream>\n";
    os << "#include <string>\n\n";

    os << ::bucle::gen::ns_open(pkg.cppNamespace);
    os << "\n";

    // Static file-scope helpers used by format_node and format_child_expr.
    os << "namespace {\n\n";
    os << "static const ::bucle::ast::BaseASTNode*\n";
    os << "get_child_ptr(const ::bucle::ast::BaseASTNode& node, const char* field) {\n";
    os << "    for (const auto& f : node.getFieldDescriptors()) {\n";
    os << "        if (f.name == field && f.getterAny) {\n";
    os << "            void* p = nullptr;\n";
    os << "            f.getterAny(const_cast<::bucle::ast::BaseASTNode*>(&node), p);\n";
    os << "            return static_cast<const ::bucle::ast::BaseASTNode*>(p);\n";
    os << "        }\n";
    os << "    }\n";
    os << "    return nullptr;\n";
    os << "}\n\n";

    os << "static void\n";
    os << "get_scalar(const ::bucle::ast::BaseASTNode& node, const char* field, std::string& out) {\n";
    os << "    for (const auto& f : node.getFieldDescriptors()) {\n";
    os << "        if (f.name == field && f.getterStr) {\n";
    os << "            f.getterStr(const_cast<::bucle::ast::BaseASTNode*>(&node), out);\n";
    os << "            return;\n";
    os << "        }\n";
    os << "    }\n";
    os << "}\n\n";

    if (hasTerminators) {
        os << "static const char*\n";
        os << "node_terminator(const ::bucle::ast::BaseASTNode& node) {\n";
        os << "    std::string type_name;\n";
        os << "    if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), type_name))\n";
        os << "        return \"\";\n";
        os << "    const auto sep = type_name.rfind(\"::\");\n";
        os << "    const std::string local = (sep != std::string::npos)\n";
        os << "        ? type_name.substr(sep + 2) : type_name;\n";
        for (const auto& [nodeType, hook] : ::bucle::gen::sorted_by_key(pkg.hooks)) {
            if (!hook.terminator.empty()) {
                os << "    if (local == " << ::bucle::gen::cxx_string_literal(nodeType) << ") return "
                   << ::bucle::gen::cxx_string_literal(hook.terminator) << ";\n";
            }
        }
        os << "    return \"\";\n";
        os << "}\n\n";
    }

    os << "static int\n";
    os << "node_precedence(const ::bucle::ast::BaseASTNode& node,\n";
    os << "                const std::string& oper,\n";
    os << "                const ::bucle::fmt::FmtContext& ctx) {\n";
    if (!pkg.nodePrecedenceOverrides.empty()) {
        os << "    std::string type_name;\n";
        os << "    if (::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), type_name)) {\n";
        os << "        const auto sep = type_name.rfind(\"::\");\n";
        os << "        const std::string local = (sep != std::string::npos)\n";
        os << "            ? type_name.substr(sep + 2) : type_name;\n";
        // BUCHAR/1-60: a key `Node:op` ranks one operator of a node kind, and
        // is tested before the kind's plain key - a prefix `not` can bind more
        // loosely than a comparison while unary `-` binds most tightly.
        const auto sorted = ::bucle::gen::sorted_by_key(pkg.nodePrecedenceOverrides);
        for (const auto& [key, rank] : sorted) {
            const auto colon = key.find(':');
            if (colon == std::string::npos) continue;
            os << "        if (local == "
               << ::bucle::gen::cxx_string_literal(key.substr(0, colon))
               << " && oper == " << ::bucle::gen::cxx_string_literal(key.substr(colon + 1))
               << ") return " << rank << ";\n";
        }
        for (const auto& [nodeType, rank] : sorted) {
            if (nodeType.find(':') != std::string::npos) continue;
            os << "        if (local == " << ::bucle::gen::cxx_string_literal(nodeType)
               << ") return " << rank << ";\n";
        }
        os << "    }\n";
    } else {
        os << "    (void)node;\n";
    }
    os << "    return ctx.operator_precedence(oper);\n";
    os << "}\n\n";

    // BUCLE/FMT-8 (DG-FMT-8-B): an operator groups left unless the package
    // says otherwise; 'r' groups right, 'n' does not chain at all.
    os << "static char\n";
    os << "operator_associativity(const std::string& oper) {\n";
    bool anyAssociativity = false;
    for (const auto& [oper, assoc] : ::bucle::gen::sorted_by_key(pkg.operatorAssociativity)) {
        if (assoc == "left") continue;
        anyAssociativity = true;
        os << "    if (oper == " << ::bucle::gen::cxx_string_literal(oper) << ") return '"
           << (assoc == "right" ? 'r' : 'n') << "';\n";
    }
    if (!anyAssociativity)
        os << "    (void)oper;\n";
    os << "    return 'l';\n";
    os << "}\n\n";

    os << "} // namespace\n\n";

    // Forward-declare dispatchers so expression and variant helpers can recurse.
    os << "static bool format_node(const ::bucle::ast::BaseASTNode& node, ::bucle::fmt::FmtContext& ctx);\n\n";
    if (!pkg.variants.empty())
        os << "static bool format_variant(const std::string& name, const ::bucle::ast::BaseASTNode& node, ::bucle::fmt::FmtContext& ctx);\n\n";

    // format_child_expr: visit a child expression, wrapping in parens when needed.
    // `side` is the operand's side of its parent's operator: 'l', 'r', or 0
    // when the hook does not say.
    os << "static void\n";
    os << "format_child_expr(const ::bucle::ast::BaseASTNode& parent,\n";
    os << "                   const ::bucle::ast::BaseASTNode& child,\n";
    os << "                   ::bucle::fmt::FmtContext& ctx,\n";
    os << "                   char side) {\n";
    os << "    std::string parent_oper, child_oper;\n";
    os << "    get_scalar(parent, " << ::bucle::gen::cxx_string_literal(field_lower(pkg.operatorField))
       << ", parent_oper);\n";
    os << "    get_scalar(child,  " << ::bucle::gen::cxx_string_literal(field_lower(pkg.operatorField))
       << ", child_oper);\n";
    // BUCLE/FMT-8: a case-insensitive language (R7) may keep an operator word
    // as written - PASCALLI's `AND` - and the rank table spells it lower case.
    if (!pkg.preserveIdentifierCase) {
        os << "    for (std::string* oper : {&parent_oper, &child_oper})\n";
        os << "        for (char& ch : *oper)\n";
        os << "            if (ch >= 'A' && ch <= 'Z') ch = static_cast<char>(ch - 'A' + 'a');\n";
    }
    // BUCLE/FMT-8: a node kind ranked in nodePrecedenceOverrides takes part
    // without an operator scalar - BUCHAR `is` and `as` carry none - and a
    // node with neither ranks 0, which never parenthesizes. An operand of
    // equal rank keeps its parentheses unless it stands on the side its
    // parent's operator groups toward; an unsaid side always keeps them.
    os << "    const int pp = node_precedence(parent, parent_oper, ctx);\n";
    os << "    const int cp = node_precedence(child, child_oper, ctx);\n";
    os << "    bool needs_parens = false;\n";
    os << "    if (pp > 0 && cp > 0) {\n";
    os << "        const char assoc = operator_associativity(parent_oper);\n";
    os << "        needs_parens = cp < pp\n";
    os << "            || (cp == pp && (side == 0 || assoc == 'n' || (side == 'l') == (assoc == 'r')));\n";
    os << "    }\n";
    os << "    if (needs_parens) ctx.emit_token(\"(\");\n";
    os << "    format_node(child, ctx);\n";
    os << "    if (needs_parens) ctx.emit_token(\")\");\n";
    os << "}\n\n";

    if (!pkg.variants.empty()) {
        os << "static bool\n";
        os << "format_variant(const std::string& name, const ::bucle::ast::BaseASTNode& node, ::bucle::fmt::FmtContext& ctx) {\n";
        for (const auto& [variantName, hook] : ::bucle::gen::sorted_by_key(pkg.variants)) {
            os << "    if (name == " << ::bucle::gen::cxx_string_literal(variantName) << ") {\n";
            if (!hook.applies_to.empty()) {
                os << "        std::string type_name;\n";
                os << "        ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), type_name);\n";
                os << "        const auto sep = type_name.rfind(\"::\");\n";
                os << "        if (((sep != std::string::npos) ? type_name.substr(sep + 2) : type_name) != "
                   << ::bucle::gen::cxx_string_literal(hook.applies_to) << ")\n";
                os << "            return format_node(node, ctx);\n";
            }
            for (const auto& instr : hook.instructions)
                emit_instruction(os, pkg, instr, "        ");
            os << "        return true;\n";
            os << "    }\n";
        }
        os << "    return false;\n";
        os << "}\n\n";
    }

    // Per-node dispatch function.
    os << "static bool\n";
    os << "format_node(const ::bucle::ast::BaseASTNode& node, ::bucle::fmt::FmtContext& ctx) {\n";
    os << "    std::string type_name;\n";
    os << "    if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), type_name))\n";
    os << "        return false;\n";
    // Strip language namespace prefix (e.g. "pascalli::") so comparisons use the bare class name.
    os << "    const auto _sep = type_name.rfind(\"::\");\n";
    os << "    const std::string& _local = (_sep != std::string::npos) ? type_name.substr(_sep + 2) : type_name;\n\n";

    for (const auto& [nodeType, hook] : ::bucle::gen::sorted_by_key(pkg.hooks)) {
        os << "    if (_local == " << ::bucle::gen::cxx_string_literal(nodeType) << ") {\n";
        for (const auto& instr : hook.instructions)
            emit_instruction(os, pkg, instr, "        ");
        os << "        return true;\n";
        os << "    }\n\n";
    }

    os << "    return false;\n";
    os << "}\n\n";

    // Public format() entry point.
    os << "bool " << CLASS << "::format(\n";
    os << "    const ::bucle::ast::BaseASTNode& root,\n";
    os << "    const ::bucle::fmt::CommentMap& comments,\n";
    os << "    const ::bucle::fmt::FmtOptions& opts,\n";
    os << "    std::ostream& out,\n";
    os << "    ::bucle::fmt::FmtResult& result)\n";
    os << "{\n";
    os << "    ::bucle::fmt::FmtContext ctx(opts, comments, prec_table_, out);\n";
    os << "    if (!format_node(root, ctx)) {\n";
    os << "        result.error(\"" << CLASS << ": unrecognised root node\");\n";
    os << "        return false;\n";
    os << "    }\n";
    os << "    ctx.emit_remaining_comments();\n";
    os << "    if (opts.trailing_newline) out.put('\\n');\n";
    os << "    return true;\n";
    os << "}\n\n";

    os << ::bucle::gen::ns_close(pkg.cppNamespace);
    return os.str();
}

// ── emit formatter.hpp ────────────────────────────────────────────────────────

static std::string emit_formatter_header(const ::bucle::fmt::FmtPackage& pkg,
                                          const FmtEmitOptions& opt,
                                          const std::string& relPath) {
    const std::string pascal = to_pascal(pkg.language);
    const std::string CLASS  = "Generated" + pascal + "Formatter";
    const std::string GUARD  = ::bucle::gen::make_guard(relPath);

    std::ostringstream os;

    os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
           {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
    os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", GUARD}});

    os << "#include <bucle/fmt/comment_map.hpp>\n";
    os << "#include <bucle/fmt/fmt_options.hpp>\n";
    os << "#include <bucle/fmt/fmt_result.hpp>\n";
    os << "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n";
    os << "#include <iosfwd>\n";
    os << "#include <string>\n";
    os << "#include <unordered_map>\n\n";

    os << ::bucle::gen::ns_open(pkg.cppNamespace);
    os << "\n";

    os << "class " << CLASS << " {\n";
    os << "public:\n";
    os << "    " << CLASS << "();\n\n";
    os << "    bool format(const ::bucle::ast::BaseASTNode& root,\n";
    os << "                const ::bucle::fmt::CommentMap& comments,\n";
    os << "                const ::bucle::fmt::FmtOptions& opts,\n";
    os << "                std::ostream& out,\n";
    os << "                ::bucle::fmt::FmtResult& result);\n\n";
    os << "private:\n";
    os << "    std::unordered_map<std::string, int> prec_table_;\n";
    os << "};\n\n";

    os << ::bucle::gen::ns_close(pkg.cppNamespace);
    os << "\n";
    os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", GUARD}});
    return os.str();
}

// ── emit defaults.hpp ─────────────────────────────────────────────────────────

static std::string emit_defaults_header(const ::bucle::fmt::FmtPackage& pkg,
                                         const FmtEmitOptions& opt,
                                         const std::string& relPath) {
    const std::string pascal = to_pascal(pkg.language);
    const std::string GUARD  = ::bucle::gen::make_guard(relPath);

    std::ostringstream os;
    os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
           {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
    os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", GUARD}});
    os << "#include <bucle/fmt/fmt_options.hpp>\n\n";

    os << ::bucle::gen::ns_open(pkg.cppNamespace);
    os << "\n";
    os << "// Returns the compiled-in default FmtOptions for " << pkg.language << ".\n";
    os << "// Sourced from manifest fmt.defaults at code-generation time.\n";
    os << "::bucle::fmt::FmtOptions get" << pascal << "FmtDefaults();\n\n";
    os << ::bucle::gen::ns_close(pkg.cppNamespace);
    os << "\n";
    os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", GUARD}});
    return os.str();
}

// ── emit defaults.cpp ─────────────────────────────────────────────────────────

static std::string emit_defaults_source(const ::bucle::fmt::FmtPackage& pkg,
                                         const FmtEmitOptions& opt,
                                         const std::string& relPath) {
    const std::string pascal = to_pascal(pkg.language);
    const std::string hdrInc = "bucle/langs/" + pkg.language + "/fmt/" + pkg.language + "_fmt_defaults.hpp";
    const auto& d = pkg.defaults;

    std::ostringstream os;
    os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
           {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
    os << "#include <" << hdrInc << ">\n\n";

    os << ::bucle::gen::ns_open(pkg.cppNamespace);
    os << "\n";
    os << "::bucle::fmt::FmtOptions get" << pascal << "FmtDefaults() {\n";
    os << "    ::bucle::fmt::FmtOptions opts;\n";
    os << "    opts.indent_width     = " << d.indent_width << ";\n";
    os << "    opts.use_tabs         = " << (d.use_tabs ? "true" : "false") << ";\n";
    os << "    opts.keyword_case     = " << keyword_case_enum(d.keyword_case) << ";\n";
    os << "    opts.max_line_width   = " << d.max_line_width << ";\n";
    os << "    opts.trailing_newline = " << (d.trailing_newline ? "true" : "false") << ";\n";
    os << "    return opts;\n";
    os << "}\n\n";
    os << ::bucle::gen::ns_close(pkg.cppNamespace);
    return os.str();
}

// ── emit init.cpp ─────────────────────────────────────────────────────────────

static std::string emit_fmt_init_source(const ::bucle::fmt::FmtPackage& pkg,
                                         const FmtEmitOptions& opt,
                                         const std::string& relPath) {
    const std::string pascal   = to_pascal(pkg.language);
    const std::string CLASS    = "Generated" + pascal + "Formatter";
    const std::string fmtInc   = "bucle/langs/" + pkg.language + "/fmt/" + pkg.language + "_formatter.hpp";
    const std::string dfltsInc = "bucle/langs/" + pkg.language + "/fmt/" + pkg.language + "_fmt_defaults.hpp";
    const std::string fmtReg   = "bucle/fmt/fmt_registry.hpp";

    std::ostringstream os;
    os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
           {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
    os << "#include <" << fmtInc   << ">\n";
    os << "#include <" << dfltsInc << ">\n";
    os << "#include <" << fmtReg   << ">\n\n";
    os << "namespace {\n";
    os << "struct " << pascal << "FmtRegistrar {\n";
    os << "    " << pascal << "FmtRegistrar() {\n";
    os << "        static " << pkg.cppNamespace << "::" << CLASS << " s_fmt;\n";
    os << "        ::bucle::fmt::registerLanguageFormatter(\n";
    os << "            " << ::bucle::gen::cxx_string_literal(pkg.language) << ",\n";
    os << "            [](const ::bucle::ast::BaseASTNode& root,\n";
    os << "               const ::bucle::fmt::CommentMap& cm,\n";
    os << "               const ::bucle::fmt::FmtOptions& opts,\n";
    os << "               std::ostream& out,\n";
    os << "               ::bucle::fmt::FmtResult& result) {\n";
    os << "                return s_fmt.format(root, cm, opts, out, result);\n";
    os << "            });\n";
    os << "        ::bucle::fmt::registerLanguageFormatterDefaults(\n";
    os << "            " << ::bucle::gen::cxx_string_literal(pkg.language) << ",\n";
    os << "            ::" << pkg.cppNamespace << "::get" << pascal << "FmtDefaults);\n";
    os << "    }\n";
    os << "} s_" << to_lower(pascal) << "_fmt_registrar;\n";
    os << "} // namespace\n";
    return os.str();
}

// ── emit formatter ctor (prec table init) ─────────────────────────────────────

static std::string emit_formatter_ctor(const ::bucle::fmt::FmtPackage& pkg,
                                        const FmtEmitOptions& opt,
                                        const std::string& relPath) {
    // The constructor is emitted into the same .cpp file; this helper generates
    // only the constructor body string, called from emit_formatter_source.
    // (Kept separate for readability; inlined into source in the actual flow below.)
    const std::string pascal = to_pascal(pkg.language);
    const std::string CLASS  = "Generated" + pascal + "Formatter";
    std::ostringstream os;
    os << CLASS << "::" << CLASS << "() {\n";
    for (const auto& [op, rank] : ::bucle::gen::sorted_by_key(pkg.operatorPrecedence)) {
        os << "    prec_table_[" << ::bucle::gen::cxx_string_literal(op)
           << "] = " << rank << ";\n";
    }
    os << "}\n\n";
    return os.str();
}

} // namespace

// ── public entry point ────────────────────────────────────────────────────────

bool emit_fmt_from_package(const ::bucle::fmt::FmtPackage& package,
                            const FmtEmitOptions& opt,
                            FmtEmitResult* result,
                            std::string* err) {
    const std::string& lang   = package.language;
    const std::string  pascal = to_pascal(lang);
    const std::string& root   = opt.outRoot;

    // Output paths
    const std::string hppRel = "languages\\" + lang + "\\fmt\\include\\bucle\\langs\\"
                                + lang + "\\fmt\\" + lang + "_formatter.hpp";
    const std::string cppRel = "languages\\" + lang + "\\fmt\\src\\" + lang + "_formatter.cpp";
    const std::string dHppRel= "languages\\" + lang + "\\fmt\\include\\bucle\\langs\\"
                                + lang + "\\fmt\\" + lang + "_fmt_defaults.hpp";
    const std::string dCppRel= "languages\\" + lang + "\\fmt\\src\\" + lang + "_fmt_defaults.cpp";
    const std::string initRel= "languages\\" + lang + "\\fmt\\src\\" + lang + "_fmt_init.cpp";

    const fs::path hppPath  = fs::path(root) / "include" / "bucle" / "langs" / lang / "fmt" / (lang + "_formatter.hpp");
    const fs::path cppPath  = fs::path(root) / "src" / (lang + "_formatter.cpp");
    const fs::path dHppPath = fs::path(root) / "include" / "bucle" / "langs" / lang / "fmt" / (lang + "_fmt_defaults.hpp");
    const fs::path dCppPath = fs::path(root) / "src" / (lang + "_fmt_defaults.cpp");
    const fs::path initPath = fs::path(root) / "src" / (lang + "_fmt_init.cpp");

    // 1. formatter.hpp
    const std::string fmtHdr = emit_formatter_header(package, opt, hppRel);
    if (!write_file(hppPath, fmtHdr, err)) return false;
    if (result) result->outputs.push_back(hppPath.string());

    // 2. formatter.cpp (source + ctor with prec table)
    std::string fmtSrc = emit_formatter_source(package, opt, cppRel);
    // Inject the constructor before the ns_close marker.
    // ns_close() generates "} } } } " (one "} " per namespace component), so
    // we search for that exact string using rfind to locate the closing block.
    {
        const std::string ctorBody     = emit_formatter_ctor(package, opt, cppRel);
        const std::string nsCloseStr   = ::bucle::gen::ns_close(package.cppNamespace);
        auto pos = fmtSrc.rfind(nsCloseStr);
        if (pos != std::string::npos)
            fmtSrc.insert(pos, ctorBody);
    }
    if (!write_file(cppPath, fmtSrc, err)) return false;
    if (result) result->outputs.push_back(cppPath.string());

    // 3. fmt_defaults.hpp
    const std::string dHdr = emit_defaults_header(package, opt, dHppRel);
    if (!write_file(dHppPath, dHdr, err)) return false;
    if (result) result->outputs.push_back(dHppPath.string());

    // 4. fmt_defaults.cpp
    const std::string dSrc = emit_defaults_source(package, opt, dCppRel);
    if (!write_file(dCppPath, dSrc, err)) return false;
    if (result) result->outputs.push_back(dCppPath.string());

    // 5. fmt_init.cpp
    const std::string initSrc = emit_fmt_init_source(package, opt, initRel);
    if (!write_file(initPath, initSrc, err)) return false;
    if (result) result->outputs.push_back(initPath.string());

    return true;
}

} // namespace bucle::cppgen::fmtgen
