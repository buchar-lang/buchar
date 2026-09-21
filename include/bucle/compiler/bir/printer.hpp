// =============================================
// File: include\bucle\bir\printer.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_PRINTER_HPP
#define BUCLE_BIR_PRINTER_HPP

#include <iosfwd>

namespace bucle { namespace bir { struct Module; } }

namespace bucle::bir {

void print(const Module& M, std::ostream& os);

} // namespace bucle::bir

#endif // BUCLE_BIR_PRINTER_HPP
