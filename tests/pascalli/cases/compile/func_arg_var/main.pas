// =============================================
// File: tests\pascalli\cases\compile\func_arg_var\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FuncArgVar;
function GetAnswer: integer;
begin
  GetAnswer := 42
end;
var f: function: integer;
procedure Use(vf: function: integer);
begin
  writeln(vf)
end;
begin
  f := GetAnswer;
  Use(f)
end.
