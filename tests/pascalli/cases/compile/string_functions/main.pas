// =============================================
// File: tests\pascalli\cases\compile\string_functions\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StringFunctions;
var
  s: string;
  n: integer;
begin
  s := "Hello";
  n := Length(s);
  writeln(n);

  s := Concat("Hello", ", world");
  writeln(s);

  s := Copy("Hello, world", 1, 5);
  writeln(s);

  s := Copy("Hello, world", 8, 5);
  writeln(s);

  n := Pos("world", "Hello, world");
  writeln(n);

  n := Pos("xyz", "Hello, world");
  writeln(n)
end.
