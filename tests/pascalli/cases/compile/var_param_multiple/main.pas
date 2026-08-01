program VarParamMultiple;

procedure Swap(var a: integer; var b: integer);
var t: integer;
begin
  t := a;
  a := b;
  b := t
end;

var x: integer;
var y: integer;
begin
  x := 3;
  y := 7;
  Swap(x, y);
  writeln(x);
  writeln(y)
end.
