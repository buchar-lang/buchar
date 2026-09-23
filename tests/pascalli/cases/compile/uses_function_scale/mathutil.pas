// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_function_scale\\mathutil.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit mathutil;
interface
  function Scale(value: integer): integer;
implementation
  function Scale(value: integer): integer;
  begin
    Scale := value * 4
  end;
end.

