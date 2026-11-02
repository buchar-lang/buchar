// =============================================
// File: include\bucle\ast\ast_assembler_ir.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_AST_ASSEMBLER_IR_HPP
#define BUCLE_AST_ASSEMBLER_IR_HPP

#include <string>
#include <vector>

namespace bucle::ast::assembler {

// Destination / source register
enum class Reg { RA, RB, RC, RD };

// Value kind for SET arguments and token ops
enum class ValueKind {
    PlaceholderDollar, // '$' identifier
    PlaceholderHash,   // '#' nmumber
    PlaceholderAt,     // '@' string
    PlaceholderAmp,    // '&' character literal
    Literal          // explicit text (already dequoted if it came from quotes)
};

// A value used in SET, and as mode carrier for token ops (via adopt flag).
struct Value {
    ValueKind   kind{ValueKind::Literal};
    std::string text;     // used when kind == Literal
    bool        adopt{true}; // used by PUSHTOKEN/POPTOKEN; true = ADOPT, false = COPY
};

// Operation opcodes (normalized)
enum class Op {
    Create,             // CREATE <Reg>, <NodeType>
    Push,               // PUSH <Reg>
    Pop,                // POP  <Reg>
    Set,                // SET<Reg> <Field>, <Value>
    SetNode,            // SETNODE<Reg> <Field>, <Reg>
    PushToken,          // PUSHTOKEN [ADOPT|COPY]
    PopToken,           // POPTOKEN<Reg> [ADOPT|COPY]
    EndToken,           // ENDTOKEN<Reg>
    Dup,                // DUP
    Swap,               // SWAP
    Over,               // OVER
    Log,                // LOG <Message>
    LogIndentUp,        // LOGINDENT UP
    LogIndentDown,      // LOGINDENT DOWN
    LogIndentSet,       // LOGINDENT SET <level>
    LogStack,           // LOGSTACK
    LogReg,             // LOGREG <Reg>
    LogRegAll           // LOGREGALL
};

// One IR instruction. Only some fields are used per-op.
struct Instr {
    Op          op{};

    // Common slots
    Reg         dst{Reg::RA};       // target reg for CREATE/PUSH/POP/POPTOKEN/ENDTOKEN; also destination for SET/SETNODE
    Reg         src{Reg::RA};       // source reg for SETNODE

    std::string nodeType;           // CREATE
    std::string field;              // SET / SETNODE
    Value       value;              // SET value; or ADOPT/COPY flag carrier for token ops
    int         ivalue{0};          // LOGINDENT SET <level> and similar immediate integer values
};

using Program = std::vector<Instr>;

} // namespace bucle::ast::assembler

#endif // BUCLE_AST_ASSEMBLER_IR_HPP
