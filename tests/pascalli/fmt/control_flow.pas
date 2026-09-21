// =============================================
// File: tests\pascalli\fmt\control_flow.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ControlFlow;

var
  i: integer;
  x: real;

begin
  i := 0;
  while i < 10 do
  begin
    if i mod 2 = 0 then
      writeln('even: ', i)
    else
      writeln('odd: ', i);
    i := i + 1
  end;
  for i := 1 to 5 do
    writeln('for: ', i);
  i := 3;
  repeat
    writeln('repeat: ', i);
    i := i - 1
  until i = 0
end.
