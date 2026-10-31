// =============================================
// File: include\bucle\compiler\frontend\syntax\snippet_site.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SYNTAX_SNIPPET_SITE_HPP
#define BUCLE_SYNTAX_SNIPPET_SITE_HPP

// Where in a grammar an assembler snippet is written (CLI/BUCLE-LAB-4,
// DG-BUCLE-LAB-4-C/D). Both parsers announce it to an optional observer just
// before they run the snippet: the dynamic CodeParser from the grammar it
// read, a generated parser from the constants the generator wrote from the
// same grammar. The same grammar and source therefore give the same sequence
// of sites in both modes, and the parity harness compares it.

#include <functional>
#include <string_view>

namespace bucle::syntax {

struct SnippetSite {
    const char* rule = "";  // the rule whose body holds the snippet
    const char* file = "";  // the grammar file's leaf name (grammar_file_leaf)
    unsigned line = 0;      // 1-based position of the element the snippet follows
    unsigned column = 0;
};

// Called before a snippet runs. The site's strings live as long as the parser.
using SnippetObserver = std::function<void(const SnippetSite&)>;

// A grammar file's name without its directories, split at the last '/' or
// '\\'. Both parsers name a site's file through this one function, so a path
// spelled differently by the generator and by a dynamic run still agrees.
std::string_view grammar_file_leaf(std::string_view path) noexcept;

} // namespace bucle::syntax

#endif // BUCLE_SYNTAX_SNIPPET_SITE_HPP
