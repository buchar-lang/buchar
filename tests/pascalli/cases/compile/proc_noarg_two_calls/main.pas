// =============================================
// File: tests\pascalli\cases\compile\proc_noarg_two_calls\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ProcNoArgTwoCalls;
procedure Greet;
begin
    writeln("Greetings")
end;
begin
    Greet();
    Greet()
end.
