// ast_assembler_engine
#ifndef AST_ASSEMBLER_ENGINE_HPP
#define AST_ASSEMBLER_ENGINE_HPP

#include "ast_computer.hpp"
#include <string>

/// Parses a semicolon-delimited script of CREATE/PUSH/POP/SETx
/// and dispatches each onto an injected ASTComputer.
class ASTAssemblerEngine {
public:
    explicit ASTAssemblerEngine(ASTComputer& computer);

    /// Run a full script: statements separated by ';'
    void run(const std::string& script);

private:
    ASTComputer& comp_;

    /// Execute a single instruction, e.g. "CREATE RA, NumberASTNode"
    void executeInstruction(const std::string& instr);

    /// Helper to trim whitespace from both ends of a string
    static void trim(std::string& s);
};

#endif // AST_ASSEMBLER_ENGINE_HPP
