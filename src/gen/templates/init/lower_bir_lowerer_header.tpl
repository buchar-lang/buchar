#include <bucle/langs/{{LANG}}/lowering/default_visitor.hpp>
#include <bucle/langs/{{LANG}}/lowering/context.hpp>

namespace bucle::langs::{{LANG}}::lowering {

// AST-to-BIR lowering visitor.  Override visit() for each AST node type
// that must produce BIR output; default no-ops are inherited from
// Default{{LANG_CLASS}}Visitor.
class BirLowererVisitor final : public Default{{LANG_CLASS}}Visitor {
public:
  explicit BirLowererVisitor(Context& c) : C(c) {}

private:
  Context& C;
};

} // namespace bucle::langs::{{LANG}}::lowering
