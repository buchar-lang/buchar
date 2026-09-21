// =============================================
// File: tests\pascalli\cases\compile\const_string\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ConstString;
const greeting = "hello world";
const answer = 42;
const ratio = 3.5;
const enabled = true;
begin
  writeln(greeting);
  writeln(answer);
  writeln(ratio);
  if enabled then writeln(1) else writeln(0)
end.
