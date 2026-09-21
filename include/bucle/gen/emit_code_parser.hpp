// =============================================
// File: include\bucle\cppgen\emit_code_parser.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_EMIT_CODE_PARSER_HPP
#define BUCLE_CPPGEN_EMIT_CODE_PARSER_HPP

#include <memory>
#include <string>
#include <string_view>
#include <vector>

#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp>       // TRule
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>    // TerminalCatalog

namespace bucle::cppgen {

// Options for emitting the parser scaffold (class + trivial .cpp)
// Rule bodies are emitted separately via emit_parser_rules(...).
struct CodeParserGenOptions {
    // Human name of the grammar (usually stem of .bgsyn)
    std::string grammarName;

    // Acronym for the language (for comments/banners), e.g. "BUCHAR"
    std::string acronym; // e.g. "BUCHAR's Universal Computational Hammer for Analysis and Research"

    // Fully-qualified target namespace for the generated class, e.g. "bucle::langs::buchar::parser"
    std::string targetNamespace = "bucle::generated";

    // Class name for the parser (e.g., "BucharParser")
    std::string className = "GeneratedParser";

    // Where to write the public header and source (absolute or project-relative)
    std::string parserHeaderPath; // e.g. out/.../GeneratedParser.hpp
    std::string parserSourcePath; // e.g. out/.../GeneratedParser.cpp

    // Optional tokens header to include from the public header (empty => no include)
    // This header typically defines the token enumeration constants the lexer uses.
    std::string tokensHeaderPath;

    // Token name prefix the TerminalCatalog used for parser token ids (e.g., "TOK_")
    std::string tokenNamePrefix = "TOK_";

    // If true, normalize emission order deterministically (no effect here, kept for compatibility)
    bool deterministicOrder = true;
};

struct CodeParserEmitResult {
    std::vector<std::string> outputs;
};

// Emits the parser scaffold (old API, best-effort from TRule chain).
void emit_code_parser_scaffold(const std::shared_ptr<bucle::syntax::TRule>& startRule,
                               const bucle::syntax::TerminalCatalog&        catalog,
                               const CodeParserGenOptions&                    opt,
                               CodeParserEmitResult*                          result = nullptr);

// NEW: Emits the parser scaffold when you already have the (deduped) rule list from IR.
void emit_code_parser_scaffold(const std::vector<std::string>& ruleNames,
                               const CodeParserGenOptions&     opt,
                               CodeParserEmitResult*           result = nullptr);

} // namespace bucle::cppgen

#endif // BUCLE_CPPGEN_EMIT_CODE_PARSER_HPP
