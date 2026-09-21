// =============================================
// File: tests\pascalli\cases\compile\uses_shared_string\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program UsesSharedString;
uses strstore;
var
  local: string;
begin
  msg := 'hello';
  writeln(msg);
  local := msg;
  msg := 'world';
  writeln(msg);
  writeln(local)
end.
