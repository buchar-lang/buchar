// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_uninitialized_set_global\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program UsesUninitializedSetGlobal;
uses setstore;
begin
  writeln(1 in tags);
  writeln(Seed);
  tags := tags + [3];
  writeln(3 in tags)
end.

