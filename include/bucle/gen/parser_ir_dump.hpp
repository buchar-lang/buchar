// =============================================
// File: include\bucle\cppgen\parser_ir_dump.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_PARSER_IR_DUMP_HPP
#define BUCLE_CPPGEN_PARSER_IR_DUMP_HPP

#include <cstddef>
#include <iosfwd>
#include <string>
#include <string_view>

#include <bucle/gen/parser_ir.hpp>

namespace bucle::cppgen::parserir {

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

} // namespace bucle::cppgen::parserir

#endif // BUCLE_CPPGEN_PARSER_IR_DUMP_HPP
