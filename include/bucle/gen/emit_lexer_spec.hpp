// =============================================
// File: include\bucle\cppgen\emit_lexer_spec.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_EMIT_LEXSPEC_HPP
#define BUCLE_CPPGEN_EMIT_LEXSPEC_HPP

#include <string>
#include <vector>
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>
#include <bucle/compiler/frontend/syntax/catalog_to_lexerspec.hpp>

namespace bucle::cppgen::lexspec {

// Options for code emission of a LexerSpec factory + TK_* enum.
struct GenOptions {
    std::string acronym       = "Bucle's Unified Chassis for Language Engineering";
    std::string ns            = "bucle::cppgen::lexspec"; // target namespace
    std::string func_name     = "makeCodeLexerSpec";       // factory symbol
    std::string header_guard  = "BUCLE_CPPGEN_LEXSPEC_HPP";
    std::string enum_prefix   = "TK_";                     // --enum-prefix <PREFIX>
    int         ids_base      = 1000;                      // first auto-assigned id
    bool        emit_banner   = true;
    bool        pretty        = true;
    bool        identifiersCaseSensitive = true;
    bool        fail_on_warnings = false;                  // if true, warnings break emission

    // -------- Spec overrides from manifest (cannot be derived from grammar) -----
    // `bucle gen` fills these from bucle::parser::lexer_presets_from_spec, and
    // the defaults are the engine's (LexerSpec, DelimiterDef), as there.
    // Top-level flags
    bool spec_skipCommentsToWhitespace = true;
    bool spec_handleDirectives         = true;
    bool spec_emitNewline              = false;
    // Optional include paths for the lexer engine (#include support etc.)
    std::vector<std::string> spec_includePaths;

    // Delimiter configuration to emit into the spec
    struct DelimiterEmit {
        std::string id_expr;      // e.g., "TK_STRING" or numeric "1003" (emitted verbatim)
        std::string name;         // e.g., "TK_STRING"
        std::string open;         // e.g., "\"", "/*", "//"
        std::string close;        // e.g., "\"", "*/", "\\n"
        bool isComment     = false;
        bool allowNesting  = false;
        bool includeDelims = false;
        bool allowEscapes  = false;
        bool singleLine    = false;
    };
    std::vector<DelimiterEmit> spec_delimiters;
};

struct LexspecEmitResult {
    std::vector<std::string> outputs;
};

// Emits:
//  - <out_hpp> (if non-empty): include-guarded header with enum and factory decl
//  - <out_cpp>: implementation of ns::func_name() constructing LexerSpec
// Validates before writing; returns false on errors (err filled).
bool emit_lexer_spec_cpp(const bucle::syntax::TerminalCatalog& cat,
                         const GenOptions& opt,
                         const std::string& out_cpp_path,
                         const std::string& out_hpp_path,  // empty → skip header
                         LexspecEmitResult* result = nullptr,
                         std::string* err = nullptr);

} // namespace bucle::cppgen::lexspec

#endif // BUCLE_CPPGEN_EMIT_LEXSPEC_HPP
