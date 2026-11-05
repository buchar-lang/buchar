// =============================================
// File: tests\pascalli\cases\compile\subrange_bound_declaration_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: an empty subrange and a real bound are refused.
program SubrangeBoundDeclaration;
var
  d: 9..0;
  e: 0..2.5;
begin
  writeln(1)
end.
