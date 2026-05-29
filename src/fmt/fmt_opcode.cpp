// =============================================
// File: src/fmt/fmt_opcode.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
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
        case FmtOpcode::EmitCommentsBefore:   return "emit_comments_before";
        case FmtOpcode::EmitIdentifier:     return "emit_identifier";
        case FmtOpcode::EmitScalar:         return "emit_scalar";
        case FmtOpcode::EmitString:          return "emit_string";
        case FmtOpcode::VisitChildGuarded:   return "visit_child_guarded";
        case FmtOpcode::EmitTokenIfChild:    return "emit_token_if_child";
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
    if (name == "emit_comments_before")  { out = FmtOpcode::EmitCommentsBefore;   return true; }
    if (name == "emit_identifier")      { out = FmtOpcode::EmitIdentifier;     return true; }
    if (name == "emit_scalar")          { out = FmtOpcode::EmitScalar;         return true; }
    if (name == "emit_string")          { out = FmtOpcode::EmitString;          return true; }
    if (name == "visit_child_guarded")  { out = FmtOpcode::VisitChildGuarded;   return true; }
    if (name == "emit_token_if_child")  { out = FmtOpcode::EmitTokenIfChild;    return true; }
    return false;
}

} // namespace bucle::fmt
