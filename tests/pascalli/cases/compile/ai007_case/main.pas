// =============================================
// File: tests\pascalli\cases\compile\ai007_case\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var x: integer;
begin
// snippet-doc:begin example
case x of
  1: writeln(1);
  2: writeln(2);
otherwise
  writeln(0)
end
// snippet-doc:end example
end.
