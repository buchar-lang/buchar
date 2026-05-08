program IntegerRelationsBooleanOutput;
var
  ok: boolean;
begin
  ok := 1 < 2;
  writeln(ok);
  ok := 2 <= 2;
  writeln(ok);
  ok := 3 = 4;
  writeln(ok);
  ok := 5 <> 6;
  writeln(ok);
  ok := 7 > 8;
  writeln(ok);
  ok := 9 >= 1;
  writeln(ok)
end.
