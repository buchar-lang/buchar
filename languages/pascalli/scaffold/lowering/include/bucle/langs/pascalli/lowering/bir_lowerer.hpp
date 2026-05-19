// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\bir_lowerer.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_LOWERING_BIR_LOWERER_HPP
#define BUCLE_LANGS_PASCALLI_LOWERING_BIR_LOWERER_HPP

#include <bucle/langs/pascalli/lowering/default_visitor.hpp>
#include <bucle/langs/pascalli/lowering/context.hpp>

namespace bucle::langs::pascalli::lowering {

// AST-to-BIR lowering visitor.  Override visit() for each AST node type
// that must produce BIR output; default no-ops are inherited from
// DefaultPascalliVisitor.
class BirLowererVisitor final : public DefaultPascalliVisitor {
public:
  explicit BirLowererVisitor(Context& c) : C(c) {}

private:
  Context& C;
};

} // namespace bucle::langs::pascalli::lowering
#endif // BUCLE_LANGS_PASCALLI_LOWERING_BIR_LOWERER_HPP
