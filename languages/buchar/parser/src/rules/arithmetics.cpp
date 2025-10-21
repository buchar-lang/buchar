// AUTO-GENERATED rule TU. DO NOT EDIT.
// === RULE TU: arithmetics.cpp ===
#include "../buchar_parser_common.hpp"
#include <buchar/lexer/lexer_kernel.hpp>
#include <vector>
#include <optional>

namespace buchar { namespace langs { namespace buchar { namespace parser { 

static const ::buchar::ast::assembler::Instr g_code_value_0[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "VariableASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "Identifier",
  { ::buchar::ast::assembler::ValueKind::PlaceholderDollar, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
static const ::buchar::ast::assembler::Instr g_code_value_1[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "NumberASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "Value",
  { ::buchar::ast::assembler::ValueKind::PlaceholderHash, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
struct _Node_value {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_value g_nodes_value[] = {
  { 1, 1004, -1, 1, g_code_value_0, (int)(sizeof(g_code_value_0)/sizeof(g_code_value_0[0])), -1, nullptr },
  { 1, 1003, -1, -1, g_code_value_1, (int)(sizeof(g_code_value_1)/sizeof(g_code_value_1[0])), -1, nullptr },
};

int BucharParser::parse_value() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "value");
  for (;;) {
    const auto& N = g_nodes_value[s];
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
          this->rememberMismatch(N.termId, N.expected, "value");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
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

static const ::buchar::ast::assembler::Instr g_code_operand_1[] = {
{
  ::buchar::ast::assembler::Op::PushToken,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
static const ::buchar::ast::assembler::Instr g_code_operand_2[] = {
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "UnaryOperatorASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::PopToken,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "Operator",
  { ::buchar::ast::assembler::ValueKind::Literal, "-", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "Operand",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
struct _Node_operand {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_operand g_nodes_operand[] = {
  { 2, 0, -1, 1, nullptr, 0, 2, nullptr },
  { 1, 2000, 2, 3, g_code_operand_1, (int)(sizeof(g_code_operand_1)/sizeof(g_code_operand_1[0])), -1, "'-'" },
  { 2, 0, -1, -1, g_code_operand_2, (int)(sizeof(g_code_operand_2)/sizeof(g_code_operand_2[0])), 2, nullptr },
  { 1, 2001, 4, -1, nullptr, 0, -1, "'('" },
  { 2, 0, 5, -1, nullptr, 0, 6, nullptr },
  { 1, 2002, -1, -1, nullptr, 0, -1, "')'" },
};

int BucharParser::parse_operand() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "operand");
  for (;;) {
    const auto& N = g_nodes_operand[s];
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
          this->rememberMismatch(N.termId, N.expected, "operand");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 2: mr = this->parse_value(); break;
          case 6: mr = this->parse_expression(); break;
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

static const ::buchar::ast::assembler::Instr g_code_expression_2[] = {
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RC,
  "",
  "LHS",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "RHS",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
struct _Node_expression {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_expression g_nodes_expression[] = {
  { 2, 0, 1, -1, nullptr, 0, 0, nullptr },
  { 2, 0, 2, 3, nullptr, 0, 3, nullptr },
  { 2, 0, 1, -1, g_code_expression_2, (int)(sizeof(g_code_expression_2)/sizeof(g_code_expression_2[0])), 0, nullptr },
  { 0, 0, -1, -1, nullptr, 0, -1, nullptr },
};

int BucharParser::parse_expression() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "expression");
  for (;;) {
    const auto& N = g_nodes_expression[s];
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
          this->rememberMismatch(N.termId, N.expected, "expression");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 0: mr = this->parse_term(); break;
          case 3: mr = this->parse_BinaryOperandsSecondPriority(); break;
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

static const ::buchar::ast::assembler::Instr g_code_factor_1[] = {
{
  ::buchar::ast::assembler::Op::PushToken,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
static const ::buchar::ast::assembler::Instr g_code_factor_2[] = {
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "BinaryOperatorASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::PopToken,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "Operator",
  { ::buchar::ast::assembler::ValueKind::Literal, "^", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RB,
  "",
  "LHS",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "RHS",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
struct _Node_factor {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_factor g_nodes_factor[] = {
  { 2, 0, 1, -1, nullptr, 0, 5, nullptr },
  { 1, 2003, 2, 3, g_code_factor_1, (int)(sizeof(g_code_factor_1)/sizeof(g_code_factor_1[0])), -1, "'^'" },
  { 2, 0, 1, -1, g_code_factor_2, (int)(sizeof(g_code_factor_2)/sizeof(g_code_factor_2[0])), 5, nullptr },
  { 0, 0, -1, -1, nullptr, 0, -1, nullptr },
};

int BucharParser::parse_factor() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "factor");
  for (;;) {
    const auto& N = g_nodes_factor[s];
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
          this->rememberMismatch(N.termId, N.expected, "factor");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 5: mr = this->parse_operand(); break;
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

static const ::buchar::ast::assembler::Instr g_code_BinaryOperandsFirstPriority_0[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "BinaryOperatorASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "Operator",
  { ::buchar::ast::assembler::ValueKind::PlaceholderHash, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
static const ::buchar::ast::assembler::Instr g_code_BinaryOperandsFirstPriority_1[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "BinaryOperatorASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "Operator",
  { ::buchar::ast::assembler::ValueKind::PlaceholderHash, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
static const ::buchar::ast::assembler::Instr g_code_BinaryOperandsFirstPriority_2[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "BinaryOperatorASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "Operator",
  { ::buchar::ast::assembler::ValueKind::PlaceholderHash, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
static const ::buchar::ast::assembler::Instr g_code_BinaryOperandsFirstPriority_3[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "BinaryOperatorASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "Operator",
  { ::buchar::ast::assembler::ValueKind::PlaceholderHash, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
struct _Node_BinaryOperandsFirstPriority {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_BinaryOperandsFirstPriority g_nodes_BinaryOperandsFirstPriority[] = {
  { 1, 2004, -1, 1, g_code_BinaryOperandsFirstPriority_0, (int)(sizeof(g_code_BinaryOperandsFirstPriority_0)/sizeof(g_code_BinaryOperandsFirstPriority_0[0])), -1, "'*'" },
  { 1, 2005, -1, 2, g_code_BinaryOperandsFirstPriority_1, (int)(sizeof(g_code_BinaryOperandsFirstPriority_1)/sizeof(g_code_BinaryOperandsFirstPriority_1[0])), -1, "'/'" },
  { 1, 2006, -1, 3, g_code_BinaryOperandsFirstPriority_2, (int)(sizeof(g_code_BinaryOperandsFirstPriority_2)/sizeof(g_code_BinaryOperandsFirstPriority_2[0])), -1, "'div'" },
  { 1, 2007, -1, -1, g_code_BinaryOperandsFirstPriority_3, (int)(sizeof(g_code_BinaryOperandsFirstPriority_3)/sizeof(g_code_BinaryOperandsFirstPriority_3[0])), -1, "'mod'" },
};

int BucharParser::parse_BinaryOperandsFirstPriority() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "BinaryOperandsFirstPriority");
  for (;;) {
    const auto& N = g_nodes_BinaryOperandsFirstPriority[s];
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
          this->rememberMismatch(N.termId, N.expected, "BinaryOperandsFirstPriority");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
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

static const ::buchar::ast::assembler::Instr g_code_BinaryOperandsSecondPriority_0[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "BinaryOperatorASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "Operator",
  { ::buchar::ast::assembler::ValueKind::PlaceholderHash, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
static const ::buchar::ast::assembler::Instr g_code_BinaryOperandsSecondPriority_1[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "BinaryOperatorASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "Operator",
  { ::buchar::ast::assembler::ValueKind::PlaceholderHash, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
struct _Node_BinaryOperandsSecondPriority {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_BinaryOperandsSecondPriority g_nodes_BinaryOperandsSecondPriority[] = {
  { 1, 2008, -1, 1, g_code_BinaryOperandsSecondPriority_0, (int)(sizeof(g_code_BinaryOperandsSecondPriority_0)/sizeof(g_code_BinaryOperandsSecondPriority_0[0])), -1, "'+'" },
  { 1, 2000, -1, -1, g_code_BinaryOperandsSecondPriority_1, (int)(sizeof(g_code_BinaryOperandsSecondPriority_1)/sizeof(g_code_BinaryOperandsSecondPriority_1[0])), -1, "'-'" },
};

int BucharParser::parse_BinaryOperandsSecondPriority() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "BinaryOperandsSecondPriority");
  for (;;) {
    const auto& N = g_nodes_BinaryOperandsSecondPriority[s];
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
          this->rememberMismatch(N.termId, N.expected, "BinaryOperandsSecondPriority");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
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

static const ::buchar::ast::assembler::Instr g_code_term_2[] = {
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RC,
  "",
  "LHS",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "RHS",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
struct _Node_term {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_term g_nodes_term[] = {
  { 2, 0, 1, -1, nullptr, 0, 4, nullptr },
  { 2, 0, 2, 3, nullptr, 0, 7, nullptr },
  { 2, 0, 1, -1, g_code_term_2, (int)(sizeof(g_code_term_2)/sizeof(g_code_term_2[0])), 4, nullptr },
  { 0, 0, -1, -1, nullptr, 0, -1, nullptr },
};

int BucharParser::parse_term() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "term");
  for (;;) {
    const auto& N = g_nodes_term[s];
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
          this->rememberMismatch(N.termId, N.expected, "term");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 4: mr = this->parse_factor(); break;
          case 7: mr = this->parse_BinaryOperandsFirstPriority(); break;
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
