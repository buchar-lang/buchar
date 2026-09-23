// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_insert_overflow_runtime\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringInsertOverflowRuntime;
var target: string[3];
begin
  target := 'abc';
  Insert('x', target, 2)
end.

