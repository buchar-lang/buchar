program RecordBasic;
type
  Point = record
    x: integer;
    y: integer;
  end;
var
  p: Point;
begin
  p.x := 42;
  p.y := 7;
  writeln(p.x);
  writeln(p.y);
  p.x := p.x + p.y;
  writeln(p.x)
end.
