// =============================================
// File: tests\pascalli\cases\compile\ai003_while_loop\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var n: integer;
begin
// snippet-doc:begin example
while n > 0 do
begin
  writeln(n);
  n := n - 1
end
// snippet-doc:end example
end.
