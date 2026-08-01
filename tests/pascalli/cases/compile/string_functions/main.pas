program StringFunctions;
var
  s: string;
  n: integer;
begin
  s := "Hello";
  n := Length(s);
  writeln(n);

  s := Concat("Hello", ", world");
  writeln(s);

  s := Copy("Hello, world", 1, 5);
  writeln(s);

  s := Copy("Hello, world", 8, 5);
  writeln(s);

  n := Pos("world", "Hello, world");
  writeln(n);

  n := Pos("xyz", "Hello, world");
  writeln(n)
end.
