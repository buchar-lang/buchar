// =============================================
// File: tests\pascalli\cases\compile\dereference_non_pointer_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-8: only a pointer can be dereferenced. A '^' after anything
// else was typed `error` with no diagnostic, so an assignment through it
// compiled and stored nothing, and a read reached lowering, which failed on the
// first or the second `writeln(n^)` depending on the mode. Each is now reported
// at its '^', read, assigned and passed to a `var` parameter, after a variable,
// a parameter, a constant, a field, an element, a pointer's pointee and a
// procedure, for integer, string and record operands. Each reports once: the
// `var` argument is not refused again, `n^^` reports its inner '^' only, and
// `zz^` reports only its unknown name. The pointer dereferences beside them are
// accepted.
program DereferenceNonPointerError;
type
  PInt = ^integer;
  PNode = ^TNode;
  TNode = record v: integer; next: PNode; end;
  TArr = array[1..2] of integer;
const
  K = 3;
var
  n: integer;
  s: string;
  r: TNode;
  c: PNode;
  a: TArr;
  p: PInt;

procedure Bump(var x: integer);
begin
  x := x + 1
end;

procedure Show(v: integer; var w: integer);
begin
  writeln(v^);
  w^ := v
end;

begin
  new(p);
  new(c);
  p^ := 1;
  c^.v := p^;
  n^ := 1;
  writeln(n^);
  writeln(n^);
  Bump(n^);
  writeln(K^);
  writeln(s^);
  r^.v := 2;
  r.v^ := 3;
  a[1]^ := 4;
  writeln(a[2]^);
  c^.v^ := 5;
  writeln(c^.v^);
  p^^ := 6;
  Bump(c^.v^);
  n^^ := 7;
  zz^ := 8;
  n := Bump^;
  Bump(p^);
  writeln(c^.v);
  dispose(c);
  dispose(p)
end.
