// =============================================
// File: tests\\pascalli\\cases\\compile\\string_concat_pair\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StringConcatPair;
var left, right, combined: string;
begin
  left := 'foo';
  right := 'bar';
  combined := Concat(left, right);
  writeln(combined)
end.

