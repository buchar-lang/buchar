// =============================================
// File: include/bucle/fmt/fmt_opcode.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_FMT_OPCODE_HPP
#define BUCLE_FMT_OPCODE_HPP

#include <string>

namespace bucle::fmt {

// Thirty-five opcodes that form the vocabulary of fmt.json print instruction sequences.
enum class FmtOpcode {
    EmitKeyword,           // emit_keyword             arg0=value          normalize by keyword_case option
    EmitToken,             // emit_token               arg0=value          emit punctuation verbatim
    EmitSpace,             // emit_space                                   emit one space
    EmitNewline,           // emit_newline                                 emit '\n' + current indentation
    PushIndent,            // push_indent                                  increment indent depth
    PopIndent,             // pop_indent                                   decrement indent depth
    VisitChild,            // visit_child              arg0=field_name     recursively format a child field
    VisitChildExpr,        // visit_child_expr         arg0=field_name  arg1=""|"left"|"right"  recurse; parens by rank and side
    VisitSequence,         // visit_sequence           arg0=field_name  arg1=separator_token  arg2="separator"|"terminator"  arg3=variant (optional)
    VisitInlineSequence,   // visit_inline_sequence    arg0=field_name  arg1=separator_token  items separated inline; no newlines
    VisitNodeSequence,     // visit_node_sequence      arg0=field_name  arg1=separator_token  arg2="separator"|"terminator"
    VisitInlineNodeSequence, // visit_inline_node_sequence arg0=field_name arg1=separator_token
    VisitInlineSequenceAs, // visit_inline_sequence_as arg0=field_name arg1=separator_token arg2=variant
    VisitChildAs,          // visit_child_as           arg0=field_name  arg2=variant  format one child with a named variant hook
    VisitNodeSequenceIndented, // visit_node_sequence_indented arg0=field_name conditional indented block
    EmitCommentsBefore,    // emit_comments_before                         splice comments before current node
    EmitCommentsBeforeChild, // emit_comments_before_child arg0=field_name  splice comments before a child's token
    EmitCommentsBeforeEnd, // emit_comments_before_end arg0=[field_name]  splice comments before a closing keyword
    EmitIdentifier,        // emit_identifier          arg0=field_name     emit identifier per package case policy
    EmitScalar,            // emit_scalar              arg0=field_name     emit numeric/bool scalar verbatim
    EmitString,            // emit_string              arg0=field_name     emit string literal with delimiters
    EmitChar,              // emit_char                arg0=field_name     emit character literal with charDelimiter
    // Conditional opcodes (emit only when named child is non-null):
    VisitChildGuarded,     // visit_child_guarded      arg0=field  arg1=keyword  emit newline+keyword+newline+indent+child+unindent
    VisitNodeSequenceGuarded, // visit_node_sequence_guarded arg0=field arg1=keyword arg2=presence scalar (optional) direct-node chain under guarded block
    EmitTokenIfChild,      // emit_token_if_child      arg0=field  arg1=token    emit token only when child non-null
    EmitTokenIfNoChild,    // emit_token_if_no_child   arg0=field  arg1=token    emit token only when child null
    EmitTokenIfScalar,     // emit_token_if_scalar     arg0=field  arg1=expected arg2=token
    EmitTokenIfNonemptyScalar, // emit_token_if_nonempty_scalar arg0=field arg1=token
    EmitKeywordIfEmptyScalar, // emit_keyword_if_empty_scalar arg0=field arg1=keyword
    EmitKeywordIfScalar,   // emit_keyword_if_scalar   arg0=field  arg1=expected arg2=keyword
    EmitChildTerminator,   // emit_child_terminator    arg0=field  emit child hook's declarative terminator
    EmitTokenIfNoChildAndScalar, // arg0=child field arg1=scalar field arg2=expected arg3=token
    EmitTokenIfChildren,    // arg0=first child field arg1=second child field arg2=token
    EmitNewlineIfChild,     // emit_newline_if_child    arg0=field  emit_newline only when child non-null
    EmitKeywordIfChild,     // emit_keyword_if_child    arg0=field  arg1=keyword  emit_keyword only when child non-null
};

struct FmtInstruction {
    FmtOpcode   opcode;
    std::string arg0;   // keyword/token value, or field name
    std::string arg1;   // visit_sequence: separator token
    std::string arg2;   // visit_sequence: "separator" | "terminator"
    std::string arg3;   // fourth operand for compound predicates
};

// Returns a short lowercase string name for an opcode (for diagnostics).
const char* fmt_opcode_name(FmtOpcode op);

// Parse an opcode name string into an FmtOpcode.
// Returns false if the name is unrecognised.
bool parse_fmt_opcode(const std::string& name, FmtOpcode& out);

} // namespace bucle::fmt

#endif // BUCLE_FMT_OPCODE_HPP
