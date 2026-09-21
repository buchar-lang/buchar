// =============================================
// File: tests\pascalli\fmt\var_decl.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program VarTest;

var
  x: integer;
  y, z: real;
  s: string;

begin
  x := 42;
  y := 3.14;
  z := y * 2.0;
  s := 'test';
  writeln(x, y, z, s)
end.
