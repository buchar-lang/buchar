// =============================================
// File: include/bucle/fmt/fmt_context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_FMT_CONTEXT_HPP
#define BUCLE_FMT_CONTEXT_HPP

#include <iosfwd>
#include <string>
#include <string_view>
#include <unordered_map>

#include <bucle/fmt/fmt_options.hpp>
#include <bucle/fmt/comment_map.hpp>

namespace bucle::fmt {

// Stateful formatting context threaded through all format_node calls.
// Manages indentation, comment splicing, and output emission.
// One FmtContext is created per format invocation and passed by reference into the
// GeneratedFormatter dispatch chain.
class FmtContext {
public:
    FmtContext(const FmtOptions&                             opts,
               const CommentMap&                             comments,
               const std::unordered_map<std::string, int>&  prec_table,
               std::ostream&                                 out);

    // --- Indentation ---
    void push_indent();
    void pop_indent();

    // --- Emission primitives ---
    // '\n'. The current indentation is written before the next text, so a
    // line that receives none stays empty rather than holding indentation.
    void emit_newline();
    void emit_space();                         // single space
    void emit_keyword(std::string_view kw);    // normalized by keyword_case option
    void emit_token(std::string_view tok);     // punctuation verbatim
    void emit_identifier(std::string_view id); // string scalar; normalized by keyword_case option

    // Splice all comments from the map whose source line is < target_line and
    // have not yet been emitted.  Each comment is emitted on its own line at the
    // current indentation level.  Called mid-line it emits nothing, so a node
    // inside an expression never breaks it; the comments wait for the next
    // node that opens a line.
    void emit_comments_before(unsigned target_line);
    void emit_comments_before(unsigned target_line, unsigned target_col);

    // Splice the pending comments that stand before a closing keyword, each on
    // its own line at the current indentation. The line state is kept: called
    // mid-line it leaves the line open for the closer's own newline; called at
    // a line start it ends at one. With nothing pending it emits nothing.
    void emit_comments_before_end(unsigned target_line, unsigned target_col);
    void emit_remaining_comments();

    // --- Operator precedence ---
    // Returns 0 if the operator is not in the precedence table.
    int operator_precedence(std::string_view oper) const;

    const FmtOptions& options() const { return opts_; }

private:
    const FmtOptions&                            opts_;
    const CommentMap&                            comments_;
    const std::unordered_map<std::string, int>&  prec_table_;
    std::ostream&                                out_;

    int         indent_depth_    = 0;
    std::size_t comment_cursor_  = 0;   // index of next unprocessed entry in comments_
    bool        at_line_start_   = true;
    std::string pending_indent_;        // owed by the last emit_newline

    std::string make_indent_str() const;
    std::string apply_keyword_case(std::string_view kw) const;
    // Write text on the current line, after the indentation a newline left
    // pending. Text opening with '\n' ends the line instead, which drops it.
    void        write_raw(std::string_view s);
};

} // namespace bucle::fmt

#endif // BUCLE_FMT_CONTEXT_HPP
