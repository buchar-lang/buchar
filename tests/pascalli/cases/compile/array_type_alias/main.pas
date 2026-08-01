program ArrayTypeAlias;
type
  IntRow = array[1..5] of integer;
var
  row: IntRow;
  n: integer;
begin
  row[1] := 10;
  row[2] := 20;
  n := row[1] + row[2];
  writeln(n)
end.
