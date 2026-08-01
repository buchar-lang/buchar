program FuncArgVar;
function GetAnswer: integer;
begin
  GetAnswer := 42
end;
var f: function: integer;
procedure Use(vf: function: integer);
begin
  writeln(vf)
end;
begin
  f := GetAnswer;
  Use(f)
end.
