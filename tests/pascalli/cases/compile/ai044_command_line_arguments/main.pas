// =============================================
// File: tests\pascalli\cases\compile\ai044_command_line_arguments\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var i: integer;
begin
// snippet-doc:begin example
for i := 1 to ParamCount do
  writeln(ParamStr(i))
// snippet-doc:end example
end.
