// =============================================
// File: include/bucle/fmt/fmt_opcode.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_FMT_OPCODE_HPP
#define BUCLE_FMT_OPCODE_HPP

#include <string>

namespace bucle::fmt {

// Sixteen opcodes that form the vocabulary of fmt.json print instruction sequences.
enum class FmtOpcode {
    EmitKeyword,           // emit_keyword             arg0=value          normalize by keyword_case option
    EmitToken,             // emit_token               arg0=value          emit punctuation verbatim
    EmitSpace,             // emit_space                                   emit one space
    EmitNewline,           // emit_newline                                 emit '\n' + current indentation
    PushIndent,            // push_indent                                  increment indent depth
    PopIndent,             // pop_indent                                   decrement indent depth
    VisitChild,            // visit_child              arg0=field_name     recursively format a child field
    VisitChildExpr,        // visit_child_expr         arg0=field_name     recurse; adds parens when child prec < parent
    VisitSequence,         // visit_sequence           arg0=field_name  arg1=separator_token  arg2="separator"|"terminator"
    VisitInlineSequence,   // visit_inline_sequence    arg0=field_name  arg1=separator_token  items separated inline; no newlines
    EmitCommentsBefore,    // emit_comments_before                         splice comments before current node
    EmitIdentifier,        // emit_identifier          arg0=field_name     emit string scalar; keyword_case applied
    EmitScalar,            // emit_scalar              arg0=field_name     emit numeric/bool scalar verbatim
    EmitString,            // emit_string              arg0=field_name     emit string literal with delimiters
    // Conditional opcodes (emit only when named child is non-null):
    VisitChildGuarded,     // visit_child_guarded      arg0=field  arg1=keyword  emit newline+keyword+newline+indent+child+unindent
    EmitTokenIfChild,      // emit_token_if_child      arg0=field  arg1=token    emit token only when child non-null
};

struct FmtInstruction {
    FmtOpcode   opcode;
    std::string arg0;   // keyword/token value, or field name
    std::string arg1;   // visit_sequence: separator token
    std::string arg2;   // visit_sequence: "separator" | "terminator"
};

// Returns a short lowercase string name for an opcode (for diagnostics).
const char* fmt_opcode_name(FmtOpcode op);

// Parse an opcode name string into an FmtOpcode.
// Returns false if the name is unrecognised.
bool parse_fmt_opcode(const std::string& name, FmtOpcode& out);

} // namespace bucle::fmt

#endif // BUCLE_FMT_OPCODE_HPP
