// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_uninitialized_string_global\\stringstore.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit stringstore;
interface
  var labelText: string;
  function Seed: integer;
  function Suffix(value: string): integer;
implementation
  function Seed: integer;
  begin
    labelText := Concat(labelText, 'counter');
    Seed := Length(labelText)
  end;
  function Suffix(value: string): integer;
  begin
    labelText := Concat(labelText, value);
    Suffix := Length(labelText)
  end;
end.

