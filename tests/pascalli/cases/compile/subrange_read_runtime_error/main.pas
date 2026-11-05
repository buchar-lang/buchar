// =============================================
// File: tests\pascalli\cases\compile\subrange_read_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: Read checks what it stores into a subrange.
program SubrangeRead;
var
  d: 0..9;
begin
  Read(d);
  writeln(d)
end.
