// =============================================
// File: tests\pascalli\cases\compile\for_bound_evaluated_once\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/FOR-BOUND: the initial and final values are evaluated once, in
// that order, before the control variable is assigned. A body that changes
// what the bound reads does not change the count, a bound with a side effect
// runs it once, and a bound that names the control variable reads its value
// from before the loop. Each loop used to re-evaluate its bound per iteration.
program ForBoundEvaluatedOnce;
var
  i, n, k: integer;

function Bound: integer;
begin
  k := k + 1;
  Bound := 3
end;

begin
  n := 10;
  for i := 1 to n do n := n - 1;
  writeln(i, ' ', n);
  n := 1;
  for i := 10 down to n do n := n + 1;
  writeln(i, ' ', n);
  k := 0;
  for i := 1 to Bound do write(i);
  writeln(' ', k);
  i := 2;
  for i := 5 to i + 1 do writeln('never');
  writeln(i)
end.
