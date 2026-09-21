// =============================================
// File: tests\pascalli\cases\compile\command_line_arguments\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CommandLineArguments;
(* BUCLE/CMDLN-ARGS-1: ParamCount and ParamStr over the arguments in args.json.
   Argument 0 is the program's own path, which differs between an executable
   and an in-memory run, so only its non-emptiness is written. *)
var
  i: integer;
  total: integer;
  s: string;
begin
  writeln(ParamCount);
  writeln(ParamStr(1));
  writeln(ParamStr(2));
  writeln(Length(ParamStr(3)));
  writeln(ParamStr(4));
  writeln(ParamStr(5));
  writeln(Length(ParamStr(6)));
  writeln(ParamStr(7));
  writeln(Length(ParamStr(0)) > 0);
  writeln(Length(ParamStr(8)));
  s := ParamStr(1);
  writeln(s);
  total := 0;
  for i := 1 to ParamCount do
    total := total + Length(ParamStr(i));
  writeln(total)
end.
