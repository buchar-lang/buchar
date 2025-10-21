// =============================================
// File: include/buchar/ast/ast_assembler_exec.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_AST_ASSEMBLER_EXEC_HPP
#define BUCHAR_AST_ASSEMBLER_EXEC_HPP

#include <functional>
#include <optional>
#include <string>
#include <cstddef>
#include "buchar/ast/ast_computer.hpp"
#include "buchar/ast/ast_assembler_ir.hpp"

namespace buchar::ast::assembler {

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

    // Optional static fallbacks if resolvers are absent/nullopt
    std::optional<std::string> staticDollar;
    std::optional<std::string> staticHash;
    std::optional<std::string> staticAt;
};

// Execute a contiguous IR table (best for generated code).
bool executeIR(const Instr* ops, std::size_t count,
             buchar::ast::ASTComputer& machine,
             const ExecOptions& opt = ExecOptions{},
             ExecError* err = nullptr);

// Execute a Program (vector) — convenient for dynamic CodeParser.
inline bool executeIR(const Program& prog,
                    buchar::ast::ASTComputer& machine,
                    const ExecOptions& opt = ExecOptions{},
                    ExecError* err = nullptr)
{
    return executeIR(prog.empty() ? nullptr : prog.data(), prog.size(), machine, opt, err);
}

} // namespace buchar::ast::assembler

#endif // BUCHAR_AST_ASSEMBLER_EXEC_HPP
