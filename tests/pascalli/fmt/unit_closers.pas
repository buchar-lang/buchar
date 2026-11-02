// =============================================
// File: tests\pascalli\fmt\unit_closers.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit UnitClosers;

// Before interface.
interface

procedure Show(a: integer);

// Before implementation.
implementation

procedure Show(a: integer);
begin
  writeln(a)
  // Before the procedure's end.
end;

// Before initialization.
initialization
begin
  Show(1)
end
// Before finalization.
finalization
begin
  Show(2)
end
// Before the unit's end.
end.
