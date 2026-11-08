// =============================================
// File: tests\pascalli\cases\compile\address_of_parameter\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-3: a parameter is a variable, so '@' takes its address.
// A value parameter's address reaches the routine's own copy; a 'var'
// parameter's address reaches the caller's variable.
program AddressOfParameter;
type
  PInt = ^integer;
var
  i: integer;

procedure ByValue(v: integer);
var
  q: PInt;
begin
  q := @v;
  q^ := q^ + 10;
  writeln(v)
end;

procedure ByReference(var v: integer);
var
  q: PInt;
begin
  q := @v;
  q^ := q^ + 1
end;

begin
  i := 1;
  ByValue(i);
  writeln(i);
  ByReference(i);
  writeln(i)
end.
