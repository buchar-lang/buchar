// =============================================
// File: src/fmt/fmt_context.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/fmt/fmt_context.hpp>

#include <algorithm>
#include <cctype>
#include <ostream>
#include <string>

namespace bucle::fmt {

FmtContext::FmtContext(const FmtOptions&                            opts,
                       const CommentMap&                            comments,
                       const std::unordered_map<std::string, int>& prec_table,
                       std::ostream&                                out)
    : opts_(opts)
    , comments_(comments)
    , prec_table_(prec_table)
    , out_(out)
{}

void FmtContext::push_indent() {
    ++indent_depth_;
}

void FmtContext::pop_indent() {
    if (indent_depth_ > 0)
        --indent_depth_;
}

void FmtContext::emit_newline() {
    out_ << '\n';
    pending_indent_ = make_indent_str();
    at_line_start_ = true;
}

void FmtContext::emit_space() {
    write_raw(" ");
    at_line_start_ = false;
}

void FmtContext::emit_keyword(std::string_view kw) {
    write_raw(apply_keyword_case(kw));
    at_line_start_ = false;
}

void FmtContext::emit_token(std::string_view tok) {
    write_raw(tok);
    at_line_start_ = false;
}

void FmtContext::emit_identifier(std::string_view id) {
    write_raw(apply_keyword_case(id));
    at_line_start_ = false;
}

void FmtContext::emit_comments_before(unsigned target_line) {
    emit_comments_before(target_line, 0u);
}

void FmtContext::emit_comments_before(unsigned target_line, unsigned target_col) {
    // A node that starts mid-line stands inside an expression: breaking the
    // line there would split it. Its comments stay pending for the next node
    // that opens a line.
    if (!at_line_start_)
        return;
    while (comment_cursor_ < comments_.size()) {
        const auto& c = comments_[comment_cursor_];
        if (c.line > target_line ||
            (c.line == target_line && (target_col == 0u || c.col >= target_col)))
            break;
        // Emit the comment on its own line at current indentation.
        write_raw(c.raw);
        emit_newline();
        ++comment_cursor_;
    }
}

void FmtContext::emit_comments_before_end(unsigned target_line, unsigned target_col) {
    while (comment_cursor_ < comments_.size()) {
        const auto& c = comments_[comment_cursor_];
        if (c.line > target_line ||
            (c.line == target_line && (target_col == 0u || c.col >= target_col)))
            break;
        if (at_line_start_) {
            write_raw(c.raw);
            emit_newline();
        } else {
            emit_newline();
            write_raw(c.raw);
            at_line_start_ = false;
        }
        ++comment_cursor_;
    }
}

void FmtContext::emit_remaining_comments() {
    while (comment_cursor_ < comments_.size()) {
        const auto& c = comments_[comment_cursor_++];
        if (!at_line_start_)
            out_ << '\n';
        write_raw(make_indent_str() + c.raw);
        at_line_start_ = false;
    }
}

int FmtContext::operator_precedence(std::string_view oper) const {
    auto it = prec_table_.find(std::string(oper));
    return (it != prec_table_.end()) ? it->second : 0;
}

std::string FmtContext::make_indent_str() const {
    if (opts_.use_tabs)
        return std::string(static_cast<std::size_t>(indent_depth_), '\t');
    return std::string(static_cast<std::size_t>(indent_depth_ * opts_.indent_width), ' ');
}

void FmtContext::write_raw(std::string_view s) {
    if (s.empty())
        return;
    if (s.front() != '\n')
        out_ << pending_indent_;
    pending_indent_.clear();
    out_ << s;
}

std::string FmtContext::apply_keyword_case(std::string_view kw) const {
    std::string s(kw);
    switch (opts_.keyword_case) {
        case KeywordCase::Lower:
            for (auto& c : s) c = static_cast<char>(std::tolower(static_cast<unsigned char>(c)));
            break;
        case KeywordCase::Upper:
            for (auto& c : s) c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
            break;
        case KeywordCase::Preserve:
            break;
    }
    return s;
}

} // namespace bucle::fmt
