// =============================================
// File: include/buchar/cppgen/emit_parser_rules.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_CPPGEN_EMIT_PARSER_RULES_HPP
#define BUCHAR_CPPGEN_EMIT_PARSER_RULES_HPP

#include <string>
#include <vector>
#include <map>

#include <buchar/cppgen/parser_ir.hpp>   // IRProgram / IRRule / IRNode

namespace buchar::cppgen::parsergen {

struct ParserRuleGenOptions {
    enum class SplitMode { SingleTU, PerSource };

    // Top-level directory where .cpp (and optional .inc shards) will be emitted
    std::string out_dir = "out/generated/parser";

    // If non-empty and not ".", rules will be emitted under out_dir/<rules_subdir>/...
    std::string rules_subdir = "rules";

    // The parser class namespace and name (must match scaffold)
    std::string ns = "buchar::generated";
    std::string cls = "GeneratedParser";

    // Names included by emitted shards
    std::string header_name        = "GeneratedParser.hpp";
    std::string common_header_name = "GeneratedParser_common.hpp";

    // Split mode
    SplitMode split = SplitMode::PerSource;

    // Whether to include provenance banners
    bool emit_banner = true;
};

// Emit rule code for the already-built program IR.
//  - Writes a common header <out_dir>/<common_header_name>
//  - Writes either one TU (SingleTU) or per-source TUs (PerSource)
//  - Each TU defines int <ns>::<cls>::parse_<Rule>() for rules it owns
// Returns false and sets *err on failures (IO, etc.)
bool emit_parser_rules(const buchar::cppgen::parserir::IRProgram& prog,
                       const ParserRuleGenOptions& opt,
                       std::string* err);

} // namespace buchar::cppgen::parsergen

#endif // BUCHAR_CPPGEN_EMIT_PARSER_RULES_HPP
