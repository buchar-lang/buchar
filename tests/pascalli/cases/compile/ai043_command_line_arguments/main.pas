// =============================================
// File: tests\pascalli\cases\compile\ai043_command_line_arguments\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
begin
// snippet-doc:begin example
(* started as:  program.exe alpha "two words" *)
writeln(ParamCount);            (* 2 *)
writeln(ParamStr(1));           (* alpha *)
writeln(ParamStr(2));           (* two words *)
writeln(Length(ParamStr(3)))    (* 0 *)
// snippet-doc:end example
end.
