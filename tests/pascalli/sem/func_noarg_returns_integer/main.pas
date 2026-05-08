program FuncNoArgReturnsInteger;
var n: integer;
function GetAnswer: integer;
begin
    GetAnswer := 42
end;
begin
    n := GetAnswer;
    writeln(n)
end.
