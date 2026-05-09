program VarParamBasic;

procedure Increment(var n: integer);
begin
  n := n + 1
end;

var x: integer;
begin
  x := 10;
  Increment(x);
  writeln(x)
end.
