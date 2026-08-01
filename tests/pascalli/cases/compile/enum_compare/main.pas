program EnumCompare;
type
  Color = (Red, Green, Blue);
var
  c: Color;
begin
  c := Green;
  if c = Green then
    writeln(1)
  else
    writeln(0);
  if c = Red then
    writeln(1)
  else
    writeln(0);
  if c <> Blue then
    writeln(1)
  else
    writeln(0)
end.
