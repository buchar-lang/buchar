// =============================================
// File: src\core\cppgen\emit_code_parser.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_code_parser.hpp>

#include "embedded_templates.hpp"
#include <bucle/gen/gen_common.hpp>
#include <bucle/gen/tpl_render.hpp>
#include <bucle/util/fs_utils.hpp>

#include <filesystem>
#include <sstream>
#include <stdexcept>
#include <unordered_set>
#include <vector>
#include <cctype>

#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>
#include <bucle/compiler/frontend/ast/ast_computer.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_exec.hpp>

namespace fs = std::filesystem;

namespace bucle::cppgen {

static void ensure_parent_dir_or_throw(const std::string& file) {
    fs::path p(file);
    std::error_code ec;
    fs::create_directories(p.parent_path(), ec);
    if (ec) throw std::runtime_error("Failed to create directory: " + p.parent_path().string() + " (" + ec.message() + ")");
}

static void write_or_throw(const std::string& file, const std::string& content) {
    std::string err;
    if (!::bucle::cli::fsutil::write_file_if_changed(file, content, &err))
        throw std::runtime_error(err);
}

// ========== Core scaffold writer (driven by ruleNames) ==========
static void write_scaffold_from_names(const std::vector<std::string>& ruleNamesIn,
                                      const CodeParserGenOptions& opt,
                                      CodeParserEmitResult* result)
{
    const std::string ns  = opt.targetNamespace.empty() ? "bucle::langs::bucle::parser" : opt.targetNamespace;
    const std::string cls = opt.className.empty() ? "GeneratedParser" : opt.className;

    // Deduplicate & preserve order
    std::vector<std::string> ruleNames;
    ruleNames.reserve(ruleNamesIn.size());
    std::unordered_set<std::string> seen;
    for (const auto& r : ruleNamesIn) {
        if (r.empty()) continue;
        if (seen.insert(r).second) ruleNames.push_back(r);
    }

    const std::string startRuleName = ruleNames.empty() ? "start" : ruleNames.front();
    const std::string startSan = ::bucle::gen::sanitize_ident(startRuleName);

    // Header --------------------------------------------------------------
    ensure_parent_dir_or_throw(opt.parserHeaderPath);

    // Both files are built in memory and written only when their bytes change
    // (DG-INSTALL-8-B).
    std::ostringstream h;

    const std::string guard = [&]{
        std::string g = cls;
        for (auto& c : g) c = (char)std::toupper((unsigned char)c);
        return "BUCLE_GENERATED_" + g + "_HPP";
    }();

    h << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER_GENERATED,
          {{"FILE_PATH", opt.parserHeaderPath}, {"ACRONYM", opt.acronym}});

    h << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});

    // Include generated tokens. If the caller didn't supply a path, use the
    // standard public include for Buchar tokens.
    if (!opt.tokensHeaderPath.empty()) {
        h << "#include <" << ::bucle::gen::to_public_include_path(opt.tokensHeaderPath) << ">\n";
    } else {
        h << "#include <bucle/langs/buchar/lexer/tokens.hpp>\n";
    }
    h << "#include <memory>\n"
        "#include <string>\n"
        "#include <optional>\n"
        "#include <vector>\n"
        "#include <limits>\n"
        "#include <utility>\n"
        "#include <bucle/compiler/frontend/syntax/snippet_site.hpp>\n"
        "#include <bucle/compiler/frontend/syntax/rule_depth.hpp>\n"
        "#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>\n"
        "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n"
        "#include <bucle/compiler/frontend/ast/ast_computer.hpp>\n"
        "#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>\n"
        "#include <bucle/compiler/frontend/ast/ast_assembler_exec.hpp>\n\n";

    h << ::bucle::gen::ns_open(ns) << "\n\n";

    h << ::bucle::gen::tpl_render(::bucle::gen::tpl::PARSER_SCAFFOLD_CLASS, {{"CLASS", cls}});

    for (const auto& rn : ruleNames) {
        h << "  int parse_" << ::bucle::gen::sanitize_ident(rn) << "();\n";
    }

    h << "};\n\n" << ::bucle::gen::ns_close(ns) << "\n\n";
    h << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});

    write_or_throw(opt.parserHeaderPath, h.str());

    // Source --------------------------------------------------------------
    ensure_parent_dir_or_throw(opt.parserSourcePath);
    std::ostringstream c;

    c << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER_GENERATED,
          {{"FILE_PATH", opt.parserSourcePath}, {"ACRONYM", opt.acronym}});

    c << "#include <" << ::bucle::gen::to_public_include_path(opt.parserHeaderPath) << ">\n"
        "#include <bucle/compiler/frontend/lexer/lexer_config.hpp>\n"
        "#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp>   // for TK_IDENT_PLACEHOLDER, TK_NUM_PLACEHOLDER\n"
        "#include <iostream>\n\n";

    c << ::bucle::gen::ns_open(ns) << "\n\n";

    c << ::bucle::gen::tpl_render(::bucle::gen::tpl::PARSER_SCAFFOLD_METHODS,
          {{"CLASS", cls}, {"START_RULE", startSan}});


    c << ::bucle::gen::ns_close(ns) << "\n";
    write_or_throw(opt.parserSourcePath, c.str());

    if (result) {
        result->outputs = { opt.parserHeaderPath, opt.parserSourcePath };
    }
}

// ========== Old API (best-effort from TRule chain) ==========

static std::vector<std::string> collect_rule_names_filtered(
    const std::shared_ptr<bucle::syntax::TRule>& startRule)
{
    using bucle::syntax::TRule;

    std::vector<std::string> names;
    std::unordered_set<std::string> seenNames;
    std::unordered_set<const TRule*> seenPtrs;

    for (auto r = startRule; r; r = r->nextRule) {
        if (!seenPtrs.insert(r.get()).second) break;  // pointer cycle guard
        if (!r->inputNode) continue;                  // skip forward/undefined rules
        const std::string& nm = r->ruleName;
        if (!nm.empty() && seenNames.insert(nm).second) {
            names.push_back(nm);
        }
    }
    return names;
}

void emit_code_parser_scaffold(const std::shared_ptr<bucle::syntax::TRule>& startRule,
                               const bucle::syntax::TerminalCatalog& /*catalog*/,
                               const CodeParserGenOptions& opt,
                               CodeParserEmitResult* result)
{
    if (!startRule) throw std::runtime_error("emit_code_parser_scaffold: startRule is null");
    auto ruleNames = collect_rule_names_filtered(startRule);
    write_scaffold_from_names(ruleNames, opt, result);
}

void emit_code_parser_scaffold(const std::vector<std::string>& ruleNames,
                               const CodeParserGenOptions&     opt,
                               CodeParserEmitResult*           result)
{
    write_scaffold_from_names(ruleNames, opt, result);
}

} // namespace bucle::cppgen
