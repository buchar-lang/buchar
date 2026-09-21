// =============================================
// File: tests\pascalli\cases\compile\string_mutation_chain\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StringMutationChain;
var
  s: string;
begin
  s := 'abcdef';
  Delete(s, 4, 3);
  writeln(s);
  Insert('XYZ', s, 4);
  writeln(s);
  Delete(s, 1, 3);
  writeln(s);
end.
