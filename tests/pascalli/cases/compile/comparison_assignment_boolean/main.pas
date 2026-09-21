// =============================================
// File: tests\pascalli\cases\compile\comparison_assignment_boolean\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ComparisonAssignmentBoolean;
var
  ok: boolean;
begin
  ok := 10 > 3;
  writeln(ok);
  ok := 2 = 5;
  writeln(ok)
end.
