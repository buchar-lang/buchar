// =============================================
// File: tests\\pascalli\\cases\\compile\\input_line_with_prompt\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program InputLineWithPrompt;
var name: string;
begin
  write('Name: ');
  readln(name);
  writeln(name)
end.
