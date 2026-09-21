// =============================================
// File: tests\pascalli\cases\compile\clocks\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

(* BUCLE/RUNTIME-10: the three clocks, as PASCALLI spells them.

   They are value builtins rather than calls because Pascal has no empty
   argument list, so Now reads the way InputLn does and the way Delphi's own
   Now does. That is the language's decision; the three runtime symbols
   underneath are BUCLE's, and are the same ones BUCHAR reaches.

   Spelled in PascalCase deliberately. PASCALLI is case-insensitive, and until
   BUCLE/RUNTIME-10 a value builtin was matched against its table key
   literally while a call builtin was canonicalized - so Sqrt(9.0) worked in
   any capitalization and InputLn bound nothing, lowered to nothing, and left
   its variable uninitialized. This case fails if that ever regresses.

   Nothing here prints a clock reading. A time is not reproducible, so every
   assertion is a derived fact that holds on any machine on any day. The loop
   exists to be measured and its result is printed, because a loop nobody reads
   is dead code and a dead loop would make the cycle assertion pass for the
   wrong reason. *)
program Clocks;
var
  t0, t1, acc: real;
  c0, c1, ms: int64;
  i: integer;
begin
  t0 := Now;
  c0 := Ticks;

  acc := 0.0;
  for i := 1 to 200000 do
    acc := acc + i * 0.5;

  t1 := Now;
  c1 := Ticks;

  (* The monotonic clock never moves backwards. Not strict: the loop may finish
     inside one 100 ns tick, and demanding a strict increase would assert the
     machine's speed rather than the clock's contract. *)
  writeln(t1 >= t0);

  (* The cycle counter advances across work. Strict, because two hundred
     thousand floating-point additions cannot retire in zero cycles. *)
  writeln(c1 > c0);

  (* The wall clock reads as a Unix millisecond timestamp: after 2023-11-14 and
     before 2050-01-01. A reading outside that window means the epoch or the
     scale is wrong, which monotonicity alone would not catch. *)
  ms := MSecNow;
  writeln(ms > 1700000000000);
  writeln(ms < 2524608000000);

  writeln(acc > 0.0)
end.
