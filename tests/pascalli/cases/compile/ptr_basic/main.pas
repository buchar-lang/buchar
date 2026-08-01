program PtrBasic;
var
  p: ^integer;
  x: integer;
begin
  new(p);
  p^ := 42;
  x := p^;
  writeln(x);
  p^ := p^ + 1;
  writeln(p^);
  dispose(p)
end.
