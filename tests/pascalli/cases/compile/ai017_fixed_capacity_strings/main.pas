// =============================================
// File: tests\pascalli\cases\compile\ai017_fixed_capacity_strings\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program FixedText;
var
  short: string[5];
  text: string;
begin
  short := 'hello';
  text := short;
  delete(short, 2, 2);
  insert('i', short, 2);
  writeln(text);
  writeln(short)
end.
(* Output:
hello
hilo
*)
