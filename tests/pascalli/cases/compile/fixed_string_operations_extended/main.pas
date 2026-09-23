// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_operations_extended\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringOperationsExtended;
type Small = string[32];
var
  fixed: Small;
  arcValue, joined, clipped, dynamicValue, selfValue: string;
begin
  fixed := 'alpha';
  arcValue := 'alpha';
  writeln(Length(fixed));
  writeln(fixed = arcValue);
  writeln(fixed <> 'beta');
  writeln(Pos('ph', fixed));
  joined := Concat(fixed, '-x');
  writeln(joined);
  clipped := Copy(fixed, 2, 3);
  writeln(clipped);
  Insert('!', fixed, 3);
  writeln(Concat(fixed, ''));
  Delete(fixed, 2, 2);
  writeln(Concat(fixed, ''));
  dynamicValue := 'abc';
  Insert(fixed, dynamicValue, 2);
  writeln(dynamicValue);
  Delete(dynamicValue, 2, 4);
  writeln(dynamicValue);
  selfValue := 'ab';
  Insert(selfValue, selfValue, 2);
  writeln(selfValue)
end.

