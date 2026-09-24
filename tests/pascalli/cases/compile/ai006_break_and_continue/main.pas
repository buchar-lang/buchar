// =============================================
// File: tests\pascalli\cases\compile\ai006_break_and_continue\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var i: integer;
begin
// snippet-doc:begin example
while i < 10 do
begin
  i := i + 1;
  if i = 3 then continue;
  if i = 6 then break;
  writeln(i)
end
// snippet-doc:end example
end.
