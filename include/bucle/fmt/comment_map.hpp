// =============================================
// File: include/bucle/fmt/comment_map.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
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

// Build a CommentMap by lexing file_path with comment token emission enabled.
// Uses spec as-is except skipCommentsToWhitespace is forced to false so that
// comment tokens are retained. The compile-path LexerSpec is unaffected.
CommentMap build_comment_map(const std::string& file_path,
                              const ::bucle::lex::LexerSpec& spec);

} // namespace bucle::fmt

#endif // BUCLE_FMT_COMMENT_MAP_HPP
