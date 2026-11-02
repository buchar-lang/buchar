// =============================================
// File: src/fmt/comment_map.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/fmt/comment_map.hpp>

#include <algorithm>
#include <fstream>
#include <iterator>
#include <string>
#include <string_view>
#include <vector>

namespace bucle::fmt {

CommentMap build_comment_map(const std::string& file_path,
                              const ::bucle::lex::LexerSpec& spec) {
    std::ifstream in(file_path, std::ios::binary);
    if (!in)
        return {};

    const std::string source((std::istreambuf_iterator<char>(in)),
                             std::istreambuf_iterator<char>());

    std::vector<const ::bucle::lex::DelimiterDef*> delimiters;
    delimiters.reserve(spec.delimiters.size());
    for (const auto& delimiter : spec.delimiters) {
        if (!delimiter.open.empty())
            delimiters.push_back(&delimiter);
    }
    std::stable_sort(delimiters.begin(), delimiters.end(),
        [](const auto* lhs, const auto* rhs) {
            return lhs->open.size() > rhs->open.size();
        });

    CommentMap map;

    std::size_t offset = 0;
    unsigned line = 1;
    unsigned col = 1;
    auto advance = [&](std::size_t count) {
        while (count-- > 0 && offset < source.size()) {
            if (source[offset++] == '\n') {
                ++line;
                col = 1;
            } else {
                ++col;
            }
        }
    };
    auto matches = [&](std::string_view text) {
        return offset + text.size() <= source.size() &&
               source.compare(offset, text.size(), text) == 0;
    };

    while (offset < source.size()) {
        const ::bucle::lex::DelimiterDef* matched = nullptr;
        for (const auto* delimiter : delimiters) {
            if (matches(delimiter->open)) {
                matched = delimiter;
                break;
            }
        }
        if (!matched) {
            advance(1);
            continue;
        }

        const std::size_t start = offset;
        const unsigned startLine = line;
        const unsigned startCol = col;
        advance(matched->open.size());

        const bool lineComment = matched->isComment &&
            (matched->close == "\n" || matched->close == "\\n");
        if (lineComment) {
            while (offset < source.size() && source[offset] != '\n')
                advance(1);
        } else {
            unsigned depth = 1;
            while (offset < source.size() && depth > 0) {
                if (matched->allowEscapes && source[offset] == '\\' &&
                    offset + 1 < source.size()) {
                    advance(2);
                } else if (matched->allowNesting && matches(matched->open)) {
                    advance(matched->open.size());
                    ++depth;
                } else if (matches(matched->close)) {
                    advance(matched->close.size());
                    --depth;
                } else {
                    advance(1);
                }
            }
        }

        if (matched->isComment) {
            CommentEntry entry;
            entry.line = startLine;
            entry.col = startCol;
            entry.raw = source.substr(start, offset - start);
            if (lineComment && !entry.raw.empty() && entry.raw.back() == '\r')
                entry.raw.pop_back();
            // BUCLE/FMT-8: a block comment spanning CRLF lines keeps only the
            // '\n', or every pass through a text-mode stream adds a '\r'.
            if (!lineComment) {
                std::string text;
                text.reserve(entry.raw.size());
                for (std::size_t i = 0; i < entry.raw.size(); ++i) {
                    if (entry.raw[i] == '\r' && i + 1 < entry.raw.size() && entry.raw[i + 1] == '\n')
                        continue;
                    text.push_back(entry.raw[i]);
                }
                entry.raw = std::move(text);
            }
            entry.style = lineComment ? CommentStyle::Line : CommentStyle::Block;
            map.push_back(std::move(entry));
        }
    }

    return map;
}

} // namespace bucle::fmt
