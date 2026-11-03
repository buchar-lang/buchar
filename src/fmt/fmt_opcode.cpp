// =============================================
// File: src/fmt/fmt_opcode.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/fmt/fmt_opcode.hpp>

namespace bucle::fmt {

const char* fmt_opcode_name(FmtOpcode op) {
    switch (op) {
        case FmtOpcode::EmitKeyword:        return "emit_keyword";
        case FmtOpcode::EmitToken:          return "emit_token";
        case FmtOpcode::EmitSpace:          return "emit_space";
        case FmtOpcode::EmitNewline:        return "emit_newline";
        case FmtOpcode::PushIndent:         return "push_indent";
        case FmtOpcode::PopIndent:          return "pop_indent";
        case FmtOpcode::VisitChild:         return "visit_child";
        case FmtOpcode::VisitChildExpr:     return "visit_child_expr";
        case FmtOpcode::VisitSequence:        return "visit_sequence";
        case FmtOpcode::VisitInlineSequence:  return "visit_inline_sequence";
        case FmtOpcode::VisitNodeSequence:    return "visit_node_sequence";
        case FmtOpcode::VisitInlineNodeSequence: return "visit_inline_node_sequence";
        case FmtOpcode::VisitChildAs:       return "visit_child_as";
        case FmtOpcode::VisitInlineSequenceAs: return "visit_inline_sequence_as";
        case FmtOpcode::VisitNodeSequenceIndented: return "visit_node_sequence_indented";
        case FmtOpcode::EmitCommentsBefore:   return "emit_comments_before";
        case FmtOpcode::EmitCommentsBeforeChild: return "emit_comments_before_child";
        case FmtOpcode::EmitCommentsBeforeEnd: return "emit_comments_before_end";
        case FmtOpcode::EmitIdentifier:     return "emit_identifier";
        case FmtOpcode::EmitScalar:         return "emit_scalar";
        case FmtOpcode::EmitString:          return "emit_string";
        case FmtOpcode::EmitChar:            return "emit_char";
        case FmtOpcode::VisitChildGuarded:   return "visit_child_guarded";
        case FmtOpcode::VisitNodeSequenceGuarded: return "visit_node_sequence_guarded";
        case FmtOpcode::EmitTokenIfChild:    return "emit_token_if_child";
        case FmtOpcode::EmitTokenIfNoChild:  return "emit_token_if_no_child";
        case FmtOpcode::EmitTokenIfScalar:   return "emit_token_if_scalar";
        case FmtOpcode::EmitTokenIfNonemptyScalar: return "emit_token_if_nonempty_scalar";
        case FmtOpcode::EmitKeywordIfEmptyScalar: return "emit_keyword_if_empty_scalar";
        case FmtOpcode::EmitKeywordIfScalar: return "emit_keyword_if_scalar";
        case FmtOpcode::EmitChildTerminator: return "emit_child_terminator";
        case FmtOpcode::EmitTokenIfNoChildAndScalar: return "emit_token_if_no_child_and_scalar";
        case FmtOpcode::EmitTokenIfChildren: return "emit_token_if_children";
        case FmtOpcode::EmitNewlineIfChild:  return "emit_newline_if_child";
        case FmtOpcode::EmitKeywordIfChild:  return "emit_keyword_if_child";
    }
    return "unknown";
}

bool parse_fmt_opcode(const std::string& name, FmtOpcode& out) {
    if (name == "emit_keyword")         { out = FmtOpcode::EmitKeyword;        return true; }
    if (name == "emit_token")           { out = FmtOpcode::EmitToken;          return true; }
    if (name == "emit_space")           { out = FmtOpcode::EmitSpace;          return true; }
    if (name == "emit_newline")         { out = FmtOpcode::EmitNewline;        return true; }
    if (name == "push_indent")          { out = FmtOpcode::PushIndent;         return true; }
    if (name == "pop_indent")           { out = FmtOpcode::PopIndent;          return true; }
    if (name == "visit_child")          { out = FmtOpcode::VisitChild;         return true; }
    if (name == "visit_child_expr")     { out = FmtOpcode::VisitChildExpr;     return true; }
    if (name == "visit_sequence")        { out = FmtOpcode::VisitSequence;        return true; }
    if (name == "visit_inline_sequence") { out = FmtOpcode::VisitInlineSequence;  return true; }
    if (name == "visit_node_sequence") { out = FmtOpcode::VisitNodeSequence; return true; }
    if (name == "visit_inline_node_sequence") { out = FmtOpcode::VisitInlineNodeSequence; return true; }
    if (name == "visit_inline_sequence_as") { out = FmtOpcode::VisitInlineSequenceAs; return true; }
    if (name == "visit_child_as") { out = FmtOpcode::VisitChildAs; return true; }
    if (name == "visit_node_sequence_indented") { out = FmtOpcode::VisitNodeSequenceIndented; return true; }
    if (name == "emit_comments_before")  { out = FmtOpcode::EmitCommentsBefore;   return true; }
    if (name == "emit_comments_before_child") { out = FmtOpcode::EmitCommentsBeforeChild; return true; }
    if (name == "emit_comments_before_end") { out = FmtOpcode::EmitCommentsBeforeEnd; return true; }
    if (name == "emit_identifier")      { out = FmtOpcode::EmitIdentifier;     return true; }
    if (name == "emit_scalar")          { out = FmtOpcode::EmitScalar;         return true; }
    if (name == "emit_string")          { out = FmtOpcode::EmitString;          return true; }
    if (name == "emit_char")            { out = FmtOpcode::EmitChar;            return true; }
    if (name == "visit_child_guarded")  { out = FmtOpcode::VisitChildGuarded;   return true; }
    if (name == "visit_node_sequence_guarded") { out = FmtOpcode::VisitNodeSequenceGuarded; return true; }
    if (name == "emit_token_if_child")  { out = FmtOpcode::EmitTokenIfChild;    return true; }
    if (name == "emit_token_if_no_child") { out = FmtOpcode::EmitTokenIfNoChild; return true; }
    if (name == "emit_token_if_scalar") { out = FmtOpcode::EmitTokenIfScalar;   return true; }
    if (name == "emit_token_if_nonempty_scalar") { out = FmtOpcode::EmitTokenIfNonemptyScalar; return true; }
    if (name == "emit_keyword_if_empty_scalar") { out = FmtOpcode::EmitKeywordIfEmptyScalar; return true; }
    if (name == "emit_keyword_if_scalar") { out = FmtOpcode::EmitKeywordIfScalar; return true; }
    if (name == "emit_child_terminator") { out = FmtOpcode::EmitChildTerminator; return true; }
    if (name == "emit_token_if_no_child_and_scalar") { out = FmtOpcode::EmitTokenIfNoChildAndScalar; return true; }
    if (name == "emit_token_if_children") { out = FmtOpcode::EmitTokenIfChildren; return true; }
    if (name == "emit_newline_if_child") { out = FmtOpcode::EmitNewlineIfChild; return true; }
    if (name == "emit_keyword_if_child") { out = FmtOpcode::EmitKeywordIfChild; return true; }
    return false;
}

} // namespace bucle::fmt
