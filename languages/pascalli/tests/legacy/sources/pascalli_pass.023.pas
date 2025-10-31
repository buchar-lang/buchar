program test_pass_023;
begin
    res := 0;
    for n := 1 to b + getint(N) do 
        for m := n down to 1 do
            begin
                res := res + m*n;
                writeln(res)
            end
end.
