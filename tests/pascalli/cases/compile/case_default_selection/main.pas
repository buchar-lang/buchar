// =============================================
// File: tests\\pascalli\\cases\\compile\\case_default_selection\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CaseDefaultSelection;
var value: integer;
begin
  value := 2;
  case value of
    1: writeln(10);
    2: writeln(20);
  otherwise
    writeln(99)
  end
end.
