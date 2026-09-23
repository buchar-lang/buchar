// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_overflow_preserves_output\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringOverflowPreservesOutput;
var
  destination: string[3];
  source: string;
begin
  destination := 'abc';
  writeln(destination);
  source := 'toolong';
  destination := source;
  writeln(destination)
end.

