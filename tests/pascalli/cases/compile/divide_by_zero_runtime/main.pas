program DivideByZeroRuntime;
var
  divisor: integer;
  value: integer;
begin
  divisor := 0;
  value := 17;
  writeln('before');
  writeln(value div divisor);
  writeln('unreachable')
end.
