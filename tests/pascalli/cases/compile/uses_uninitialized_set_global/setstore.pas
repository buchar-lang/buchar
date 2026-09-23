// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_uninitialized_set_global\\setstore.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit setstore;
interface
  var tags: set of integer;
  function Seed: integer;
implementation
  function Seed: integer;
  begin
    tags := tags + [1, 2, 1];
    Seed := Ord((1 in tags) and (2 in tags))
  end;
end.

