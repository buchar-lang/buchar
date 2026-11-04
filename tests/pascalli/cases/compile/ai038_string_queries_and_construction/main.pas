// =============================================
// File: tests\pascalli\cases\compile\ai038_string_queries_and_construction\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var n: integer; s: string; c: char;
begin
// snippet-doc:begin example
n := Length(s);
s := Concat('Hello', ', world');
s := 'Hello' + ', world';
c := s[1];
c := Chr(33);
s := s + c + c;
s := Copy('Hello, world', 1, 5);
n := Pos('world', 'Hello, world')
// snippet-doc:end example
end.
