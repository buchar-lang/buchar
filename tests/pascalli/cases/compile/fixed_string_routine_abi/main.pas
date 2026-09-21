// =============================================
// File: tests\pascalli\cases\compile\fixed_string_routine_abi\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringRoutineAbi;
var
  source: string[8];
  target: string[12];
  output: string[8];

procedure Transfer(value: string[8]; const borrowed: string[8];
                   var destination: string[12]; out result: string[8]);
begin
  value := 'copy';
  destination := borrowed;
  result := value
end;

function Make: string[8];
begin
  Make := 'made'
end;

begin
  source := 'hello';
  Transfer(source, source, target, output);
  writeln(source);
  writeln(target);
  writeln(output);
  writeln(Make)
end.
