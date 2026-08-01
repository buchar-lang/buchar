program SubrangeArrayBounds;
var
  a: array [1..5] of integer;
begin
  a[1] := 10;
  a[3] := 20;
  writeln(a[1]);
  writeln(a[3])
end.
