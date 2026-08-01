program RecordAlias;
type
  Meters = integer;
  Box = record
    width: Meters;
    height: integer;
  end;
var
  b: Box;

function area(w: integer; h: integer): integer;
begin
  area := w * h
end;

begin
  b.width := 5;
  b.height := 3;
  writeln(b.width);
  writeln(b.height);
  writeln(area(b.width, b.height))
end.
