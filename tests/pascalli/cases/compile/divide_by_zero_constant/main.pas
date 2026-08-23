program DivideByZeroConstant;
const
  Nothing = 0;
var
  value: integer;
begin
  value := 17;
  writeln(value div 0);
  writeln(value mod 0);
  writeln(value div Nothing)
end.
