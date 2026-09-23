// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_global_values\\counters.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit counters;
interface
  const scale = 10;
  var total: integer;
  function Bump(value: integer): integer;
implementation
  function Bump(value: integer): integer;
  begin
    total := total + value;
    Bump := total
  end;
initialization
  begin
    total := 0;
    writeln('counter')
  end
finalization
  begin
    writeln(total)
  end
end.

