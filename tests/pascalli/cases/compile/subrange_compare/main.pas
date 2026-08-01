program SubrangeCompare;
type
  Range = 1..10;
var
  x: Range;
begin
  x := 5;
  if x < 8 then
    writeln(1)
  else
    writeln(0);
  if x = 5 then
    writeln(1)
  else
    writeln(0);
  if x > 6 then
    writeln(1)
  else
    writeln(0)
end.
