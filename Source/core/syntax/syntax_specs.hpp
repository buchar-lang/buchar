// syntax_specs.hpp

//--- Syntax Lexer Specifications
#ifndef BUCHAR_SYNTAX_SPECS_HPP
#define BUCHAR_SYNTAX_SPECS_HPP

#include "lexer/lexer_kernel.hpp" // Include LexerSpec definition
#include "lexer/lexer_config.hpp" // Include LexerConfig definition

namespace buchar::syntax {

// --- Custom TokenIds for Buchar Syntax Specification ---
enum : buchar::lex::TokenId {
    TK_NONTERM = 1000,          // <NonTerminal>
    TK_TERMINAL,                // 'terminal'
    TK_NUM_PLACEHOLDER,         // #
    TK_IDENT_PLACEHOLDER,       // $
    TK_CODEBLOCK,               // { ... }
    TK_ALTERNATIVE,             // ,
    TK_SEMI,                    // ;
    TK_COLON,                   // :
    TK_DOT,                     // .
    TK_ASSIGN,                  // =
    TK_LBRACK,                  // [
    TK_RBRACK                   // ]
};    

// --- Buchar Syntax Specification ------------------------------------------------------
buchar::lex::LexerSpec makeSyntaxSpec();

} // namespace buchar::syntax

#endif
