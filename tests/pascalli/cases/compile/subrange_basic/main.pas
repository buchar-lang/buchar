// =============================================
// File: tests\pascalli\cases\compile\subrange_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program SubrangeBasic;
type
  Digits = 0..9;
var
  d: Digits;
begin
  d := 5;
  writeln(d)
end.
