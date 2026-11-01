// =============================================
// File: include\bucle\compiler\frontend\parser\lexer_presets.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_PARSER_LEXER_PRESETS_HPP
#define BUCLE_PARSER_LEXER_PRESETS_HPP

#include <bucle/compiler/frontend/parser/code_parser.hpp>
#include <bucle/util/json_wrapper.hpp>

#include <string>

namespace bucle::parser {

// The lexer presets from a lexer specification in the shape of a manifest's
// `generator.lexer.spec` - after a grammar's `#lexer` lines have been merged
// into it (bucle::syntax::apply_lexer_directives). The one reading of that
// shape: the dynamic `parse` and `compile`, `bulab`, `lex` and `bucle gen` all
// map through it, so the generated and the interpreting lexers cannot disagree
// on what a key means (BUCLE/LEXER-1). A key the object does not hold keeps the
// engine's default - `LexerSpec`'s, and `DelimiterDef`'s for a delimiter. False,
// with `*error` set, when a delimiter names a token that is not a builtin one.
bool lexer_presets_from_spec(const bucle::util::json::Json& spec,
                             CodeParser::SpecPresets& out,
                             std::string* error);

} // namespace bucle::parser

#endif // BUCLE_PARSER_LEXER_PRESETS_HPP
