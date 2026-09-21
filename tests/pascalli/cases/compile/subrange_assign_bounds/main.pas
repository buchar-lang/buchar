// =============================================
// File: tests\pascalli\cases\compile\subrange_assign_bounds\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program SubrangeAssignBounds;
type
  ByteRange = 0..255;
var
  lo, hi: ByteRange;
begin
  lo := 0;
  hi := 255;
  writeln(lo);
  writeln(hi)
end.
