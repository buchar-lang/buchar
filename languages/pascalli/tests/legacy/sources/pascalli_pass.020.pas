program test_pass_020;
begin
    repeat
        while b < a do
            a := a + 1;
        b := - a;
        proc("stop that!")
    until a > 100
end.
