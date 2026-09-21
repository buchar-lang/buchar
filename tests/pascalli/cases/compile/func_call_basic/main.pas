// =============================================
// File: tests\pascalli\cases\compile\func_call_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FuncCallBasic;
var r: integer;
function Add(a: integer; b: integer): integer;
begin
  Add := a + b
end;
begin
  r := Add(3, 4);
  writeln(r)
end.
