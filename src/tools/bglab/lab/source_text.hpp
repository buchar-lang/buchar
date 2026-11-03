// =============================================
// File: src\tools\bglab\lab\source_text.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BGLAB_LAB_SOURCE_TEXT_HPP
#define BGLAB_LAB_SOURCE_TEXT_HPP

#include <cstddef>
#include <string>
#include <utility>
#include <vector>

#include <bucle/compiler/frontend/lexer/lexer_config.hpp>

namespace bglab {

// One token of the source, as byte offsets into its text. `end` is one past
// the last byte, so the end-of-file token is empty.
struct TokenExtent {
  unsigned line = 0;
  unsigned column = 0;
  std::size_t begin = 0;
  std::size_t end = 0;
  bool eof = false;   // the end-of-file token, which the lexer places where
                      // the last token starts
};

// The source a tree was parsed from, for the HTML view's source pane. A node
// records only where its token starts (the parser seeds CopyLocOnly), so the
// extents come from lexing the source again with the parser's own lexer
// specification: the lexer stands just past a token's text when it returns
// it, which is the end no node carries.
struct SourceText {
  std::string text;                    // the file's bytes, as the lexer read them
  std::vector<TokenExtent> tokens;     // the main file's tokens, in order
  std::vector<std::size_t> lineStarts; // byte offset of each line; [0] is line 1

  // The index of the token starting at `line`:`column`, or -1. `eof` picks the
  // end-of-file token, which shares its position with the last real one.
  int tokenAt(unsigned line, unsigned column, bool eof) const;

  // The 1-based line and column of a byte offset.
  std::pair<unsigned, unsigned> positionOf(std::size_t offset) const;
};

// False, with `*error` set, when the file cannot be read.
bool load_source_text(const std::string& path, const bucle::lex::LexerSpec& spec,
                      SourceText& out, std::string* error);

} // namespace bglab

#endif // BGLAB_LAB_SOURCE_TEXT_HPP
