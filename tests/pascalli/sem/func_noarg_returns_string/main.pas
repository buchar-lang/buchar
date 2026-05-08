program FuncNoArgReturnsString;
var s: string;
function GetMessage: string;
begin
    GetMessage := "NoArg works"
end;
begin
    s := GetMessage;
    writeln(s)
end.
