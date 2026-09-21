// =============================================
// File: tests\pascalli\cases\compile\mutual_recursion_no_forward\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program MutualRecursionNoForward;
(* Two functions calling each other in both directions, with no 'forward'
   declaration. No declaration order satisfies both. *)
function IsEven(n: integer): integer;
begin
  if n = 0 then IsEven := 1 else IsEven := IsOdd(n - 1)
end;
function IsOdd(n: integer): integer;
begin
  if n = 0 then IsOdd := 0 else IsOdd := IsEven(n - 1)
end;
begin
  writeln(IsEven(10));
  writeln(IsOdd(10));
  writeln(IsEven(7))
end.
