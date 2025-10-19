// =============================================
// File: include/buchar/ast/ast_assembler_compiler.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_AST_ASSEMBLER_COMPILER_HPP
#define BUCHAR_AST_ASSEMBLER_COMPILER_HPP

#include <string>
#include <vector>
#include <cstddef> 
#include <buchar/ast/ast_assembler_ir.hpp>

namespace buchar::ast::assembler {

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

} // namespace buchar::ast::assembler

#endif // BUCHAR_AST_ASSEMBLER_COMPILER_HPP
