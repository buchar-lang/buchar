// =============================================
// File: tests\pascalli\cases\compile\subrange_for_initial_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/FOR-BOUND: a subrange control variable's initial value is checked
// at loop entry, as its final value is, so `for d := n down to 3` with n = 12
// stops before the first iteration.
program SubrangeForInitial;
var
  d: 0..9;
  n: integer;
begin
  n := 12;
  writeln('before');
  for d := n down to 3 do writeln(d)
end.
