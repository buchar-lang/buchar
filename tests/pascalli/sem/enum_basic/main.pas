program EnumBasic;
type
  Dir = (North, East, South, West);
var
  d: Dir;
begin
  d := North;
  writeln(ord(d));
  d := South;
  writeln(ord(d))
end.
