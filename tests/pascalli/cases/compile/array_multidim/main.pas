program ArrayMultiDim;
var
  m: array[1..3] of array[1..4] of integer;
begin
  m[2][3] := 42;
  writeln(m[2][3])
end.
