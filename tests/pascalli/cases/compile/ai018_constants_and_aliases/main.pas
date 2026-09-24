// =============================================
// File: tests\pascalli\cases\compile\ai018_constants_and_aliases\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
// snippet-doc:begin example
const Base = 41; Answer = Base + 1; Greeting = 'hello';
type Count = integer;
var n: Count;
begin
  n := Answer;
  writeln(n)
end.
(* Output:
42
*)
// snippet-doc:end example
