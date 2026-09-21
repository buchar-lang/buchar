// =============================================
// File: examples\pascalli\05_compute_pi_with_accuracy\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ComputePiWithAccuracy;

var
  accuracy : real;

  pi1, pi2 : real;
  atan1, atan5, atan239 : real;

  iter1 : integer;
  iter5 : integer;
  iter239 : integer;
  iterMachinTotal : integer;


procedure ArcTanTaylorAccuracy(
  x : real;
  requiredError : real;
  var value : real;
  var iterations : integer
);
var
  k : integer;
  sum : real;
  numerator : real;
  denominator : integer;
  term : real;
  x2 : real;
begin
  sum := 0.0;
  k := 0;
  numerator := x;
  x2 := x * x;
  iterations := 0;

  denominator := 2 * k + 1;
  term := numerator / denominator;

  while abs(term) >= requiredError do
  begin
    sum := sum + term;
    iterations := iterations + 1;

    k := k + 1;
    numerator := -numerator * x2;

    denominator := 2 * k + 1;
    term := numerator / denominator;
  end;

  value := sum;
end;


begin
  accuracy := 0.000001;

  //{ ------------------------------------------------------------ }
  //{ Method 1: pi = 4 * arctan(1)                                }
  //{ The error of arctan(1) must be smaller than accuracy / 4.    }
  //{ ------------------------------------------------------------ }

  ArcTanTaylorAccuracy(1.0, accuracy / 4.0, atan1, iter1);
  pi1 := 4.0 * atan1;


  //{ ------------------------------------------------------------ }
  //{ Method 2: Machin formula                                     }
  //{                                                              }
  //{ pi = 16 * arctan(1/5) - 4 * arctan(1/239)                   }
  //{                                                              }
  //{ We split the allowed error between the two arctan terms.     }
  //{ ------------------------------------------------------------ }

  ArcTanTaylorAccuracy(1.0 / 5.0, accuracy / 32.0, atan5, iter5);
  ArcTanTaylorAccuracy(1.0 / 239.0, accuracy / 8.0, atan239, iter239);

  pi2 := 16.0 * atan5 - 4.0 * atan239;

  iterMachinTotal := iter5 + iter239;


  writeln('Required accuracy: ', accuracy);
  writeln;

  writeln('Classical method: pi = 4 * arctan(1)');
  writeln('pi = ', pi1);
  writeln('iterations = ', iter1);
  writeln;

  writeln('Machin method: pi = 16 * arctan(1/5) - 4 * arctan(1/239)');
  writeln('pi = ', pi2);
  writeln('iterations for arctan(1/5)   = ', iter5);
  writeln('iterations for arctan(1/239) = ', iter239);
  writeln('total iterations             = ', iterMachinTotal);
end.