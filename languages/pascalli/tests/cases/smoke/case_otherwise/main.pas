program CaseOtherwise;
var x, y: integer;
begin
  x := 2;
  case x of
    1, 3: y := 10;
    2:    y := 20;
  otherwise
    y := 0
  end
end.
