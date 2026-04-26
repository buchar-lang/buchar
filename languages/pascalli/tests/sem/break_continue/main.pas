program BreakContinue;
var i: integer;
begin
  i := 0;
  while i < 10 do
  begin
    i := i + 1;
    if i = 3 then continue;
    if i = 6 then break;
    writeln(i)
  end
end.
