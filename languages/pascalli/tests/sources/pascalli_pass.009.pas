program test_pass_001;
label
    ep1;
label   
    ep2, ep3;
var
    X: real;
begin
    a := 1;
    goto ep2;
    ep1: proc1(a, b);
    a := a + 1;
    goto ep3;
    ep2: b := a + func1(a + b);
    goto ep1;
    ep3: begin end
end.
