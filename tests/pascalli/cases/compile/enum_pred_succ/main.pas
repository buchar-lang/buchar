program EnumPredSucc;
type
  Dir = (North, East, South, West);
var
  d: Dir;
begin
  d := North;
  writeln(ord(succ(d)));
  d := West;
  writeln(ord(pred(d)))
end.
