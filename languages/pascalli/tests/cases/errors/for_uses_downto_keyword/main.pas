program BadFor;
var i: integer;
begin
  for i := 3 downto 1 do i := i - 1;  // grammar expects 'down to'
end.
