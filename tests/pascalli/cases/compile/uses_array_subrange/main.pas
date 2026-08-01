program UsesArraySubrange;
uses shapes;
var
  d: TDigit;
  v: TVec;
begin
  d := 5;
  v[1] := 42;
  v[3] := 7;
  writeln(d);
  writeln(v[1]);
  writeln(v[3])
end.
