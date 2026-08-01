program SetMembershipBasic;
var s: set of 0..7;
begin
  s := [1, 3, 5, 7];
  if 3 in s then writeln(1) else writeln(0);
  if 2 in s then writeln(1) else writeln(0)
end.
