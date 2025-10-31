program test_pass_011;
begin
    a := 1;
    b := 2;
    if a < b then 
        min := a
    else
        min := b;
    writeln(min)
end.
