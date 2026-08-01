program FuncArgNamed;
function GetAnswer: integer;
begin
  GetAnswer := 42
end;
procedure Use(f: function: integer);
begin
  writeln(f)
end;
begin
  Use(GetAnswer)
end.
