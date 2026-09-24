// =============================================
// File: tests\pascalli\cases\compile\ai014_function_value\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
// snippet-doc:begin declarations
function GetAnswer: integer;
begin
  GetAnswer := 42
end;
var f: function: integer;
// snippet-doc:end declarations
begin
// snippet-doc:begin statements
f := GetAnswer;
writeln(f)
// snippet-doc:end statements
end.
