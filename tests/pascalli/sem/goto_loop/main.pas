program GotoLoop;
var n: integer;
begin
  n := 3;
  again: if n > 0 then
  begin
    writeln(n);
    n := n - 1;
    goto again
  end
end.
