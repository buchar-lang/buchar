// =============================================
// File: tests\pascalli\cases\compile\type_alias\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program TypeAlias;
type
  MyInt = integer;
  MyReal = real;
  Count = MyInt;
var
  n: MyInt;
  x: MyReal;
  k: Count;
begin
  n := 42;
  x := 3.14;
  k := 7;
  writeln(n);
  writeln(x);
  writeln(k);
  writeln(n + k)
end.
