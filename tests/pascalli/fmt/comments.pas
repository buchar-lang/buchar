// =============================================
// File: tests\pascalli\fmt\comments.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// Counts down from three.
program Comments;

// Loop state.
var
  // The counter.
  i: integer;

begin
  // Start high.
  i := 3;
  (* Count down. *)
  while i > 0 do
  begin
    // Print, then step.
    writeln('i: ', i);
    i := i - 1
  end
end.
