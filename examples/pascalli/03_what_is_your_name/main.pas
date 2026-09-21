// =============================================
// File: examples\pascalli\03_what_is_your_name\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program WhatIsYourName;
var
    s: string;
    age: integer;
    fraction: real;
begin
    write("What is your name? ");
    readln(s);
    writeln("Your name is ", s, ".");
    write("How old are you? ");
    readln(age);
    writeln("You are ", age, ".");
    write("How much of pizza do you want? ");
    readln(fraction);
    writeln("I am ordering ", fraction," of pizza for you.");
end.