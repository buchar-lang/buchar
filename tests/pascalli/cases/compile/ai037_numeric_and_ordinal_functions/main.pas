// =============================================
// File: tests\pascalli\cases\compile\ai037_numeric_and_ordinal_functions\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
type GuideEnum = (One, Two);
var i: integer; r: real; e: GuideEnum; c: char;
begin
// snippet-doc:begin example
i := Abs(-5); r := Abs(-3.5); i := Sqr(4);
i := Trunc(3.7); i := Round(3.7); r := Sqrt(9.0);
e := Pred(e); e := Succ(e); i := Ord(e); c := Chr(65)
// snippet-doc:end example
end.
