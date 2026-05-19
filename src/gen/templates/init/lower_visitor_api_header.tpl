#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

namespace bucle::langs::{{LANG}}::lowering {

// Pure-virtual visitor interface for {{LANG}} AST nodes.
// Add a typed visit() overload for each AST node type the lowering visitor handles.
struct I{{LANG_CLASS}}Visitor : ::bucle::ast::IAstVisitor {
};

} // namespace bucle::langs::{{LANG}}::lowering
