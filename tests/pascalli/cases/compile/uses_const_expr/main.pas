// =============================================
// File: tests\pascalli\cases\compile\uses_const_expr\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program UsesConstExpr;
uses constdefs;
const local = next + 1;
begin
  writeln(next);
  writeln(negative);
  writeln(product);
  writeln(realProduct);
  writeln(copiedText);
  writeln(local)
end.
