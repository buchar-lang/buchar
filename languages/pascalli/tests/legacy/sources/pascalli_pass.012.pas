program test_pass_012;
begin
    a := 1;
    b := 2;
    if a < b then 
    begin
        min := a
    end else begin
        min := b
    end;
    writeln(min)
end.
