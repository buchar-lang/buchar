program test_pass_021;
begin
    repeat
        if a < 10 then
            break;
        if b > 50 then  
            continue
        else
            a := b - a
    until false
end.
