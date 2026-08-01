program ValueParamIsolation;

procedure TryModify(n: integer);
begin
  n := n + 100
end;

var x: integer;
begin
  x := 5;
  TryModify(x);
  writeln(x)
end.
