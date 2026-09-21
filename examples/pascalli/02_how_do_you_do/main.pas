// =============================================
// File: examples\pascalli\02_how_do_you_do\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program HowDoYouDo;
var
    s: string;
begin
    write("What is your name: ");
    s := inputln;
    write("Your name is: ", s)
end.