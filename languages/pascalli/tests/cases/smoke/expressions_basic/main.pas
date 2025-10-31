program ExprBasic;
var a, b, c: integer;
begin
  a := 1;
  b := 2 * 3 + 4;
  c := -a + b * 2;
  if c >= 0 then c := c else c := 0
end.
