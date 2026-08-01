program OutParamBasic;

procedure GetValue(out result: integer);
begin
  result := 42
end;

var x: integer;
begin
  x := 0;
  GetValue(x);
  writeln(x)
end.
