// =============================================
// File: include\bucle\sem\printer.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_PRINTER_HPP
#define BUCLE_SEM_PRINTER_HPP

#include <iosfwd>

namespace bucle { namespace ast { class BaseASTNode; } }
namespace bucle::sem { struct Context; }

namespace bucle::sem {

void print(const Context& sem,
           const ::bucle::ast::BaseASTNode& root,
           std::ostream& os);

} // namespace bucle::sem

#endif // BUCLE_SEM_PRINTER_HPP
