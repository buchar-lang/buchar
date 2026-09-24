// =============================================
// File: tests\pascalli\cases\compile\input_line_expression\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program InputLineExpression;
var answer: string;
begin
  answer := inputln;
  writeln(answer);
  writeln(Length(answer))
end.
