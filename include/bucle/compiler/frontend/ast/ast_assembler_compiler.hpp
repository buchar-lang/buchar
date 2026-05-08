// =============================================
// File: include\bucle\ast\ast_assembler_compiler.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering
 
#ifndef BUCLE_AST_ASSEMBLER_COMPILER_HPP
#define BUCLE_AST_ASSEMBLER_COMPILER_HPP

#include <string>
#include <vector>
#include <cstddef> 
#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>

namespace bucle::ast::assembler {

struct CompileOptions {
    bool allowHashComments = false;     // if true, lines starting with '#' are ignored (not to confuse with placeholder)
    bool allowCppComments  = true;      // if true, '//' comments until newline are ignored
};

struct CompileError {
    std::string message;
    int line   = 1; // 1-based, relative to the code block payload
    int column = 1; // 1-based
};

// Compile one assembler script (block text) into a Program.
// Returns true on success; false and fills 'err' on failure.
bool compileScript(const std::string& script,
                    Program& out,
                    const CompileOptions& opt = {},
                    CompileError* err = nullptr);

} // namespace bucle::ast::assembler

#endif // BUCLE_AST_ASSEMBLER_COMPILER_HPP
