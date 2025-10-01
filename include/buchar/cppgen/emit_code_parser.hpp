// =============================================
// File: src\core\cppgen\emit_code_parser.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_CPPGEN_EMIT_CODEPARSER_HPP
#define BUCHAR_CPPGEN_EMIT_CODEPARSER_HPP

#include <string>
#include <buchar/syntax/syntax_kernel.hpp>
#include <buchar/syntax/terminal_catalog.hpp>

namespace buchar::cppgen {

struct CodeParserGenOptions {
    // Naming
    std::string grammarName;                 // e.g. "arithmetics"
    std::string className;                   // e.g. "ArithmeticsParser"; if empty, derive from grammarName
    std::string targetNamespace = "buchar::generated";

    // Output paths (absolute or project-relative)
    std::string tokensHeaderPath;            // optional; empty => don’t emit
    std::string parserHeaderPath;            // required
    std::string parserSourcePath;            // required

    // Style
    std::string tokenNamePrefix = "TOK_";    // human-friendly names in tokens header
    bool deterministicOrder = true;          // stable file output ordering
};

/// Emit a hard-coded parser skeleton (compiles, no rule logic yet).
/// Throws std::runtime_error on IO errors or invalid inputs.
void emit_code_parser_scaffold(const buchar::syntax::PRule& startRule,
                               const buchar::syntax::TerminalCatalog& catalog,
                               const CodeParserGenOptions& opt);

} // namespace buchar::cppgen

#endif // BUCHAR_CPPGEN_EMIT_CODEPARSER_HPP