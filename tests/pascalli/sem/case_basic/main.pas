program CaseBasic;
var x: integer;
begin
  x := 2;
  case x of
    1: writeln(1);
    2: writeln(2);
    3: writeln(3);
  otherwise
    writeln(0)
  end
end.
