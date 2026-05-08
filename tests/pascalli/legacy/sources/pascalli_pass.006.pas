program test_pass_006;

const 
    pi = 3.14;
    e = 2.71;
    text = 'ahoj';

procedure proc1; external;

procedure proc2(a, b: integer; c: real); external;

var
    X: real;
    i,j,k: integer;
    s: string;

function func1: integer; external;

function func2(s: string): real; external;

begin
end.
