// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\bir_lowerer.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_BIR_LOWERER_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_BIR_LOWERER_HPP

#include <bucle/langs/bubas/lowering/default_visitor.hpp>
#include <bucle/langs/bubas/lowering/context.hpp>

namespace bucle::langs::bubas::lowering {

// AST-to-BIR lowering visitor.  Override visit() for each AST node type
// that must produce BIR output; default no-ops are inherited from
// DefaultBubasVisitor.
class BirLowererVisitor final : public DefaultBubasVisitor {
public:
  explicit BirLowererVisitor(Context& c) : C(c) {}

private:
  Context& C;
};

} // namespace bucle::langs::bubas::lowering
#endif // BUCLE_LANGS_BUBAS_LOWERING_BIR_LOWERER_HPP
