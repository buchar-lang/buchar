// =============================================
// File: languages\pascalli\interface\src\provider_adapter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/interface/provider_adapter.hpp>

// New registry hook
#include <bucle/lang/provider_registry.hpp>

// Language AST registry (your current function)
#include <bucle/langs/pascalli/ast/registry.hpp>

#include <bucle/langs/pascalli/lexer/pascalli_tokens.hpp>   // makePascalliLexerSpec()
#include <bucle/langs/pascalli/parser/pascalli_parser.hpp>  // PascalliParser

// ---- Centralized language control panel (lowerers, passes) ------------------
// Keep all language-specific registrations here so maintainers have one place
// to review how this language integrates with the shared BUCLE pipeline.
#include <bucle/ast/ast_kernel.hpp>            // BaseASTNode
#include <bucle/bir/module.hpp>                // bucle::bir::Module
#include <bucle/lowering/ast_to_bir.hpp>       // registerAstToBirLowerer, ASTLoweringOptions
//#include <bucle/passes/registry.hpp>         // (future) language BIR/AST pass registrations
//#include <bucle/lowering/bir_to_llvm.hpp>    // (future) custom BIR->LLVM hooks if needed

namespace {
// Stub lowering function (replace with real walker). Lives here so that
// “control panel” stays in one TU per language.
static void lower_pascalli_ast_to_bir(const bucle::ast::BaseASTNode& root,
                                      bucle::bir::Module&            mod,
                                      const bucle::lowering::ASTLoweringOptions& opts)
{
    (void)root; (void)opts;
    // TODO: Walk Pascalli AST and populate `mod`.
    // Keep this TU as a thin delegator if the real implementation grows:
    // call into languages/pascalli/lowering/... files from here.
}

// Static registrar: runs at load/link time when this object file is present.
struct PascalliControlPanelRegistrar {
    PascalliControlPanelRegistrar() {
        // 1) AST -> BIR lowerer
        bucle::lowering::registerAstToBirLowerer("pascalli", &lower_pascalli_ast_to_bir);

        // 2) (Optional) AST/BIR pass aliases for this language
        // bucle::passes::registerAstPassAlias("pascalli", "fold-const", "ConstFoldPass");
        // bucle::passes::registerBirPassAlias("pascalli", "dce", "DeadCodeElim");
    }
};

static PascalliControlPanelRegistrar _pascalliControlPanelRegistrar;

} // namespace

namespace bucle::langs::pascalli {

const ::bucle::lex::LexerSpec& PascalliHardcodedProvider::lexer_spec() const {
  if (!cached_) {
    cached_ = std::make_unique<::bucle::lex::LexerSpec>(
      ::bucle::langs::pascalli::lexer::makePascalliLexerSpec()
    );
  }
  return *cached_;
}

bool PascalliHardcodedProvider::parse_file(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const
{
  // Build a default spec and delegate
  auto spec = ::bucle::langs::pascalli::lexer::makePascalliLexerSpec();
  return parse_file_with_spec(path, outRoot, spec);
}

bool PascalliHardcodedProvider::parse_file_with_spec(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec) const
{
  // 1) Ensure this language’s AST nodes are registered (prefixed only)
  ::bucle::ast::LangRegistrar reg(language_key()); // "buchar"
  this->register_ast_nodes(reg);

  // 2) Create parser and inject the language key so CREATE uses "bucle::<name>"
  ::bucle::langs::pascalli::parser::PascalliParser P;
  P.setAstLanguageKey(language_key());
  P.resetSpec(spec);
  
  if (!P.parseFile(path)) { outRoot.reset(); return false; }
  outRoot = std::move(P.rootHandle());
  return static_cast<bool>(outRoot);
}

void PascalliHardcodedProvider::register_ast_nodes(::bucle::ast::LangRegistrar& reg) const {
  ::bucle::langs::pascalli::ast::register_pascalli_nodes(&reg);
}

// ---- static registration into the global ProviderRegistry ----
BUCLE_REGISTER_PROVIDER("pascalli", PascalliHardcodedProvider)

} // namespace bucle::langs::pascalli
