// =============================================
// File: include/buchar/cppgen/parser_ir_dump.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_CPPGEN_PARSER_IR_DUMP_HPP
#define BUCHAR_CPPGEN_PARSER_IR_DUMP_HPP

#include <cstddef>
#include <iosfwd>
#include <string>
#include <string_view>

#include <buchar/cppgen/parser_ir.hpp>

namespace buchar::cppgen::parserir {

struct DumpOptions {
    bool groupBySource = true;      // group rules by TRule::origin.fileName
    bool showCode      = false;     // include code snippets after nodes
    std::size_t codeSnippetMax = 80;// truncate code snippet to this many chars
    bool showLinks     = true;      // print next/alt indices
};

/// Dump the whole IR program to 'out'
void dump_program(const IRProgram& prog, std::ostream& out, const DumpOptions& opt = {});

/// Dump a single IR rule (no grouping)
void dump_rule(const IRRule& rule, std::ostream& out, const DumpOptions& opt = {});

/// Utility: one-line code preview (escape newlines; trim)
std::string one_line_snippet(std::string_view s, std::size_t maxLen = 80);

} // namespace buchar::cppgen::parserir

#endif // BUCHAR_CPPGEN_PARSER_IR_DUMP_HPP
