// =============================================
// File: include\bucle\bir\printer.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_PRINTER_HPP
#define BUCLE_BIR_PRINTER_HPP

#include <iosfwd>

namespace bucle { namespace bir { struct Module; } }

namespace bucle::bir {

void print(const Module& M, std::ostream& os);

} // namespace bucle::bir

#endif // BUCLE_BIR_PRINTER_HPP
