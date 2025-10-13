#ifndef BUCHAR_LANGS_BUCHAR_LEXER_HPP
#define BUCHAR_LANGS_BUCHAR_LEXER_HPP

#include <buchar/lexer/lexer_kernel.hpp>
#include <buchar/lexer/lexer_config.hpp>

namespace buchar::langs::buchar::lexer {

  enum : ::buchar::lex::TokenId {
    TK_DIV = 2006,
    TK_MOD = 2007,
    TK_MINUS = 2000,
    TK_LPAREN = 2001,
    TK_RPAREN = 2002,
    TK_CARET = 2003,
    TK_STAR = 2004,
    TK_SLASH = 2005,
    TK_PLUS = 2008,
    TK_DOT = 2009,
    TK_STRING = ::buchar::lex::TK_STRING,
    TK_BLOCKTEXT = ::buchar::lex::TK_BLOCKTEXT
  };

  ::buchar::lex::LexerSpec makeBucharLexerSpec();

} // namespace buchar::langs::buchar::lexer

#endif // BUCHAR_LANGS_BUCHAR_LEXER_HPP
