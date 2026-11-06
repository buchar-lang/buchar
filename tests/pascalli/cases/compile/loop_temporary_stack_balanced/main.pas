// =============================================
// File: tests\pascalli\cases\compile\loop_temporary_stack_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCLE/LOWER-4 (DG-LOWER-4-A): a temporary created inside a loop body reuses
// one slot of the function's frame. Before, each was allocated where it stood,
// so every iteration took new stack: three million iterations of a hidden
// result destination (`p := Pair`, `Pair[2]`) or of the slot behind a
// short-circuit `and` ran the stack out. A string result reuses its slot too,
// and every iteration releases what it took.
program LoopTemporaryStackBalanced;
type
  TPair = array[1..2] of integer;
  TWords = array[1..2] of string;
var
  i, t, n: integer;
  p: TPair;
  w: TWords;

function Pair: TPair;
begin
  Pair[1] := 4;
  Pair[2] := 9;
end;

function Words: TWords;
begin
  Words[1] := Concat('ab', 'c');
  Words[2] := Concat('de', 'fg');
end;

procedure Count;
var k, s: integer;
begin
  s := 0;
  for k := 1 to 3000000 do
    if (k > 2) and (k < 9) then s := s + 1;
  writeln(s);
end;

begin
  t := 0;
  for i := 1 to 3000000 do
  begin
    p := Pair;
    t := t + p[1] + Pair[2];
  end;
  writeln(t);
  Count;
  n := 0;
  for i := 1 to 1000 do
  begin
    w := Words;
    n := n + Length(w[2]) + Length(Words[1]);
  end;
  writeln(n, ' ', w[1], w[2]);
end.
