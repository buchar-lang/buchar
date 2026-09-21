// =============================================
// File: tests\pascalli\cases\compile\func_noarg_returns_integer\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FuncNoArgReturnsInteger;
var n: integer;
function GetAnswer: integer;
begin
    GetAnswer := 42
end;
begin
    n := GetAnswer;
    writeln(n)
end.
