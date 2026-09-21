// =============================================
// File: tests\pascalli\cases\compile\subrange_compare\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program SubrangeCompare;
type
  Range = 1..10;
var
  x: Range;
begin
  x := 5;
  if x < 8 then
    writeln(1)
  else
    writeln(0);
  if x = 5 then
    writeln(1)
  else
    writeln(0);
  if x > 6 then
    writeln(1)
  else
    writeln(0)
end.
