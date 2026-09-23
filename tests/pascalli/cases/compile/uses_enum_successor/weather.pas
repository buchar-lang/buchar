// =============================================
// File: tests\\pascalli\\cases\\compile\\uses_enum_successor\\weather.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit weather;
interface
  type Weather = (Sunny, Cloudy, Rainy);
  var today: Weather;
  function Tomorrow(value: Weather): Weather;
implementation
  function Tomorrow(value: Weather): Weather;
  begin
    Tomorrow := Succ(value)
  end;
initialization
  begin
    today := Cloudy
  end
end.

