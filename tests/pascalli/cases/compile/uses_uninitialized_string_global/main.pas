// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_uninitialized_string_global\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program UsesUninitializedStringGlobal;
uses stringstore;
begin
  writeln(Length(labelText));
  writeln(labelText);
  writeln(Seed);
  writeln(labelText);
  writeln(Suffix('-x'));
  writeln(labelText)
end.

