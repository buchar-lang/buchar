// =============================================
// File: tests\pascalli\fmt\closers.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program Closers;
type
  TPair = record
    a: integer;
    b: integer;
    // Before the record's end.
  end;
var
  x: integer;
begin
  x := 0;
  if x = 0 then
    x := 1
  // Before else.
  else
    x := 2;
  repeat
    x := x + 1
    // Before until.
  until x > 3;
  case x of
    // Before the first item.
    1: x := 3;
    (* Before the second item. *)
    4: x := 5;
    // Before otherwise.
  otherwise
    x := 6
    // Before the case's end.
  end;
  while x > 0 do
  begin
    x := x - 1
    // Before the inner end.
  end;
  begin
    // In an empty block.
  end
  // Before the main end.
end.
// After the program.
