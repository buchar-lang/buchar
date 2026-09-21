// =============================================
// File: tests\pascalli\cases\compile\record_param\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RecordParam;
type
  Counter = record
    n: integer;
  end;
var
  c: Counter;

procedure increment(var r: Counter);
begin
  r.n := r.n + 1
end;

procedure show(val: integer);
begin
  writeln(val)
end;

begin
  c.n := 10;
  show(c.n);
  increment(c);
  show(c.n);
  increment(c);
  increment(c);
  show(c.n)
end.
