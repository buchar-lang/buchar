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