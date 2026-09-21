// =============================================
// File: include\bucle\cppgen\emit_parser_rules.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_EMIT_PARSER_RULES_HPP
#define BUCLE_CPPGEN_EMIT_PARSER_RULES_HPP

#include <string>
#include <vector>
#include <map>

#include <bucle/gen/parser_ir.hpp>   // IRProgram / IRRule / IRNode

namespace bucle::cppgen::parsergen {

struct ParserRuleGenOptions {
    enum class SplitMode { SingleTU, PerSource };

    // Acronym to place in generated file banners
    std::string acronym = "Bucle's Unified Chassis for Language Engineering";
    
    // Top-level directory where .cpp (and optional .inc shards) will be emitted
    std::string out_dir = "out/generated/parser";

    // If non-empty and not ".", rules will be emitted under out_dir/<rules_subdir>/...
    std::string rules_subdir = "rules";

    // The parser class namespace and name (must match scaffold)
    std::string ns = "bucle::generated";
    std::string cls = "GeneratedParser";

    // Names included by emitted shards
    std::string header_name        = "GeneratedParser.hpp";
    std::string common_header_name = "GeneratedParser_common.hpp";

    // Split mode
    SplitMode split = SplitMode::PerSource;

    // Whether to include provenance banners
    bool emit_banner = true;
};

struct ParserRuleEmitResult {
    std::vector<std::string> outputs;
};

// Emit rule code for the already-built program IR.
//  - Writes a common header <out_dir>/<common_header_name>
//  - Writes either one TU (SingleTU) or per-source TUs (PerSource)
//  - Each TU defines int <ns>::<cls>::parse_<Rule>() for rules it owns
// Returns false and sets *err on failures (IO, etc.)
bool emit_parser_rules(const bucle::cppgen::parserir::IRProgram& prog,
                       const ParserRuleGenOptions& opt,
                       ParserRuleEmitResult* result,
                       std::string* err);

} // namespace bucle::cppgen::parsergen

#endif // BUCLE_CPPGEN_EMIT_PARSER_RULES_HPP
