program FuncNoArgChained;
var s: string;
function Inner: string;
begin
    Inner := "inner result"
end;
function Outer: string;
begin
    Outer := Inner
end;
begin
    s := Outer;
    writeln(s)
end.
