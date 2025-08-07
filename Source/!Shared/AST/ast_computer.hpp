// ast_computer.hpp
#ifndef AST_COMPUTER_HPP
#define AST_COMPUTER_HPP

#include "ast_node_factory.hpp"
#include "ast_kernel.hpp"

#include <memory>
#include <vector>
#include <string>

/// Which of the three registers
enum class Register { RA, RB, RC };

/// Holds the 3 registers and the stack of AST nodes,
/// and exposes the primitive operations.
class ASTComputer {
public:
    ASTComputer();

    /// CREATE: make a new node of given type into reg
    void create(Register reg, const std::string& nodeType);

    /// PUSH: move the node from reg onto the stack
    void push(Register reg);

    /// POP: pop top of stack back into reg
    void pop(Register reg);

    /// SETx: set a field on the node in reg.
    ///   If `value` parses as a double, calls setField(name, double),
    ///   otherwise calls setField(name, std::string).
    void setField(Register reg, const std::string& field, const std::string& value);

    /// SETLINKx: set a field on the node in reg from another register.
    void setField(Register dest, const std::string& field, Register src);

    /// Move the node from `src` into the field `field` of the node in `dest`.
    /// After this, `src` is empty and the parent owns the child.
    void setNode(Register dest, const std::string& field, Register src);    
    
    /// For inspection / testing
    BaseASTNode* getRegister(Register reg) const;

private:
    std::vector<std::unique_ptr<BaseASTNode>> stack_;
    std::unique_ptr<BaseASTNode> ra_, rb_, rc_;

    /// Helper to map Register → member
    std::unique_ptr<BaseASTNode>& regRef(Register reg);
};

#endif // AST_COMPUTER_HPP