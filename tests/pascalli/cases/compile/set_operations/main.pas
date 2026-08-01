program SetOperations;
var a, b, c: set of 0..15;
begin
  a := [1, 2, 3, 4];
  b := [3, 4, 5, 6];
  c := a + b;
  if 1 in c then writeln(1) else writeln(0);
  if 5 in c then writeln(1) else writeln(0);
  c := a * b;
  if 3 in c then writeln(1) else writeln(0);
  if 1 in c then writeln(1) else writeln(0);
  c := a - b;
  if 1 in c then writeln(1) else writeln(0);
  if 3 in c then writeln(1) else writeln(0)
end.
