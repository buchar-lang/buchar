// =============================================
// File: tests\pascalli\cases\compile\func_arg_named\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FuncArgNamed;
function GetAnswer: integer;
begin
  GetAnswer := 42
end;
procedure Use(f: function: integer);
begin
  writeln(f)
end;
begin
  Use(GetAnswer)
end.
