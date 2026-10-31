#include <memory>
#include <string>
#include <bucle/compiler/frontend/lang/provider.hpp>

namespace bucle::langs::{{LANG}} {

class {{CLASS_NAME}} final : public ::bucle::lang::Provider {
public:
  std::string language_key() const override { return "{{LANG}}"; }
  const ::bucle::lex::LexerSpec& lexer_spec() const override;
  std::unique_ptr<::bucle::parser::CodeParser> make_parser() const override { return {}; }
  bool parse_file(const std::string& path,
                  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const override;
  bool parse_file_with_spec(const std::string& path,
                            std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
                            const ::bucle::lex::LexerSpec& spec) const override;
  bool parse_file_observed(const std::string& path,
                           std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
                           const ::bucle::lex::LexerSpec& spec,
                           const ::bucle::syntax::SnippetObserver& onSnippet) const override;
  void register_ast_nodes(::bucle::ast::LangRegistrar& reg) const override;

private:
  mutable std::unique_ptr<::bucle::lex::LexerSpec> cached_;
};

} // namespace bucle::langs::{{LANG}}
