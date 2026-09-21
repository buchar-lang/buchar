// =============================================
// File: tests\pascalli\cases\compile\uses_transitive\a.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit a;
uses b;

interface
  procedure AProc;

implementation

  procedure AProc;
  begin
    writeln('A')
  end;

initialization
  begin
    writeln('a init')
  end

end.
