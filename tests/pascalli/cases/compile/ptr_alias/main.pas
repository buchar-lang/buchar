program PtrAlias;
type
  PInt = ^integer;
var
  p: PInt;
  q: PInt;
begin
  new(p);
  new(q);
  p^ := 10;
  q^ := 20;
  writeln(p^);
  writeln(q^);
  writeln(p^ + q^);
  dispose(p);
  dispose(q)
end.
