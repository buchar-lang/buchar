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

namespace bucle::parser {

// The dynamic parser's lexer presets from a lexer specification in the shape
// of a manifest's `generator.lexer.spec` - after a grammar's `#lexer` lines
// have been merged into it (bucle::syntax::apply_lexer_directives). A key the
// object does not hold keeps the preset default. Shared by `bucle parse` and
// `bulab` (CLI/BUCLE-LAB-1), which both feed a CodeParser from such an object.
CodeParser::SpecPresets lexer_presets_from_spec(const bucle::util::json::Json& spec);

} // namespace bucle::parser

#endif // BUCLE_PARSER_LEXER_PRESETS_HPP
