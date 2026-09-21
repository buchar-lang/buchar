// =============================================
// File: tests\pascalli\cases\compile\subint_ops\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program SubintOps;
var
  b: byte;
  w: word;
begin
  b := 10;
  writeln(b);
  if b < 100 then
    writeln(1)
  else
    writeln(0);
  w := 255;
  writeln(w)
end.
