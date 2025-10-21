// AUTO-GENERATED rule TU. DO NOT EDIT.
// === RULE TU: blocks_reversed.cpp ===
#include "../pascalli_parser_common.hpp"
#include <buchar/lexer/lexer_kernel.hpp>
#include <vector>
#include <optional>

namespace buchar { namespace langs { namespace pascalli { namespace parser { 

static const ::buchar::ast::assembler::Instr g_code_identifier_0[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "IdentifierASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "identifier",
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
struct _Node_identifier {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_identifier g_nodes_identifier[] = {
  { 1, 1004, -1, -1, g_code_identifier_0, (int)(sizeof(g_code_identifier_0)/sizeof(g_code_identifier_0[0])), -1, nullptr },
};

int PascalliParser::parse_identifier() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "identifier");
  for (;;) {
    const auto& N = g_nodes_identifier[s];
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
          this->rememberMismatch(N.termId, N.expected, "identifier");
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

static const ::buchar::ast::assembler::Instr g_code_number_0[] = {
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
  "value",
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
struct _Node_number {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_number g_nodes_number[] = {
  { 1, 1003, -1, -1, g_code_number_0, (int)(sizeof(g_code_number_0)/sizeof(g_code_number_0[0])), -1, nullptr },
};

int PascalliParser::parse_number() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "number");
  for (;;) {
    const auto& N = g_nodes_number[s];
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
          this->rememberMismatch(N.termId, N.expected, "number");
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

static const ::buchar::ast::assembler::Instr g_code_constdeclarationitem_3[] = {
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
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "role",
  { ::buchar::ast::assembler::ValueKind::Literal, "declaration", true }
},
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "ConstDeclarationItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RB,
  "",
  "IDENT",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "VALUE",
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
struct _Node_constdeclarationitem {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_constdeclarationitem g_nodes_constdeclarationitem[] = {
  { 2, 0, 1, -1, nullptr, 0, 2, nullptr },
  { 1, 2000, 2, -1, nullptr, 0, -1, "'='" },
  { 2, 0, 3, -1, nullptr, 0, 3, nullptr },
  { 1, 2001, -1, -1, g_code_constdeclarationitem_3, (int)(sizeof(g_code_constdeclarationitem_3)/sizeof(g_code_constdeclarationitem_3[0])), -1, "';'" },
};

int PascalliParser::parse_constdeclarationitem() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "constdeclarationitem");
  for (;;) {
    const auto& N = g_nodes_constdeclarationitem[s];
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
          this->rememberMismatch(N.termId, N.expected, "constdeclarationitem");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 2: mr = this->parse_identifier(); break;
          case 3: mr = this->parse_number(); break;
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

static const ::buchar::ast::assembler::Instr g_code_constdeclaration_0[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "ConstDeclarationBlockASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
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
static const ::buchar::ast::assembler::Instr g_code_constdeclaration_1[] = {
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
  "SequenceItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "ITEM",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Dup,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
static const ::buchar::ast::assembler::Instr g_code_constdeclaration_2[] = {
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
  "SequenceItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "ITEM",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RC,
  "",
  "NEXT",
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
static const ::buchar::ast::assembler::Instr g_code_constdeclaration_3[] = {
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
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "CONSTANTS",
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
struct _Node_constdeclaration {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_constdeclaration g_nodes_constdeclaration[] = {
  { 1, 2002, 1, -1, g_code_constdeclaration_0, (int)(sizeof(g_code_constdeclaration_0)/sizeof(g_code_constdeclaration_0[0])), -1, "'const'" },
  { 2, 0, 2, -1, g_code_constdeclaration_1, (int)(sizeof(g_code_constdeclaration_1)/sizeof(g_code_constdeclaration_1[0])), 0, nullptr },
  { 2, 0, 2, 3, g_code_constdeclaration_2, (int)(sizeof(g_code_constdeclaration_2)/sizeof(g_code_constdeclaration_2[0])), 0, nullptr },
  { 0, 0, -1, -1, g_code_constdeclaration_3, (int)(sizeof(g_code_constdeclaration_3)/sizeof(g_code_constdeclaration_3[0])), -1, nullptr },
};

int PascalliParser::parse_constdeclaration() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "constdeclaration");
  for (;;) {
    const auto& N = g_nodes_constdeclaration[s];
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
          this->rememberMismatch(N.termId, N.expected, "constdeclaration");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 0: mr = this->parse_constdeclarationitem(); break;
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

static const ::buchar::ast::assembler::Instr g_code_typespecification_0[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "TypeSpecificationItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "tname",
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
static const ::buchar::ast::assembler::Instr g_code_typespecification_1[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "TypeSpecificationItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "tname",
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
static const ::buchar::ast::assembler::Instr g_code_typespecification_2[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "TypeSpecificationItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "tname",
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
struct _Node_typespecification {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_typespecification g_nodes_typespecification[] = {
  { 1, 2003, -1, 1, g_code_typespecification_0, (int)(sizeof(g_code_typespecification_0)/sizeof(g_code_typespecification_0[0])), -1, "'integer'" },
  { 1, 2004, -1, 2, g_code_typespecification_1, (int)(sizeof(g_code_typespecification_1)/sizeof(g_code_typespecification_1[0])), -1, "'real'" },
  { 1, 2005, -1, -1, g_code_typespecification_2, (int)(sizeof(g_code_typespecification_2)/sizeof(g_code_typespecification_2[0])), -1, "'string'" },
};

int PascalliParser::parse_typespecification() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "typespecification");
  for (;;) {
    const auto& N = g_nodes_typespecification[s];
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
          this->rememberMismatch(N.termId, N.expected, "typespecification");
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

static const ::buchar::ast::assembler::Instr g_code_variablessequence_0[] = {
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "role",
  { ::buchar::ast::assembler::ValueKind::Literal, "declaration", true }
},
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "SequenceItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "ITEM",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Dup,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
static const ::buchar::ast::assembler::Instr g_code_variablessequence_2[] = {
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Set,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "role",
  { ::buchar::ast::assembler::ValueKind::Literal, "declaration", true }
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
  "SequenceItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "ITEM",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RC,
  "",
  "NEXT",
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
static const ::buchar::ast::assembler::Instr g_code_variablessequence_3[] = {
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
struct _Node_variablessequence {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_variablessequence g_nodes_variablessequence[] = {
  { 2, 0, 1, -1, g_code_variablessequence_0, (int)(sizeof(g_code_variablessequence_0)/sizeof(g_code_variablessequence_0[0])), 2, nullptr },
  { 1, 2006, 2, 3, nullptr, 0, -1, "','" },
  { 2, 0, 1, -1, g_code_variablessequence_2, (int)(sizeof(g_code_variablessequence_2)/sizeof(g_code_variablessequence_2[0])), 2, nullptr },
  { 0, 0, -1, -1, g_code_variablessequence_3, (int)(sizeof(g_code_variablessequence_3)/sizeof(g_code_variablessequence_3[0])), -1, nullptr },
};

int PascalliParser::parse_variablessequence() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "variablessequence");
  for (;;) {
    const auto& N = g_nodes_variablessequence[s];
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
          this->rememberMismatch(N.termId, N.expected, "variablessequence");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 2: mr = this->parse_identifier(); break;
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

static const ::buchar::ast::assembler::Instr g_code_vardeclarationitem_3[] = {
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
  "VarDeclarationItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RB,
  "",
  "IDENTIFIERS",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "TYPE",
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
struct _Node_vardeclarationitem {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_vardeclarationitem g_nodes_vardeclarationitem[] = {
  { 2, 0, 1, -1, nullptr, 0, 6, nullptr },
  { 1, 2007, 2, -1, nullptr, 0, -1, "':'" },
  { 2, 0, 3, -1, nullptr, 0, 5, nullptr },
  { 1, 2001, -1, -1, g_code_vardeclarationitem_3, (int)(sizeof(g_code_vardeclarationitem_3)/sizeof(g_code_vardeclarationitem_3[0])), -1, "';'" },
};

int PascalliParser::parse_vardeclarationitem() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "vardeclarationitem");
  for (;;) {
    const auto& N = g_nodes_vardeclarationitem[s];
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
          this->rememberMismatch(N.termId, N.expected, "vardeclarationitem");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 6: mr = this->parse_variablessequence(); break;
          case 5: mr = this->parse_typespecification(); break;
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

static const ::buchar::ast::assembler::Instr g_code_vardeclaration_0[] = {
{
  ::buchar::ast::assembler::Op::Create,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "VarDeclarationBlockASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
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
static const ::buchar::ast::assembler::Instr g_code_vardeclaration_1[] = {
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
  "SequenceItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "ITEM",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Dup,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
static const ::buchar::ast::assembler::Instr g_code_vardeclaration_2[] = {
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
  "SequenceItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "ITEM",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RC,
  "",
  "NEXT",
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
static const ::buchar::ast::assembler::Instr g_code_vardeclaration_3[] = {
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
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "VARIABLES",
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
struct _Node_vardeclaration {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_vardeclaration g_nodes_vardeclaration[] = {
  { 1, 2008, 1, -1, g_code_vardeclaration_0, (int)(sizeof(g_code_vardeclaration_0)/sizeof(g_code_vardeclaration_0[0])), -1, "'var'" },
  { 2, 0, 2, -1, g_code_vardeclaration_1, (int)(sizeof(g_code_vardeclaration_1)/sizeof(g_code_vardeclaration_1[0])), 7, nullptr },
  { 2, 0, 2, 3, g_code_vardeclaration_2, (int)(sizeof(g_code_vardeclaration_2)/sizeof(g_code_vardeclaration_2[0])), 7, nullptr },
  { 0, 0, -1, -1, g_code_vardeclaration_3, (int)(sizeof(g_code_vardeclaration_3)/sizeof(g_code_vardeclaration_3[0])), -1, nullptr },
};

int PascalliParser::parse_vardeclaration() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "vardeclaration");
  for (;;) {
    const auto& N = g_nodes_vardeclaration[s];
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
          this->rememberMismatch(N.termId, N.expected, "vardeclaration");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 7: mr = this->parse_vardeclarationitem(); break;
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

struct _Node_declaration {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_declaration g_nodes_declaration[] = {
  { 2, 0, -1, 1, nullptr, 0, 4, nullptr },
  { 2, 0, -1, -1, nullptr, 0, 8, nullptr },
};

int PascalliParser::parse_declaration() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "declaration");
  for (;;) {
    const auto& N = g_nodes_declaration[s];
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
          this->rememberMismatch(N.termId, N.expected, "declaration");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 4: mr = this->parse_constdeclaration(); break;
          case 8: mr = this->parse_vardeclaration(); break;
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

static const ::buchar::ast::assembler::Instr g_code_sequence_0[] = {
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
  "SequenceItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "ITEM",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Push,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::Dup,
  ::buchar::ast::assembler::Reg::RA,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
static const ::buchar::ast::assembler::Instr g_code_sequence_1[] = {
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
  "SequenceItemASTNode",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RC,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "ITEM",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
},
{
  ::buchar::ast::assembler::Op::SetNode,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RC,
  "",
  "NEXT",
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
static const ::buchar::ast::assembler::Instr g_code_sequence_2[] = {
{
  ::buchar::ast::assembler::Op::Pop,
  ::buchar::ast::assembler::Reg::RB,
  ::buchar::ast::assembler::Reg::RA,
  "",
  "",
  { ::buchar::ast::assembler::ValueKind::Literal, "", true }
}
};
struct _Node_sequence {
 	uint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ 
	int termId; 
	int next; 
	int alt; 
	const ::buchar::ast::assembler::Instr* code; 
	int codeLen; 
	int calleeTag; /*-1 if none*/ 
	const char* expected; 
};
static const _Node_sequence g_nodes_sequence[] = {
  { 2, 0, 1, -1, g_code_sequence_0, (int)(sizeof(g_code_sequence_0)/sizeof(g_code_sequence_0[0])), 9, nullptr },
  { 2, 0, 1, 2, g_code_sequence_1, (int)(sizeof(g_code_sequence_1)/sizeof(g_code_sequence_1[0])), 9, nullptr },
  { 0, 0, -1, -1, g_code_sequence_2, (int)(sizeof(g_code_sequence_2)/sizeof(g_code_sequence_2[0])), -1, nullptr },
};

int PascalliParser::parse_sequence() {
  int s = 0;
  if (s < 0) return 1; // empty rule
  RuleScope _rs(this, "sequence");
  for (;;) {
    const auto& N = g_nodes_sequence[s];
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
          this->rememberMismatch(N.termId, N.expected, "sequence");
          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }
        }
      }
      case 2: { // Nonterminal
        int mr = 0;
        switch (N.calleeTag) {
          case 9: mr = this->parse_declaration(); break;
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
