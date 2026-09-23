// =============================================
// File: tests\\pascalli\\cases\\compile\\grouped_typed_variables\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program GroupedTypedVariables;
var a, b, c: integer;
begin
  a := 1;
  b := 2;
  c := a + b;
  writeln(a);
  writeln(b);
  writeln(c)
end.

