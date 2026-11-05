// =============================================
// File: tests\pascalli\cases\compile\subrange_for_control_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: a subrange control variable is checked. Since
// PASCALLI/FOR-BOUND the check is at loop entry, as Pascal states it, so
// `for d := 7 to n` stops on the final value 12 before the first iteration.
// It used to run the body with 10, 11 and 12. An empty loop is not checked.
program SubrangeForControl;
var
  d: 0..9;
  n: integer;
begin
  n := 12;
  for d := 12 to 3 do writeln('never');
  for d := 7 to n do writeln(d)
end.
