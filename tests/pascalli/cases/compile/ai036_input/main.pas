// =============================================
// File: tests\pascalli\cases\compile\ai036_input\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var x: integer; s: string; c: char; a: array[1..2] of integer;
begin
// snippet-doc:begin example
read(x);
readln(x);
read(a[2], c);   (* any variable, element, field or p^; c is the next character, line end included *)
readln;          (* discards the rest of the line, as readln(x) does after x *)
readln(s);
s := InputLn
// snippet-doc:end example
end.
