program UsesEnumSet;
uses palette;
var
  c: TColor;
  s: TColorSet;
begin
  c := Green;
  writeln(ord(c));
  c := Blue;
  writeln(ord(c));
  s := [Red, Blue];
  if Red in s then writeln(1) else writeln(0);
  if Green in s then writeln(1) else writeln(0)
end.
