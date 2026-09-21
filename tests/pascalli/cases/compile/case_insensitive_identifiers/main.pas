// =============================================
// File: tests\pascalli\cases\compile\case_insensitive_identifiers\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CaseInsensitiveIdentifiers;

function Double(const Value: integer): integer;
begin
  Double := value * 2
end;

begin
  writeln(double(21));
  writeln(DOUBLE(5))
end.
