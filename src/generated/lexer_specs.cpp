#include <buchar/generated/lexer_specs.hpp>
#include <buchar/lexer/lexer_config.hpp>

namespace buchar::generated {

using namespace buchar::lex;

LexerSpec makeGeneratedLexerSpec() {
  LexerSpec spec;
  spec.identifiersCaseSensitive = false;
  spec.skipCommentsToWhitespace = true;
  spec.handleDirectives         = true;

  // Delimiters: strings and block comments (comment is trivia)
  spec.delimiters.push_back(DelimiterDef{
    "\"", "\"", "TK_STRING", /*id*/ 2100,
    /*allowNesting*/false, /*allowEscapes*/false,
    /*includeDelims*/false, /*isComment*/false
  });
  spec.delimiters.push_back(DelimiterDef{
    "/*", "*/", "TK_BLOCK_COMMENT", /*id*/ 2101,
    /*allowNesting*/true, /*allowEscapes*/false,
    /*includeDelims*/false, /*isComment*/true
  });

  // A small arithmetic-ish terminal set
  int id = 2000;
  auto lit = [&](const char* spelling, const char* name, bool keyword=false, bool cs=true) {
    spec.terminals.push_back(TerminalDef{spelling, name, static_cast<TokenId>(id++), cs, keyword});
  };

  lit("+", "TK_PLUS");
  lit("-", "TK_MINUS");
  lit("*", "TK_STAR");
  lit("/", "TK_SLASH");
  lit("(", "TK_LPAREN");
  lit(")", "TK_RPAREN");
  lit("=", "TK_ASSIGN");
  lit(",", "TK_COMMA");
  lit(";", "TK_SEMI");
  lit(":", "TK_COLON");
  lit("mod", "TK_MOD", /*keyword=*/true, /*caseSensitive=*/false);

  return spec;
}

} // namespace buchar::generated
