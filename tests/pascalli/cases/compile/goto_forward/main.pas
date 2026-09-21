// =============================================
// File: tests\pascalli\cases\compile\goto_forward\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program GotoForward;
begin
  goto skip;
  writeln(0);
  skip: writeln(42)
end.
