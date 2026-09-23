// =============================================
// File: tests\\pascalli\\cases\\frontend\\smoke\\procedure_value_type\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ProcedureValueType;
type Action = procedure;
procedure ShowStatus;
begin
  writeln(1)
end;
var selected: Action;
begin
  selected := ShowStatus;
  selected()
end.

