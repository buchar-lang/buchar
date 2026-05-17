program SetChar;
var s: set of 0..255;
begin
  s := [97..122];
  if 97 in s then writeln(1) else writeln(0);
  if 122 in s then writeln(1) else writeln(0);
  if 65 in s then writeln(1) else writeln(0)
end.
