// =============================================
// File: include/buchar/cppgen/emit_parser_rules.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_CPPGEN_EMIT_PARSER_RULES_HPP
#define BUCHAR_CPPGEN_EMIT_PARSER_RULES_HPP

#include <string>
#include <string_view>
#include <optional>
#include <unordered_map>

#include <buchar/cppgen/parser_ir.hpp>

namespace buchar::cppgen::parsergen {

struct ParserRuleGenOptions {
    // Where to write artifacts
    std::string out_dir;             // e.g., "out/generated/parser"
    std::string rules_subdir = "rules"; // subfolder under out_dir for per-rule .inc

    // C++ symbols
    std::string ns   = "buchar::generated";
    std::string cls  = "GeneratedParser";

    // Sharding
    enum class SplitMode { SingleTU, PerSource };
    SplitMode split = SplitMode::PerSource;

    // Filenames (base name for the parser; shard names derive from source files)
    std::string header_name = "GeneratedParser.hpp";         // already emitted by the skeleton step
    std::string common_header_name = "GeneratedParser_common.hpp"; // helpers (peek/match/etc.), emitted by skeleton

    // Emission knobs
    bool emit_banner = true;
};

// Write rule bodies as:
//   - one shard .cpp per source (.syn) if split==PerSource
//   - or one mega .cpp if split==SingleTU
// Each shard includes <common_header_name> and the generated per-rule .inc files from rules_subdir.
// Return false and fill *err on failure.
bool emit_parser_rules(const parserir::IRProgram& prog,
                       const ParserRuleGenOptions& opt,
                       std::string* err);

// Utility: turn a grammar rule name into a valid C++ identifier suffix (e.g., "parse_<id>")
std::string sanitize_rule_name(std::string_view ruleName);

// Utility: shard name from source file path (filename + a stable slug)
std::string shard_name_from_source(std::string_view sourcePath);

} // namespace buchar::cppgen::parsergen

#endif // BUCHAR_CPPGEN_EMIT_PARSER_RULES_HPP
