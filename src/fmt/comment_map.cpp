// =============================================
// File: src/fmt/comment_map.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/fmt/comment_map.hpp>

#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>

namespace bucle::fmt {

CommentMap build_comment_map(const std::string& file_path,
                              const ::bucle::lex::LexerSpec& spec) {
    // Build a modified spec that retains comment tokens instead of discarding them.
    ::bucle::lex::LexerSpec trivia_spec = spec;
    trivia_spec.skipCommentsToWhitespace = false;

    ::bucle::lex::LexerEngine lex(trivia_spec);
    if (!lex.setFileName(file_path))
        return {};

    CommentMap map;

    while (!lex.eof()) {
        lex.nextSymbol();
        const auto& tok = lex.current();

        if (tok.id == ::bucle::lex::TK_EOF)
            break;

        // TK_BLOCKTEXT covers both line comments ("//") and block comments ("(* *)").
        // The delimiter definitions in LexerSpec carry the isComment flag; the lexer
        // emits them all as TK_BLOCKTEXT when skipCommentsToWhitespace is false.
        if (tok.id == ::bucle::lex::TK_BLOCKTEXT) {
            CommentEntry entry;
            entry.line = tok.loc.line;
            entry.col  = tok.loc.column;
            entry.raw  = tok.lexeme;

            // Classify: line vs block based on the opening delimiter of the raw text.
            // This is a heuristic that works for both // and (* *) patterns.
            if (!entry.raw.empty() && entry.raw.size() >= 2 &&
                entry.raw[0] == '/' && entry.raw[1] == '/') {
                entry.style = CommentStyle::Line;
            } else {
                entry.style = CommentStyle::Block;
            }

            map.push_back(std::move(entry));
        }
    }

    return map;
}

} // namespace bucle::fmt
