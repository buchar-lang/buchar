// =============================================
// File: tests\pascalli\cases\compile\ptr_string_array_new_dispose_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/ARC-FIX-1: `new` of a pointer to an array of strings starts every
// element null and `dispose` releases each one. An element never assigned
// prints empty and releases nothing; a two-dimensional pointee is walked
// whole.
program PtrStringArrayNewDisposeBalanced;
type
  TNames = array[1..3] of string;
  TGrid = array[1..2] of array[1..2] of string;
var
  p: ^TNames;
  g: ^TGrid;
  i: integer;
begin
  new(p);
  p^[1] := 'one';
  p^[3] := 'three';
  p^[1] := p^[1] + '!';
  for i := 1 to 3 do
    writeln(i, ':', p^[i]);
  dispose(p);

  new(g);
  g^[2][1] := 'b';
  g^[1][2] := g^[2][1] + 'a';
  writeln(g^[1][2], ' ', g^[2][1], ' [', g^[1][1], ']');
  dispose(g)
end.
