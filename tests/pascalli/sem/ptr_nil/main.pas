program PtrNil;
var
  p: ^integer;
begin
  p := nil;
  if p = nil then
    writeln(1)
  else
    writeln(0);
  new(p);
  p^ := 99;
  if p <> nil then
    writeln(p^)
  else
    writeln(0);
  dispose(p);
  p := nil;
  if p = nil then
    writeln(1)
  else
    writeln(0)
end.
