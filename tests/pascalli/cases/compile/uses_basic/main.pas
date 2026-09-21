// =============================================
// File: tests\pascalli\cases\compile\uses_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program UsesBasic;
uses mylib;
begin
  Greet;
  writeln('ok');
  writeln(RunCount);
  RunCount := RunCount + 1;
  writeln(RunCount)
end.
