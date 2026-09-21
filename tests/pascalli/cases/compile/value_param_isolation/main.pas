// =============================================
// File: tests\pascalli\cases\compile\value_param_isolation\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ValueParamIsolation;

procedure TryModify(n: integer);
begin
  n := n + 100
end;

var x: integer;
begin
  x := 5;
  TryModify(x);
  writeln(x)
end.
