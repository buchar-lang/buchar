// =============================================
// File: tests\pascalli\cases\compile\const_param_read\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ConstParamRead;

function Double(const n: integer): integer;
begin
  Double := n * 2
end;

begin
  writeln(Double(5));
  writeln(Double(21))
end.
