program FuncVarBasic;
function GetAnswer: integer;
begin
  GetAnswer := 42
end;
var f: function: integer;
var r: integer;
begin
  f := GetAnswer;
  r := f;
  writeln(r)
end.
