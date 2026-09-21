// =============================================
// File: tests\pascalli\cases\compile\string_aliasing\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StringAliasing;
var
  s: string;
  t: string;
begin
  s := 'hello';
  t := s;
  Insert(' world', s, 6);
  writeln(s);
  writeln(t);
end.
