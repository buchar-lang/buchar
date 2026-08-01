program CutDerefAssign;
var
  p: ^integer;
begin
  new(p);
  p^ := ;
  dispose(p)
end.
