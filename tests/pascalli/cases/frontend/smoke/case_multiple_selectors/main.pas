// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\case_multiple_selectors\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CaseMultipleSelectors;
var value: integer;
begin
  case value of
    1, 3, 5: writeln(1);
    2, 4, 6: writeln(2);
  otherwise
    writeln(0)
  end
end.

