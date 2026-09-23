// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\argument_builtins\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ArgumentBuiltins;
var i: integer;
begin
  writeln(ParamCount);
  writeln(ParamStr(1));
  for i := 1 to ParamCount do writeln(ParamStr(i))
end.

