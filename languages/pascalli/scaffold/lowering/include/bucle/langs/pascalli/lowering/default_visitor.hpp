// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\default_visitor.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_LOWERING_DEFAULT_VISITOR_HPP
#define BUCLE_LANGS_PASCALLI_LOWERING_DEFAULT_VISITOR_HPP

#include <bucle/langs/pascalli/lowering/visitor_api.hpp>

namespace bucle::langs::pascalli::lowering {

// Default no-op implementations of every visit() overload in IPascalliVisitor.
// BirLowererVisitor inherits from this and overrides only the nodes it lowers.
class DefaultPascalliVisitor : public IPascalliVisitor {
};

} // namespace bucle::langs::pascalli::lowering
#endif // BUCLE_LANGS_PASCALLI_LOWERING_DEFAULT_VISITOR_HPP
