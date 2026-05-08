// =============================================
// File: languages\buchar\interface\src\provider_adapter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/interface/provider_adapter.hpp>

// New registry hook
#include <bucle/compiler/frontend/lang/provider_registry.hpp>

// Language AST registry (your current function)
#include <bucle/langs/buchar/ast/registry.hpp>

#include <bucle/langs/buchar/lexer/buchar_tokens.hpp>   // makeBucharLexerSpec()
#include <bucle/langs/buchar/parser/buchar_parser.hpp>  // BucharParser

// ---- Centralized language control panel (lowerers, passes) ------------------
// Keep all language-specific registrations here so maintainers have one place
// to review how this language integrates with the shared BUCLE pipeline.
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>            // BaseASTNode
#include <bucle/compiler/bir/module.hpp>                // bucle::bir::Module
#include <bucle/compiler/lowering/ast_to_bir.hpp>       // registerAstToBirLowerer, ASTLoweringOptions
//#include <bucle/compiler/sem/passes/registry.hpp>         // (future) language BIR/AST pass registrations
//#include <bucle/compiler/lowering/bir_to_llvm.hpp>    // (future) custom BIR->LLVM hooks if needed

namespace {
// Stub lowering function (replace with real walker). Lives here so that
// “control panel” stays in one TU per language.
static void lower_buchar_ast_to_bir(const bucle::ast::BaseASTNode& root,
                                      bucle::bir::Module&            mod,
                                      const bucle::lowering::ASTLoweringOptions& opts)
{
    (void)root; (void)opts;
    // TODO: Walk Buchar AST and populate `mod`.
    // Keep this TU as a thin delegator if the real implementation grows:
    // call into languages/buchar/lowering/... files from here.
}

// Static registrar: runs at load/link time when this object file is present.
struct BucharControlPanelRegistrar {
    BucharControlPanelRegistrar() {
        // 1) AST -> BIR lowerer
        bucle::lowering::registerAstToBirLowerer("buchar", &lower_buchar_ast_to_bir);

        // 2) (Optional) AST/BIR pass aliases for this language
        // bucle::passes::registerAstPassAlias("buchar", "fold-const", "ConstFoldPass");
        // bucle::passes::registerBirPassAlias("buchar", "dce", "DeadCodeElim");
    }
};

static BucharControlPanelRegistrar _bucharControlPanelRegistrar;

} // namespace


namespace bucle::langs::buchar {

const ::bucle::lex::LexerSpec& BucharHardcodedProvider::lexer_spec() const {
  if (!cached_) {
    cached_ = std::make_unique<::bucle::lex::LexerSpec>(
      ::bucle::langs::buchar::lexer::makeBucharLexerSpec()
    );
  }
  return *cached_;
}

bool BucharHardcodedProvider::parse_file(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const
{
  // Build a default spec and delegate
  auto spec = ::bucle::langs::buchar::lexer::makeBucharLexerSpec();
  return parse_file_with_spec(path, outRoot, spec);
}

bool BucharHardcodedProvider::parse_file_with_spec(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec) const
{
  // 1) Ensure this language’s AST nodes are registered (prefixed only)
  ::bucle::ast::LangRegistrar reg(language_key()); // "buchar"
  this->register_ast_nodes(reg);

  // 2) Create parser and inject the language key so CREATE uses "buchar::<name>"
  ::bucle::langs::buchar::parser::BucharParser P;
  P.setAstLanguageKey(language_key());
  P.resetSpec(spec);

  if (!P.parseFile(path)) { outRoot.reset(); return false; }
  outRoot = std::move(P.rootHandle());
  return static_cast<bool>(outRoot);
}

void BucharHardcodedProvider::register_ast_nodes(::bucle::ast::LangRegistrar& reg) const {
  ::bucle::langs::buchar::ast::register_buchar_nodes(&reg);
}

// ---- static registration into the global ProviderRegistry ----
BUCLE_REGISTER_PROVIDER("buchar", BucharHardcodedProvider)

} // namespace bucle::langs::buchar
