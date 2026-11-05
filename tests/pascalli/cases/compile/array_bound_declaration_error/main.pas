// =============================================
// File: tests\pascalli\cases\compile\array_bound_declaration_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: an empty range and a real bound are refused. A real
// bound used to be truncated to an integer.
program ArrayBoundDeclaration;
var
  a: array[5..1] of integer;
  b: array[1.5..3] of integer;
begin
  writeln(1)
end.
