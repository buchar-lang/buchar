// =============================================
// File: src/fmt/fmt_package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/fmt/fmt_package.hpp>

#include <fstream>
#include <sstream>
#include <string>

#include <bucle/fmt/fmt_opcode.hpp>

#include <nlohmann/json.hpp>

namespace bucle::fmt {

namespace {

static bool parse_keyword_case(const std::string& s, KeywordCase& out) {
    if (s == "lower")    { out = KeywordCase::Lower;    return true; }
    if (s == "upper")    { out = KeywordCase::Upper;    return true; }
    if (s == "preserve") { out = KeywordCase::Preserve; return true; }
    return false;
}

static bool load_instruction(const nlohmann::json& j,
                              FmtInstruction& instr,
                              std::string* err) {
    if (!j.is_object() || !j.contains("op") || !j.at("op").is_string()) {
        if (err) *err = "each instruction must be a JSON object with an \"op\" string field";
        return false;
    }
    const std::string opName = j.at("op").get<std::string>();
    if (!parse_fmt_opcode(opName, instr.opcode)) {
        if (err) *err = "unknown fmt opcode: " + opName;
        return false;
    }
    auto S = [&](const char* key, std::string& value) {
        if (j.contains(key) && j.at(key).is_string())
            value = j.at(key).get<std::string>();
    };
    switch (instr.opcode) {
        case FmtOpcode::EmitKeyword:
        case FmtOpcode::EmitToken:
            S("value", instr.arg0);
            break;
        case FmtOpcode::VisitChildExpr:
            S("field", instr.arg0);
            S("side", instr.arg1);
            break;
        case FmtOpcode::VisitChild:
        case FmtOpcode::VisitNodeSequenceIndented:
        case FmtOpcode::EmitNewlineIfChild:
        case FmtOpcode::EmitIdentifier:
        case FmtOpcode::EmitScalar:
        case FmtOpcode::EmitString:
        case FmtOpcode::EmitChar:
            S("field", instr.arg0);
            break;
        case FmtOpcode::VisitSequence:
        case FmtOpcode::VisitNodeSequence:
            S("field", instr.arg0);
            S("separator", instr.arg1);
            S("role", instr.arg2);
            if (instr.opcode == FmtOpcode::VisitSequence)
                S("variant", instr.arg3);
            break;
        case FmtOpcode::VisitInlineSequence:
        case FmtOpcode::VisitInlineNodeSequence:
            S("field", instr.arg0);
            S("separator", instr.arg1);
            break;
        case FmtOpcode::VisitInlineSequenceAs:
            S("field", instr.arg0);
            S("separator", instr.arg1);
            S("variant", instr.arg2);
            break;
        case FmtOpcode::VisitChildAs:
            S("field", instr.arg0);
            S("variant", instr.arg2);
            break;
        case FmtOpcode::VisitNodeSequenceGuarded:
            S("field", instr.arg0);
            S("separator", instr.arg1);
            S("scalar", instr.arg2);
            break;
        case FmtOpcode::VisitChildGuarded:
        case FmtOpcode::EmitTokenIfChild:
        case FmtOpcode::EmitTokenIfNoChild:
            S("field", instr.arg0);
            S("separator", instr.arg1);
            break;
        case FmtOpcode::EmitTokenIfScalar:
        case FmtOpcode::EmitKeywordIfScalar:
            S("field", instr.arg0);
            S("equals", instr.arg1);
            S("value", instr.arg2);
            break;
        case FmtOpcode::EmitTokenIfNonemptyScalar:
        case FmtOpcode::EmitKeywordIfEmptyScalar:
        case FmtOpcode::EmitKeywordIfChild:
            S("field", instr.arg0);
            S("value", instr.arg1);
            break;
        case FmtOpcode::EmitChildTerminator:
        case FmtOpcode::EmitCommentsBeforeChild:
        case FmtOpcode::EmitCommentsBeforeEnd:
            S("field", instr.arg0);
            break;
        case FmtOpcode::EmitTokenIfNoChildAndScalar:
            S("field", instr.arg0);
            S("scalar", instr.arg1);
            S("equals", instr.arg2);
            S("value", instr.arg3);
            break;
        case FmtOpcode::EmitTokenIfChildren:
            S("field", instr.arg0);
            S("andField", instr.arg1);
            S("value", instr.arg2);
            break;
        case FmtOpcode::EmitSpace:
        case FmtOpcode::EmitNewline:
        case FmtOpcode::PushIndent:
        case FmtOpcode::PopIndent:
        case FmtOpcode::EmitCommentsBefore:
            break;
    }
    return true;
}

} // namespace

bool loadFmtPackageFromFile(const std::string& path,
                             FmtPackage& out,
                             std::string* err) {
    std::ifstream in(path, std::ios::binary);
    if (!in) {
        if (err) *err = "cannot open fmt package file: " + path;
        return false;
    }

    nlohmann::json j;
    try {
        in >> j;
    } catch (const std::exception& e) {
        if (err) *err = std::string("JSON parse error in ") + path + ": " + e.what();
        return false;
    }

    auto S = [&](const char* key, const std::string& def = "") -> std::string {
        return (j.contains(key) && j.at(key).is_string())
               ? j.at(key).get<std::string>() : def;
    };

    out.language           = S("language");
    out.cppNamespace       = S("cppNamespace");
    out.generatedOutRoot   = S("outRoot");
    out.operatorField      = S("operatorField", "oper");
    out.stringDelimiter    = S("stringDelimiter", "'");
    out.alternateStringDelimiter = S("alternateStringDelimiter");
    out.charDelimiter      = S("charDelimiter");
    out.stringEscape       = S("stringEscape", "none");
    out.preserveIdentifierCase =
        j.contains("preserveIdentifierCase") &&
        j.at("preserveIdentifierCase").is_boolean() &&
        j.at("preserveIdentifierCase").get<bool>();
    out.contractVersion    = (j.contains("contractVersion") && j.at("contractVersion").is_number_integer())
                             ? j.at("contractVersion").get<int>() : 1;

    // operatorPrecedence table
    if (j.contains("operatorPrecedence") && j.at("operatorPrecedence").is_object()) {
        for (auto& [op, rank] : j.at("operatorPrecedence").items()) {
            if (rank.is_number_integer())
                out.operatorPrecedence[op] = rank.get<int>();
        }
    }

    if (j.contains("nodePrecedenceOverrides") &&
        j.at("nodePrecedenceOverrides").is_object()) {
        for (auto& [nodeType, rank] : j.at("nodePrecedenceOverrides").items()) {
            if (rank.is_number_integer())
                out.nodePrecedenceOverrides[nodeType] = rank.get<int>();
        }
    }

    if (j.contains("operatorAssociativity") &&
        j.at("operatorAssociativity").is_object()) {
        for (auto& [op, assoc] : j.at("operatorAssociativity").items()) {
            if (assoc.is_string())
                out.operatorAssociativity[op] = assoc.get<std::string>();
        }
    }

    // defaults (style options compiled into binary via get<Lang>FmtDefaults())
    if (j.contains("defaults") && j.at("defaults").is_object()) {
        const auto& d = j.at("defaults");
        if (d.contains("indentWidth")  && d.at("indentWidth").is_number_integer())
            out.defaults.indent_width = d.at("indentWidth").get<int>();
        if (d.contains("useTabs")      && d.at("useTabs").is_boolean())
            out.defaults.use_tabs = d.at("useTabs").get<bool>();
        if (d.contains("keywordCase")  && d.at("keywordCase").is_string()) {
            std::string kc = d.at("keywordCase").get<std::string>();
            KeywordCase kce;
            if (parse_keyword_case(kc, kce))
                out.defaults.keyword_case = kce;
        }
        if (d.contains("maxLineWidth") && d.at("maxLineWidth").is_number_integer())
            out.defaults.max_line_width = d.at("maxLineWidth").get<int>();
        if (d.contains("trailingNewline") && d.at("trailingNewline").is_boolean())
            out.defaults.trailing_newline = d.at("trailingNewline").get<bool>();
    }

    // node hooks
    if (j.contains("nodes") && j.at("nodes").is_object()) {
        for (auto& [nodeType, hookJ] : j.at("nodes").items()) {
            if (!hookJ.is_object()) continue;

            FmtNodeHook hook;
            hook.node_type = nodeType;
            if (hookJ.contains("terminator") && hookJ.at("terminator").is_string())
                hook.terminator = hookJ.at("terminator").get<std::string>();

            if (hookJ.contains("print") && hookJ.at("print").is_array()) {
                for (const auto& instrJ : hookJ.at("print")) {
                    FmtInstruction instr;
                    std::string instrErr;
                    if (!load_instruction(instrJ, instr, &instrErr)) {
                        if (err) *err = "node '" + nodeType + "': " + instrErr;
                        return false;
                    }
                    hook.instructions.push_back(std::move(instr));
                }
            }

            out.hooks[nodeType] = std::move(hook);
        }
    }

    // named context-specific hooks
    if (j.contains("variants") && j.at("variants").is_object()) {
        for (auto& [variantName, hookJ] : j.at("variants").items()) {
            if (!hookJ.is_object()) continue;
            FmtNodeHook hook;
            hook.node_type = variantName;
            if (hookJ.contains("appliesTo") && hookJ.at("appliesTo").is_string())
                hook.applies_to = hookJ.at("appliesTo").get<std::string>();
            if (hookJ.contains("print") && hookJ.at("print").is_array()) {
                for (const auto& instrJ : hookJ.at("print")) {
                    FmtInstruction instr;
                    std::string instrErr;
                    if (!load_instruction(instrJ, instr, &instrErr)) {
                        if (err) *err = "variant '" + variantName + "': " + instrErr;
                        return false;
                    }
                    hook.instructions.push_back(std::move(instr));
                }
            }
            out.variants[variantName] = std::move(hook);
        }
    }

    return true;
}

} // namespace bucle::fmt
