// =============================================
// File: tests\pascalli\cases\compile\address_of_non_variable_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-3: '@' takes the address of a variable and of nothing
// else. Semantics typed '@Name' as a pointer to the symbol's declared type
// whatever the symbol was, so a comparison or an argument reached lowering,
// which failed BIR or LLVM verification, and 'p := @K' compiled and crashed.
// Each operand below is refused at its name, saying what it is: a function
// with and without parameters, a procedure, a constant, an enumeration value
// and a type name, each in an assignment, a comparison and an argument; then a
// routine variable, a constant of an enumeration type, a label, and a
// function's name in its own body. A name bound to nothing is reported once,
// as unknown, where an assignment used to refuse its pointer a second time.
program AddressOfNonVariableError;
label done;
type
  PInt = ^integer;
  Color = (red, green);
  PColor = ^Color;
  TCount = integer;
const
  K = 3;
  C = green;
var
  i: integer;
  p: PInt;
  pc: PColor;
  f: function(v: integer): integer;

function Half(v: integer): integer;
begin
  Half := v div 2
end;

function Seven: integer;
begin
  Seven := 7
end;

function Twice(v: integer): integer;
begin
  Twice := v * 2;
  p := @Twice
end;

procedure Show(v: integer);
begin
  writeln(v)
end;

procedure Take(q: PInt);
begin
  writeln(q <> nil)
end;

begin
  p := @Half;
  writeln(@Half <> nil);
  Take(@Half);
  p := @Seven;
  writeln(@Seven <> nil);
  Take(@Seven);
  p := @Show;
  writeln(@Show <> nil);
  Take(@Show);
  p := @K;
  writeln(@K <> nil);
  Take(@K);
  pc := @red;
  writeln(@red <> nil);
  Take(@red);
  p := @TCount;
  writeln(@TCount <> nil);
  Take(@TCount);
  f := @Half;
  pc := @C;
  p := @done;
  p := @nosuch;
  writeln(@nosuch <> nil);
  Take(@nosuch);
  p := @abs;
  i := Twice(1);
done:
  writeln(i)
end.
