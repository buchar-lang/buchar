program PtrParam;
var
  p: ^integer;

procedure increment(ptr: ^integer);
begin
  ptr^ := ptr^ + 1
end;

begin
  new(p);
  p^ := 5;
  writeln(p^);
  increment(p);
  writeln(p^);
  increment(p);
  increment(p);
  writeln(p^);
  dispose(p)
end.
