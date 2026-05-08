program test_pass_016;

function func_out(s: string): integer; 
const
    pi = 3.14;
var 
    a, b: integer;

    function func_in(a: integer): integer;
    var
        inside: integer;
    begin
        result := a+5
    end;

begin
    a := 1;
    b := 2;
    doit(a + b)
end;

begin
    writeln("Hello World!")
end.
