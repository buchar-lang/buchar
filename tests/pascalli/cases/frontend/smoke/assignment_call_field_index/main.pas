// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\assignment_call_field_index\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program AssignmentCallFieldIndex;
type
  Point = record
    value: integer;
  end;
var
  pointValue: Point;
  values: array[0..1] of integer;
function Identity(value: integer): integer;
begin
  Identity := value
end;
begin
  pointValue.value := Identity(1);
  values[0] := pointValue.value
end.

