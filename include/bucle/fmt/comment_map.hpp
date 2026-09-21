// =============================================
// File: include/bucle/fmt/comment_map.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_FMT_COMMENT_MAP_HPP
#define BUCLE_FMT_COMMENT_MAP_HPP

#include <string>
#include <vector>

#include <bucle/compiler/frontend/lexer/lexer_config.hpp>

namespace bucle::fmt {

enum class CommentStyle { Line, Block };

struct CommentEntry {
    unsigned     line  = 0;
    unsigned     col   = 0;
    std::string  raw;    // full original text including delimiters (e.g. "// comment" or "(* ... *)")
    CommentStyle style = CommentStyle::Line;
};

// CommentMap is a position-ordered list of all comments in a source file.
using CommentMap = std::vector<CommentEntry>;

// Build a CommentMap by scanning file_path with the language's delimiter table.
// Non-comment delimiters are skipped so comment-looking text inside strings is
// not harvested. The compile-path LexerSpec is unaffected.
CommentMap build_comment_map(const std::string& file_path,
                              const ::bucle::lex::LexerSpec& spec);

} // namespace bucle::fmt

#endif // BUCLE_FMT_COMMENT_MAP_HPP
