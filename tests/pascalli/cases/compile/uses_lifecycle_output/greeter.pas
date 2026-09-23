// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_lifecycle_output\\greeter.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit greeter;
interface
  function Greet(times: integer): integer;
implementation
  function Greet(times: integer): integer;
  begin
    Greet := times * 2
  end;
initialization
  begin
    writeln(100)
  end
finalization
  begin
    writeln(200)
  end
end.

