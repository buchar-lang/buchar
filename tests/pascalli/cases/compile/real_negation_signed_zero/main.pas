// =============================================
// File: tests\pascalli\cases\compile\real_negation_signed_zero\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCLE/LOWER-3: unary minus on a real is IEEE negation, so -x of +0.0 is
// -0.0 and agrees with -1.0 * x; 1.0 / -x shows the sign.

program RealNegationSignedZero;
var pz: real; nz: real; big: real; inf: real;
begin
  pz := 0.0;
  nz := -pz;
  big := 2.5;
  inf := 1.0 / pz;
  writeln(-pz);
  writeln(1.0 / -pz);
  writeln(-1.0 * pz);
  writeln(1.0 / (-1.0 * pz));
  writeln(-nz);
  writeln(1.0 / -nz);
  writeln(-big);
  writeln(1.0 / -big);
  writeln(-inf);
  writeln(1.0 / -inf)
end.
