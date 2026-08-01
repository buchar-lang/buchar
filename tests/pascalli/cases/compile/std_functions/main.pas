program StdFunctions;
var
  n: integer;
  x: real;
begin
  n := abs(-42);
  writeln(n);

  x := abs(-3.14);
  writeln(x);

  n := sqr(5);
  writeln(n);

  x := sqr(2.5);
  writeln(x);

  n := trunc(3.9);
  writeln(n);

  n := trunc(-3.9);
  writeln(n);

  n := round(3.7);
  writeln(n);

  n := round(3.2);
  writeln(n);

  x := sqrt(9.0);
  writeln(x);

  n := pred(10);
  writeln(n);

  n := succ(10);
  writeln(n);

  n := ord(true);
  writeln(n);

  n := ord(false);
  writeln(n)
end.
