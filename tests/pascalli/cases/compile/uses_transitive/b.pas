// =============================================
// File: tests\pascalli\cases\compile\uses_transitive\b.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit b;

interface
  procedure BProc;
  const B_CONST = 1;

implementation

  procedure BProc;
  begin
    writeln('B')
  end;

initialization
  begin
    writeln('b init')
  end

end.
