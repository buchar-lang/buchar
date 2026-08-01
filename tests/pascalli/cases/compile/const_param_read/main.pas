program ConstParamRead;

function Double(const n: integer): integer;
begin
  Double := n * 2
end;

begin
  writeln(Double(5));
  writeln(Double(21))
end.
