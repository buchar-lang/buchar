// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_representation_roundtrip\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringRepresentationRoundtrip;
var
  literalValue: string[8];
  wider: string[16];
  arcFromFixed: string;
  arcSource: string;
  fixedFromArc: string[4];
  roundTrip: string;
  assigned: string[8];
  emptyValue: string[3];
  emptyArc: string;
begin
  literalValue := 'abc';
  wider := literalValue;
  arcFromFixed := wider;
  writeln(arcFromFixed);
  arcSource := 'xy';
  fixedFromArc := arcSource;
  roundTrip := fixedFromArc;
  writeln(roundTrip);
  assigned := 'seed';
  assigned := arcSource;
  wider := assigned;
  arcFromFixed := wider;
  writeln(arcFromFixed);
  emptyArc := emptyValue;
  writeln(emptyArc)
end.

