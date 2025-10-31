program Labels;
label L1;
var a: integer;
begin
  a := 0;
  L1: a := a + 1;
  if a < 1 then goto L1
end.
