// =============================================
// File: tests\pascalli\cases\compile\ai011_parameter_modes\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
// snippet-doc:begin example
procedure Update(value: integer; const limit: integer;
                 var target: integer; out result: integer);
begin
  target := value;
  result := limit
end;
// snippet-doc:end example
begin
end.
