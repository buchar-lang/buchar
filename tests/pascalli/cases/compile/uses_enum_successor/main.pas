// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_enum_successor\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program UsesEnumSuccessor;
uses weather;
begin
  writeln(Ord(today));
  writeln(Ord(Tomorrow(today)));
  writeln(Tomorrow(today) = Rainy)
end.

