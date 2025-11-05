// =============================================
// File: src\bir\printer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/bir/printer.hpp>
#include <bucle/bir/module.hpp>
#include <iostream>

namespace bucle::bir {

void print(const Module& M, std::ostream& os) {
  os << "module " << M.name << " {\n";
  for (auto& f : M.funcs) {
    os << "  func " << f.name << " {\n";
    for (auto& bb : f.blocks) {
      os << "    " << bb.name << ":\n";
      for (auto& I : bb.insts) {
        os << "      ";
        if (I.hasResult) os << "%" << I.id << " = ";
        os << (int)I.op << "(";
        for (size_t i=0;i<I.ops.size();++i){ if(i) os<<", "; os << "%" << I.ops[i]; }
        os << ")\n";
      }
    }
    os << "  }\n";
  }
  os << "}\n";
}

} // namespace bucle::bir