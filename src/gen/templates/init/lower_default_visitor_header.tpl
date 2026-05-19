#include <bucle/langs/{{LANG}}/lowering/visitor_api.hpp>

namespace bucle::langs::{{LANG}}::lowering {

// Default no-op implementations of every visit() overload in I{{LANG_CLASS}}Visitor.
// BirLowererVisitor inherits from this and overrides only the nodes it lowers.
class Default{{LANG_CLASS}}Visitor : public I{{LANG_CLASS}}Visitor {
};

} // namespace bucle::langs::{{LANG}}::lowering
