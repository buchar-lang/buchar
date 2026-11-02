// =============================================
// File: include/bucle/fmt/fmt_package.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_FMT_PACKAGE_HPP
#define BUCLE_FMT_PACKAGE_HPP

#include <string>
#include <unordered_map>
#include <vector>

#include <bucle/fmt/fmt_opcode.hpp>
#include <bucle/fmt/fmt_options.hpp>

namespace bucle::fmt {

// Per-node formatting hook: a sequence of print instructions for one AST node type.
struct FmtNodeHook {
    std::string                  node_type;
    std::string                  terminator;
    // A variant only: the one AST node type it formats. Any other node handed
    // to the variant prints through its own hook. Empty: every node type.
    std::string                  applies_to;
    std::vector<FmtInstruction>  instructions;
};

// The complete formatter description for one language, loaded from <lang>_fmt.json.
struct FmtPackage {
    std::string language;
    std::string cppNamespace;
    std::string generatedOutRoot;
    std::string operatorField = "oper";
    std::string stringDelimiter = "'";
    std::string alternateStringDelimiter;
    // Delimiter for a character literal, when the language spells one. Empty
    // means the language has no character literal, and `emit_char` is then a
    // package defect rather than a silent no-op (the validator says so).
    std::string charDelimiter;
    std::string stringEscape = "none";
    bool        preserveIdentifierCase = false;
    int         contractVersion = 1;

    // AST node type name → hook.
    std::unordered_map<std::string, FmtNodeHook> hooks;

    // Named context-specific hooks used when one AST type has multiple source roles.
    std::unordered_map<std::string, FmtNodeHook> variants;

    // Operator string → precedence rank; higher = tighter binding.
    // Used by VisitChildExpr to decide whether to wrap sub-expressions in parens.
    std::unordered_map<std::string, int> operatorPrecedence;

    // AST node type → precedence rank for operators whose spelling is shared
    // across different fixities (for example unary and binary minus).
    std::unordered_map<std::string, int> nodePrecedenceOverrides;

    // Operator string → "left", "right", or "none"; an operator not listed
    // groups left. Decides whether an operand of equal rank needs parens.
    std::unordered_map<std::string, std::string> operatorAssociativity;

    // Compiled-in style defaults; read from manifest fmt.defaults at gen time.
    FmtOptions defaults;
};

// Load a FmtPackage from a JSON file.
// Returns false and fills *err on failure.
bool loadFmtPackageFromFile(const std::string& path,
                             FmtPackage& out,
                             std::string* err = nullptr);

} // namespace bucle::fmt

#endif // BUCLE_FMT_PACKAGE_HPP
