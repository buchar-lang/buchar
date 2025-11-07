// =============================================
// File: src/cli/cmd/compile_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cli/cmd/compile_engine.hpp>

#include <iostream>
#include <filesystem>
#include <memory>

#include <bucle/cli/cmd/parse_engine.hpp>  // reuse dynamic/hardcoded setup patterns
#include <bucle/lang/provider_registry.hpp>

#include <bucle/ast/ast_node_print.hpp>
#include <bucle/ast/lang_scoped.hpp>

#include <bucle/util/manifest_utils.hpp>
#include <bucle/util/json_wrapper.hpp>

#include <bucle/lexer/token_names.hpp>
#include <bucle/lexer/lexer_specs_print.hpp> // (optional; only if you'll expose --print-specs later)

#include <bucle/syntax/syntax_parser.hpp>
#include <bucle/syntax/terminal_catalog.hpp>
#include <bucle/parser/code_parser.hpp>

#include <bucle/passes/pass_manager.hpp>          
#include <bucle/passes/ast_pass.hpp>              
#include <bucle/passes/bir_pass.hpp>              

#include <bucle/lowering/ast_to_bir.hpp>          
#include <bucle/bir/module.hpp>                   
#include <bucle/bir/printer.hpp>                  
#include <bucle/bir/verifier.hpp>                 

#include <bucle/lowering/bir_to_llvm.hpp>         
#include <bucle/llvm/pipeline.hpp>                

// Need complete types for std::unique_ptr<llvm::LLVMContext/Module> in this TU
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>


namespace fs = std::filesystem;

namespace {
using Json = nlohmann::json;
static const Json& J (const Json& M, const char* key){ static Json e; return M.contains(key) ? M.at(key) : e; }
static const Json& JG(const Json& o, const char* key){ static Json e; return o.contains(key) ? o.at(key) : e; }
static bool B(const Json& v, bool def=false){ return v.is_boolean() ? v.get<bool>() : def; }

static bool map_builtin_token(const std::string& s, ::bucle::lex::TokenId& out) {
  using namespace bucle::lex;
  if (s == "TK_STRING")    { out = TK_STRING;    return true; }
  if (s == "TK_BLOCKTEXT") { out = TK_BLOCKTEXT; return true; }
  if (s == "TK_IDENTIFIER"){ out = TK_IDENTIFIER;return true; }
  if (s == "TK_NUMBER")    { out = TK_NUMBER;    return true; }
  if (s == "TK_EOF")       { out = TK_EOF;       return true; }
  if (s == "TK_INVALID")   { out = TK_INVALID;   return true; }
  return false;
}
} // namespace

namespace bucle::cli::cmd {

  // ---- Local helpers to map CLI enums -> llvmutil enums ----
static inline bucle::llvmutil::EmitKind toLlEmit(bucle::cli::cmd::EmitKind k) {
  using C = bucle::cli::cmd::EmitKind;
  using L = bucle::llvmutil::EmitKind;
  switch (k) {
    case C::LL:  return L::LL;
    case C::BC:  return L::BC;
    case C::OBJ: return L::OBJ;
    case C::EXE: return L::EXE;
  }
  return L::LL; // fallback
}
static inline bucle::llvmutil::OptLevel toLlOpt(bucle::cli::cmd::OptLevel o) {
  using C = bucle::cli::cmd::OptLevel;
  using L = bucle::llvmutil::OptLevel;
  switch (o) {
    case C::O0: return L::O0;
    case C::O1: return L::O1;
    case C::O2: return L::O2;
    case C::O3: return L::O3;
  }
  return L::O2; // fallback
}

static int compile_one_dynamic(const CompileOptions& opt,
                               bucle::parser::CodeParser& codeParser,
                               const std::string& path)
{
  // 1) Parse → AST
  if (!codeParser.parseCode(path)) {
    std::cerr << "Failed to parse: " << path << "\n";
    return 4;
  }
  const auto* root = codeParser.root();
  if (!root) {
    std::cerr << "Note: parse succeeded but no AST root was produced.\n";
    return 4;
  }

  // Optional: print AST
  if (opt.print_ast) {
    bucle::lex::TokenNameIndex tnames(codeParser.spec());
    bucle::ast::ASTPrintOptions p;
    p.tokenNames = &tnames;
    p.print = [](std::string_view line){ std::printf("%.*s\n",(int)line.size(),line.data()); };
    p.flattenSequenceChains = opt.print_flattened;
    std::cout << "-- AST --\n";
    printAST(*root, p);
  }

  // 2) AST passes (central PM, language-selected list)
  bucle::passes::PassManager pm;
  pm.configureForLanguage(opt.language.value_or(""));     // helps resolve pass names/aliases
  for (auto& name : opt.ast_passes) pm.addASTByName(name);
  if (!pm.runOnAST(*root)) {
    std::cerr << "AST pass pipeline failed.\n";
    return 5;
  }

  // 3) AST → BIR
  bucle::bir::Module birMod;
  {
    bucle::lowering::ASTLoweringOptions lo;
    lo.languageKey = opt.language.value_or("");
    bucle::lowering::lowerASTtoBIR(*root, birMod, lo);  // may throw or return status in your impl
  }

  // 4) BIR verification/print
  if (opt.verify_bir) {
    auto vr = bucle::bir::verify(birMod);
    if (!vr.ok) {
      std::cerr << "BIR verification failed: " << vr.message << "\n";
      return 6;
    }
  }
  if (opt.print_bir) {
    std::cout << "-- BIR --\n";
    bucle::bir::print(birMod, std::cout);
  }

  // 5) BIR passes
  for (auto& name : opt.bir_passes) pm.addBIRByName(name);
  if (!pm.runOnBIR(birMod)) {
    std::cerr << "BIR pass pipeline failed.\n";
    return 7;
  }

  // 6) BIR → LLVM IR
  std::unique_ptr<llvm::LLVMContext> llctx;
  std::unique_ptr<llvm::Module>      llmod;
  {
    bucle::lowering::BIRToLLVMOptions ko;
    ko.optLevel = (int)opt.opt;
    auto out = bucle::lowering::lowerBIRtoLLVM(birMod, ko);
    if (!out) {
      std::cerr << "Lowering to LLVM failed.\n";
      return 8;
    }
    llctx = std::move(out->ctx);
    llmod = std::move(out->mod);
  }

  // 7) LLVM pipeline + emission
  bucle::llvmutil::EmitOptions eo;
  eo.kind = toLlEmit(opt.emit);
  eo.opt  = toLlOpt(opt.opt);
  eo.outDir = opt.output_dir;
  eo.baseInput = path;
  eo.verify = opt.verify_llvm;

  auto ok = bucle::llvmutil::optimizeAndEmit(*llctx, *llmod, eo);
  if (!ok) return 9;

  return 0;
}

int run_compile(const CompileOptions& opt) {
  if (opt.files.empty()) {
    std::cerr << "No input files.\n";
    return 1;
  }

  // ---------------- Hardcoded path ----------------
  if (opt.mode == CompileMode::Hardcoded) {
    if (!opt.language || *opt.language == "none") {
      std::cerr << "Hardcoded mode requires --language of a compiled-in provider.\n";
      return 2;
    }
    auto provider = bucle::lang::ProviderRegistry::instance().make(*opt.language);
    if (!provider) {
      std::cerr << "Unknown language '" << *opt.language << "' (no provider).\n";
      return 2;
    }
    // For each file: provider->parse_file_with_spec(...) → AST → passes → BIR → LLVM
    const auto& spec = provider->lexer_spec();

    int rc = 0;
    for (const auto& path : opt.files) {
      std::unique_ptr<bucle::ast::BaseASTNode> root;
      if (!provider->parse_file_with_spec(path, root, spec)) {
        std::cerr << "Failed to parse: " << path << "\n";
        rc = 4; continue;
      }
      // AST print (optional)
      if (opt.print_ast && root) {
        bucle::lex::TokenNameIndex tnames(spec);
        bucle::ast::ASTPrintOptions p;
        p.tokenNames = &tnames;
        p.print = [](std::string_view line){ std::printf("%.*s\n",(int)line.size(),line.data()); };
        std::cout << "-- AST --\n";
        printAST(*root, p);
      }

      // AST passes
      bucle::passes::PassManager pm;
      pm.configureForLanguage(*opt.language);
      for (auto& name : opt.ast_passes) pm.addASTByName(name);
      if (!pm.runOnAST(*root)) { std::cerr << "AST pass pipeline failed.\n"; rc = 5; continue; }

      // AST → BIR
      bucle::bir::Module birMod;
      bucle::lowering::ASTLoweringOptions lo;
      lo.languageKey = *opt.language;
      bucle::lowering::lowerASTtoBIR(*root, birMod, lo);

      if (opt.verify_bir) {
        auto vr = bucle::bir::verify(birMod);
        if (!vr.ok) { std::cerr << "BIR verification failed: " << vr.message << "\n"; rc = 6; continue; }
      }
      if (opt.print_bir) {
        std::cout << "-- BIR --\n";
        bucle::bir::print(birMod, std::cout);
      }

      for (auto& name : opt.bir_passes) pm.addBIRByName(name);
      if (!pm.runOnBIR(birMod)) { std::cerr << "BIR pass pipeline failed.\n"; rc = 7; continue; }

      // BIR → LLVM IR
      std::unique_ptr<llvm::LLVMContext> llctx;
      std::unique_ptr<llvm::Module>      llmod;
      {
        bucle::lowering::BIRToLLVMOptions ko; ko.optLevel = (int)opt.opt;
        auto out = bucle::lowering::lowerBIRtoLLVM(birMod, ko);
        if (!out) { std::cerr << "Lowering to LLVM failed.\n"; rc = 8; continue; }
        llctx = std::move(out->ctx); llmod = std::move(out->mod);
      }

      // LLVM pipeline + emission
      bucle::llvmutil::EmitOptions eo;
      eo.kind = toLlEmit(opt.emit);
      eo.opt  = toLlOpt(opt.opt);
      eo.outDir = opt.output_dir;
      eo.baseInput = path;
      eo.verify = opt.verify_llvm;
      if (!bucle::llvmutil::optimizeAndEmit(*llctx, *llmod, eo)) { rc = 9; continue; }
    }
    return rc;
  }

  // ---------------- Dynamic path ----------------
  if (!opt.syntax_file) {
    std::cerr << "Error: --syntax <file> is required for dynamic mode.\n";
    return 2;
  }

  bucle::syntax::TerminalCatalog termCatalog("TOK_");
  bucle::syntax::SyntaxParser syn; syn.setTerminalCatalog(&termCatalog);
  if (!syn.parseSyntaxFile(*opt.syntax_file) || syn.getError() != 0) {
    std::cerr << "Failed to compile syntax grammar: " << *opt.syntax_file << "\n";
    return 3;
  }
  bucle::parser::CodeParser codeParser(syn.getStartRule(), &termCatalog);
  codeParser.setVerbosity(opt.verbosity);
  codeParser.setLogLexer(opt.log_lexer_engine);

  // ---------------- Manifest-driven lexer presets (match parse_engine) ----------------
  if (opt.language) {
    std::string merr;
    auto mj = bucle::cli::paths::load_manifest_resolved(*opt.language,
              opt.languages_dir ? std::optional<fs::path>(*opt.languages_dir) : std::optional<fs::path>{},
              merr);
    if (!mj) {
      std::cerr << "Warning: " << merr << " (continuing with default dynamic presets)\n";
    } else {
      const auto& M     = *mj;
      const auto& Jgen  = J(M, "generator");
      const auto& Jlex  = JG(Jgen, "lexer");
      const auto& Jspec = JG(Jlex, "spec");

      if (!Jspec.is_null()) {
        bucle::parser::CodeParser::SpecPresets presets;

        if (Jspec.contains("identifiersCaseSensitive"))
          presets.identifiersCaseSensitive = B(JG(Jspec, "identifiersCaseSensitive"), true);
        presets.skipCommentsToWhitespace = B(JG(Jspec, "skipCommentsToWhitespace"), true);
        presets.handleDirectives         = B(JG(Jspec, "handleDirectives"), true);

        if (Jspec.contains("includePaths")) {
          const auto& arr = JG(Jspec, "includePaths");
          if (arr.is_array()) {
            for (const auto& e : arr) if (e.is_string())
              presets.includePaths.push_back(e.get<std::string>());
          }
        }

        if (Jspec.contains("delimiters")) {
          const auto& arr = JG(Jspec, "delimiters");
          if (arr.is_array()) for (const auto& d : arr) if (d.is_object()) {
            bucle::lex::DelimiterDef dd;

            if (d.contains("id")) {
              if (d["id"].is_number_integer()) {
                dd.id = static_cast<bucle::lex::TokenId>(d["id"].get<int>());
              } else if (d["id"].is_string()) {
                const std::string sym = d["id"].get<std::string>();
                if (!map_builtin_token(sym, dd.id)) continue; // skip unknown symbolic id
              }
            }
            if (d.contains("name")  && d["name"].is_string())  dd.name  = d["name"].get<std::string>();
            if (d.contains("open")  && d["open"].is_string())  dd.open  = d["open"].get<std::string>();
            if (d.contains("close") && d["close"].is_string()) dd.close = d["close"].get<std::string>();

            if (d.contains("isComment"))     dd.isComment     = B(d["isComment"],     dd.isComment);
            if (d.contains("allowNesting"))  dd.allowNesting  = B(d["allowNesting"],  dd.allowNesting);
            if (d.contains("includeDelims")) dd.includeDelims = B(d["includeDelims"], dd.includeDelims);
            if (d.contains("allowEscapes"))  dd.allowEscapes  = B(d["allowEscapes"],  dd.allowEscapes);

            presets.delimiters.push_back(std::move(dd));
          }
        }

        codeParser.applyLexerPresets(presets);
      }
    }
  }

  // ---- Register AST node classes for the selected language (dynamic path) ----
  // This mirrors parse_engine: we must register node constructors under the
  // language prefix so that CREATE "pascalli::Foo" resolves during AST assembly.
  if (opt.language && *opt.language != "none") {
    auto prov = bucle::lang::ProviderRegistry::instance().make(*opt.language);
    if (!prov) {
      std::cerr << "Unknown language '" << *opt.language << "' (no provider loaded).\n";
      return 2;
    }
    // Register prefixed nodes: "pascalli::*", "buchar::*", ...
    bucle::ast::LangRegistrar reg(*opt.language);
    prov->register_ast_nodes(reg);
    // Tell the ASTComputer which prefix to use for CREATE
    codeParser.setAstLanguageKey(*opt.language);
  }
  // ---------------------------------------------------------------------------

  codeParser.setSyntaxCheck(opt.syntax_check);
  codeParser.setLogLexer(opt.log_lexer_engine);
  if (opt.log_ast_engine) codeParser.setAstEngineLogger(&std::cout, bucle::ast::ASTComputer::LogLevel::Ops);

  int rc = 0;
  for (const auto& path : opt.files) {
    rc |= compile_one_dynamic(opt, codeParser, path);
  }
  return rc;
}

} // namespace bucle::cli::cmd
