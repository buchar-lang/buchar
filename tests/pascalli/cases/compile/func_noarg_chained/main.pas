// =============================================
// File: tests\pascalli\cases\compile\func_noarg_chained\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FuncNoArgChained;
var s: string;
function Inner: string;
begin
    Inner := "inner result"
end;
function Outer: string;
begin
    Outer := Inner
end;
begin
    s := Outer;
    writeln(s)
end.
