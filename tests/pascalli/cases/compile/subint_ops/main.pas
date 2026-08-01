program SubintOps;
var
  b: byte;
  w: word;
begin
  b := 10;
  writeln(b);
  if b < 100 then
    writeln(1)
  else
    writeln(0);
  w := 255;
  writeln(w)
end.
