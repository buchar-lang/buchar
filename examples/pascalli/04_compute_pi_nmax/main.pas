// =============================================
// File: examples\pascalli\04_compute_pi_nmax\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ComputePi;

var
  n : integer;
  pi1, pi2 : real;


function ArcTanTaylor(x : real; terms : integer) : real;
var
  k : integer;
  sum : real;
  power : real;
  x2 : real;
  sign : real;
begin
  sum := 0.0;
  power := x;
  x2 := x * x;
  sign := 1.0;

  for k := 0 to terms - 1 do
  begin
    sum := sum + sign * power / (2 * k + 1);

    power := power * x2;
    sign := -sign;
  end;

  ArcTanTaylor := sum;
end;


function PiByLeibniz(terms : integer) : real;
begin
  PiByLeibniz := 4.0 * ArcTanTaylor(1.0, terms);
end;


function PiByMachin(terms : integer) : real;
var
  a, b : real;
begin
  a := ArcTanTaylor(1.0 / 5.0, terms);
  b := ArcTanTaylor(1.0 / 239.0, terms);

  PiByMachin := 16.0 * a - 4.0 * b;
end;


begin
  n := 20;

  pi1 := PiByLeibniz(n);
  pi2 := PiByMachin(n);

  writeln('Number of terms: ', n);
  writeln('Pi by classical arctan(1) Taylor series: ', pi1);
  writeln('Pi by Machin formula:                  ', pi2);
end.