// =============================================
// File: tests\pascalli\cases\compile\typed_scalar_assignments\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program TypedScalarAssignments;
var
  r: real;
  s: string;
  b: boolean;
begin
  r := 3.5;
  s := 'Hello';
  b := true;
  writeln(r);
  writeln(s);
  writeln(b)
end.
