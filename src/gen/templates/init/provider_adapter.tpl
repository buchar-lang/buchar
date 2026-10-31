#include <bucle/langs/{{LANG}}/interface/provider_adapter.hpp>

#include <bucle/compiler/frontend/lang/provider_registry.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>

#include <bucle/langs/{{LANG}}/ast/registry.hpp>
#include <bucle/langs/{{LANG}}/lexer/{{LANG}}_tokens.hpp>
#include <bucle/langs/{{LANG}}/parser/{{LANG}}_parser.hpp>

namespace bucle::langs::{{LANG}} {

const ::bucle::lex::LexerSpec& {{CLASS_NAME}}::lexer_spec() const {
  if (!cached_) {
    cached_ = std::make_unique<::bucle::lex::LexerSpec>(
      {{LEXER_NS}}::{{LEXER_FUNC}}()
    );
  }
  return *cached_;
}

bool {{CLASS_NAME}}::parse_file(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const
{
  auto spec = {{LEXER_NS}}::{{LEXER_FUNC}}();
  return parse_file_with_spec(path, outRoot, spec);
}

bool {{CLASS_NAME}}::parse_file_with_spec(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec) const
{
  return parse_file_observed(path, outRoot, spec, {});
}

bool {{CLASS_NAME}}::parse_file_observed(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec,
  const ::bucle::syntax::SnippetObserver& onSnippet) const
{
  ::bucle::ast::LangRegistrar reg(language_key());
  this->register_ast_nodes(reg);
  {{PARSER_NS}}::{{PARSER_CLASS}} P;
  P.setAstLanguageKey(language_key());
  P.setSnippetObserver(onSnippet);
  P.resetSpec(spec);
  if (!P.parseFile(path)) { outRoot.reset(); return false; }
  outRoot = std::move(P.rootHandle());
  return static_cast<bool>(outRoot);
}

void {{CLASS_NAME}}::register_ast_nodes(::bucle::ast::LangRegistrar& reg) const {
  ::bucle::langs::{{LANG}}::ast::register_{{LANG}}_nodes(&reg);
}

BUCLE_REGISTER_PROVIDER("{{LANG}}", {{CLASS_NAME}})

} // namespace bucle::langs::{{LANG}}
