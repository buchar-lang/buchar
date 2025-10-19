// AUTO-GENERATED rule TU. DO NOT EDIT.
// === RULE TU: pascalli.cpp ===
#include "../pascalli_parser_common.hpp"
#include <buchar/lexer/lexer_kernel.hpp>
#include <vector>
#include <optional>

namespace buchar { namespace langs { namespace pascalli { namespace parser { 

static const ::buchar::ast::assembler::Instr g_code_start_0[] = {
 {
	::buchar::ast::assembler::Op::Pop,
	::buchar::ast::assembler::Reg::RB,
	::buchar::ast::assembler::Reg::RA,
	"",
	"",
	{ ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
struct _Node_start {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_start g_nodes_start[] = {
  { 2, 0, 1, -1, g_code_start_0, 1, 10, nullptr },
  { 1, 2009, -1, -1, nullptr, 0, -1, "'.'" },
};

int PascalliParser::parse_start() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "start");
  for (;;) {
    const auto& N = g_nodes_start[s];
    switch (N.kind) {
      case 0: { // Epsilon
        if (N.code && !this->executeProgram(N.code, N.codeLen)) return -1;
        s = N.next; if (s < 0) return 1; continue;
      }
      case 1: { // Terminal
        if (this->termMatches(N.termId)) {
          if (N.code && !this->executeProgram(N.code, N.codeLen)) return -1;
          this->consume();
          s = N.next; if (s < 0) return 1; continue;
        } else {
          this->rememberMismatch(N.termId, N.expected, "start");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 10: mr = this->parse_sequence(); break;
          default: mr = 1; break;
        }
        if (mr == 1) {
          if (N.code && !this->executeProgram(N.code, N.codeLen)) return -1;
          s = N.next; if (s < 0) return 1; continue;
        } else if (mr == 0) {
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        } else {
          return -1;
        }
      }
    } // switch
  } // for
}

} } } } 
