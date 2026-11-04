// =============================================
// File: tests\parser\driver\parser_fixture_main.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

// The parser fixture driver (BUCLE/PARSER-2). It links the parser `bucle gen`
// generated from tests/parser/fixture and the dynamic CodeParser, parses each
// source with both, and compares what they did: the verdict, the diagnostics,
// the snippet sites in the order they ran, and the tree. No shipped language
// may use the shapes the fixture holds, so this is the one place a generated
// parser executes a Fork.
//
//   bucle_parser_fixture <manifest.json> <grammar.bg> <source>...
//
// For each source it prints one record. When the two parsers disagree it
// prints both, marked, and exits 1; tests/parser/run_parser_fixture.py
// compares the records with each case's expected output.

#include <parserfix_parser.hpp>
#include <parserfix_tokens.hpp>

#include <bucle/compiler/frontend/ast/ast_generic_node.hpp>
#include <bucle/compiler/frontend/ast/ast_node_print.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/compiler/frontend/lexer/token_names.hpp>
#include <bucle/compiler/frontend/parser/code_parser.hpp>
#include <bucle/compiler/frontend/parser/lexer_presets.hpp>
#include <bucle/compiler/frontend/syntax/lexer_directives.hpp>
#include <bucle/compiler/frontend/syntax/snippet_site.hpp>
#include <bucle/compiler/frontend/syntax/syntax_parser.hpp>
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>
#include <bucle/util/json_wrapper.hpp>

#include <exception>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

namespace {

// The fixture's node vocabulary: its start rule creates one Done node.
const char* const kLanguageKey = "parserfix";

struct Record {
    bool accepted = false;
    std::string diagnostics;  // what the parser wrote to standard error
    std::string snippets;     // one line per snippet site, in the order they ran
    std::string tree;

    std::string text() const {
        std::string out = std::string("verdict: ") + (accepted ? "accepted" : "refused") + "\n";
        out += "diagnostics:\n" + diagnostics;
        out += "snippets:\n" + snippets;
        out += "tree:\n" + tree;
        return out;
    }
    bool operator==(const Record& o) const {
        return accepted == o.accepted && diagnostics == o.diagnostics &&
               snippets == o.snippets && tree == o.tree;
    }
};

// Standard error, captured while one parse runs.
class CaptureStderr {
public:
    CaptureStderr() : old_(std::cerr.rdbuf(buffer_.rdbuf())) {}
    ~CaptureStderr() { std::cerr.rdbuf(old_); }
    std::string text() const { return buffer_.str(); }

    CaptureStderr(const CaptureStderr&) = delete;
    CaptureStderr& operator=(const CaptureStderr&) = delete;

private:
    std::ostringstream buffer_;
    std::streambuf* old_;
};

bucle::syntax::SnippetObserver traceInto(std::string& out) {
    return [&out](const bucle::syntax::SnippetSite& site) {
        out += std::string(site.rule) + " " + site.file + ":" + std::to_string(site.line) + ":" +
               std::to_string(site.column) + "\n";
    };
}

std::string treeText(const bucle::ast::BaseASTNode* root, const bucle::lex::LexerSpec& spec) {
    if (!root) return "(none)\n";
    const bucle::lex::TokenNameIndex names(spec);
    std::string out;
    bucle::ast::ASTPrintOptions opt;
    opt.tokenNames = &names;
    opt.nameOf = [](const bucle::ast::BaseASTNode& n) {
        return static_cast<const bucle::ast::GenericASTNode&>(n).typeName();
    };
    opt.print = [&out](std::string_view line) { out.append(line.data(), line.size()).push_back('\n'); };
    bucle::ast::printAST(*root, opt);
    return out;
}

Record parseGenerated(const std::string& path) {
    Record r;
    bucle::tests::parserfix::parser::ParserfixParser parser;
    parser.setAstLanguageKey(kLanguageKey);
    parser.setSnippetObserver(traceInto(r.snippets));
    const bucle::lex::LexerSpec spec = bucle::tests::parserfix::lexer::makeParserfixLexerSpec();
    parser.resetSpec(spec);
    {
        CaptureStderr capture;
        try {
            r.accepted = parser.parseFile(path);
        } catch (const std::exception& e) {
            std::cerr << "exception: " << e.what() << "\n";
        }
        r.diagnostics = capture.text();
    }
    r.tree = treeText(r.accepted ? parser.root() : nullptr, spec);
    return r;
}

Record parseDynamic(bucle::parser::CodeParser& parser, const std::string& path) {
    Record r;
    parser.setSnippetObserver(traceInto(r.snippets));
    {
        CaptureStderr capture;
        try {
            r.accepted = parser.parseCode(path);
        } catch (const std::exception& e) {
            std::cerr << "exception: " << e.what() << "\n";
        }
        r.diagnostics = capture.text();
    }
    r.tree = treeText(r.accepted ? parser.root() : nullptr, parser.spec());
    parser.setSnippetObserver({});
    return r;
}

} // namespace

int main(int argc, char** argv) {
    if (argc < 4) {
        std::cerr << "usage: bucle_parser_fixture <manifest.json> <grammar.bg> <source>...\n";
        return 2;
    }
    const std::string manifestPath = argv[1];
    const std::string grammarPath = argv[2];

    // The dynamic parser, configured as `bucle parse --mode dynamic` configures
    // it: the manifest's lexer specification with the grammar's #lexer lines.
    bucle::syntax::TerminalCatalog catalog("TOK_");
    bucle::syntax::SyntaxParser grammar;
    grammar.setTerminalCatalog(&catalog);
    if (!grammar.parseSyntaxFile(grammarPath) || grammar.getError() != 0) {
        std::cerr << "bucle_parser_fixture: the grammar '" << grammarPath << "' has errors\n";
        return 2;
    }
    bucle::util::json::Json manifest;
    {
        std::ifstream in(manifestPath, std::ios::binary);
        if (!in) {
            std::cerr << "bucle_parser_fixture: cannot read '" << manifestPath << "'\n";
            return 2;
        }
        in >> manifest;
    }
    bucle::util::json::Json lexSpec = manifest["generator"]["lexer"]["spec"];
    std::string error;
    if (!bucle::syntax::apply_lexer_directives(lexSpec, grammar.lexerDirectives(), &error)) {
        std::cerr << error << "\n";
        return 2;
    }
    bucle::parser::CodeParser::SpecPresets presets;
    if (!bucle::parser::lexer_presets_from_spec(lexSpec, presets, &error)) {
        std::cerr << error << "\n";
        return 2;
    }
    bucle::parser::CodeParser dynamic(grammar.getStartRule(), &catalog);
    dynamic.applyLexerPresets(presets);
    dynamic.setAstLanguageKey(kLanguageKey);

    const bucle::ast::GenericNodeSet nodes(bucle::ast::LangRegistrar(kLanguageKey), {"Done"}, {});

    int rc = 0;
    for (int i = 3; i < argc; ++i) {
        const std::string path = argv[i];
        const Record generated = parseGenerated(path);
        const Record interpreted = parseDynamic(dynamic, path);
        std::cout << "== " << path << "\n";
        if (generated == interpreted) {
            std::cout << generated.text();
            continue;
        }
        rc = 1;
        std::cout << "THE PARSERS DISAGREE\n-- generated --\n" << generated.text()
                  << "-- dynamic --\n" << interpreted.text();
    }
    return rc;
}
