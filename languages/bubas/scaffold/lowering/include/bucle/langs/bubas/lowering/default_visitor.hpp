// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\default_visitor.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_DEFAULT_VISITOR_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_DEFAULT_VISITOR_HPP

#include <bucle/langs/bubas/lowering/visitor_api.hpp>

namespace bucle::langs::bubas::lowering {

// Default no-op implementations of every visit() overload in IBubasVisitor.
// BirLowererVisitor inherits from this and overrides only the nodes it lowers.
class DefaultBubasVisitor : public IBubasVisitor {
};

} // namespace bucle::langs::bubas::lowering
#endif // BUCLE_LANGS_BUBAS_LOWERING_DEFAULT_VISITOR_HPP
