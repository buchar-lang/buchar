// =============================================
// File: tests\pascalli\cases\compile\set_membership_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program SetMembershipBasic;
var s: set of 0..7;
begin
  s := [1, 3, 5, 7];
  if 3 in s then writeln(1) else writeln(0);
  if 2 in s then writeln(1) else writeln(0)
end.
