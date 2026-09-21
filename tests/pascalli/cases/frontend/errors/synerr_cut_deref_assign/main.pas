// =============================================
// File: tests\pascalli\cases\frontend\errors\synerr_cut_deref_assign\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CutDerefAssign;
var
  p: ^integer;
begin
  new(p);
  p^ := ;
  dispose(p)
end.
