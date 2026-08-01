program TypeAlias;
type
  MyInt = integer;
  MyReal = real;
  Count = MyInt;
var
  n: MyInt;
  x: MyReal;
  k: Count;
begin
  n := 42;
  x := 3.14;
  k := 7;
  writeln(n);
  writeln(x);
  writeln(k);
  writeln(n + k)
end.
