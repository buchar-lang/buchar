// =============================================
// File: include\bucle\compiler\frontend\syntax\lexer_directives.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SYNTAX_LEXER_DIRECTIVES_HPP
#define BUCLE_SYNTAX_LEXER_DIRECTIVES_HPP

#include <string>
#include <vector>

#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>
#include <bucle/util/json_wrapper.hpp>

namespace bucle::syntax {

// A grammar states its own lexer with `#lexer` lines (CLI/BUCLE-LAB-1,
// DG-BUCLE-LAB-1-A). Each line is `#lexer <key> <JSON value>`, where <key> is
// a key of a manifest's `generator.lexer.spec`, or `delimiter`, which adds one
// element of `delimiters`:
//
//   #lexer identifiersCaseSensitive false
//   #lexer delimiter {"id":"TK_STRING","open":"'","close":"'"}
//
// This merges those lines into `spec`, an object of that shape - the
// manifest's, or a tool's defaults, or null when there is neither - and the
// lines win: a key they state replaces the spec's, and the delimiters they
// state, if any, replace the spec's delimiters as a whole. Every reader of a
// grammar applies it before mapping the spec, so the generated lexer and the
// dynamic one see the same result. Lines other than `#lexer` are ignored.
//
// Returns false, with `*error` naming the line as file:line:col, for an
// unknown key, a value of the wrong type, a key stated twice, or a delimiter
// with an unknown member, no `open`/`close`, or an `id` no lexer knows.
bool apply_lexer_directives(
    bucle::util::json::Json& spec,
    const std::vector<bucle::lex::LexerEngine::CapturedDirective>& lines,
    std::string* error);

} // namespace bucle::syntax

#endif // BUCLE_SYNTAX_LEXER_DIRECTIVES_HPP
