// =============================================
// File: tests\pascalli\cases\compile\function_result_dereference_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-9: a '^' after a function's name, or after a variable or
// parameter of a parameterless function type, dereferences the call's result.
// Semantics typed the dereference from the function itself, so `writeln(GetP^)`
// reached lowering with no writer for its argument, and `writeln(f^)` too. Each
// is read, assigned and passed to a `var` parameter here, for integer, string
// and record pointees and through `^^`; inside its own body the name is the
// result variable, and inside a routine nested in it a call. Every call runs
// once, left to right.
program FunctionResultDereferenceBalanced;
type
  PInt = ^integer;
  PPInt = ^PInt;
  PStr = ^string;
  TNode = record v: integer; name: string; end;
  PNode = ^TNode;
  TGet = function: PInt;
  TGetS = function: PStr;
var
  stored: integer;
  slot: PInt;
  text: string;
  node: TNode;
  f: TGet;
  fs: TGetS;
  i: PInt;

function GetP: PInt;
begin
  GetP := @stored;
  GetP^ := GetP^ + 100
end;

function GetPP: PPInt;
begin
  slot := @stored;
  GetPP := @slot
end;

function GetS: PStr;
begin
  GetS := @text
end;

function GetN: PNode;
begin
  GetN := @node
end;

function Cell(v: integer): PInt;
begin
  Cell := @stored;
  Cell^ := Cell^ + v
end;

procedure Bump(var x: integer);
begin
  x := x + 1
end;

procedure Show(g: TGet; h: TGetS);
begin
  writeln(g^, ' ', h^)
end;

function Twice: integer;
  function Inner: integer;
  begin
    Inner := GetP^
  end;
begin
  Twice := Inner * 2
end;

begin
  stored := 1;
  text := 'abc';
  writeln(GetP^);
  Bump(GetP^);
  writeln(stored);
  writeln(GetPP^^);
  GetPP^^ := 5;
  writeln(stored);
  GetN^.v := 9;
  GetN^.name := 'node';
  writeln(GetN^.v, ' ', GetN^.name);
  f := GetP;
  fs := GetS;
  f^ := 3;
  writeln(stored, ' ', f^);
  fs^ := fs^ + 'def';
  writeln(fs^, ' ', length(GetS^));
  Show(f, fs);
  i := Cell(10);
  writeln(i^);
  writeln(Twice)
end.
