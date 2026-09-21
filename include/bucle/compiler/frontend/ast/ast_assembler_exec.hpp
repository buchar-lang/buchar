// =============================================
// File: include\bucle\ast\ast_assembler_exec.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_AST_ASSEMBLER_EXEC_HPP
#define BUCLE_AST_ASSEMBLER_EXEC_HPP

#include <functional>
#include <optional>
#include <string>
#include <cstddef>
#include <bucle/compiler/frontend/ast/ast_computer.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>   

namespace bucle::ast::assembler {

struct ExecError {
    enum class Kind {
        None,
        MissingPlaceholder,
        BadOperand,
        Internal
    } kind = Kind::None;

    std::string message;
};

struct ExecOptions {
    // Placeholder resolvers (like dynamic CodeParser):
    //   $ → identifier
    //   # → literal
    std::function<std::optional<std::string>()> dollarResolver; // identifier
    std::function<std::optional<std::string>()> hashResolver;   // number
    std::function<std::optional<std::string>()> atResolver;     // string
    std::function<std::optional<std::string>()> ampResolver;    // character literal

    // Optional static fallbacks if resolvers are absent/nullopt
    std::optional<std::string> staticDollar;
    std::optional<std::string> staticHash;
    std::optional<std::string> staticAt;
    std::optional<std::string> staticAmp;
};

// Execute a contiguous IR table (best for generated code).
bool executeIR(const Instr* ops, std::size_t count,
             bucle::ast::ASTComputer& machine,
             const ExecOptions& opt = ExecOptions{},
             ExecError* err = nullptr);

// Execute a Program (vector) — convenient for dynamic CodeParser.
inline bool executeIR(const Program& prog,
                    bucle::ast::ASTComputer& machine,
                    const ExecOptions& opt = ExecOptions{},
                    ExecError* err = nullptr)
{
    return executeIR(prog.empty() ? nullptr : prog.data(), prog.size(), machine, opt, err);
}

} // namespace bucle::ast::assembler

#endif // BUCLE_AST_ASSEMBLER_EXEC_HPP
