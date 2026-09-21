// =============================================
// File: tests\pascalli\cases\compile\string_delete_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StringDeleteBasic;
var
  s: string;
begin
  s := 'Hello, dear World!';
  Delete(s, 7, 6);
  writeln(s);
  Delete(s, length(s), 1);
  writeln(s);
end.
