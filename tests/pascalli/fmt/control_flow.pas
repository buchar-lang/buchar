program ControlFlow;

var
  i: integer;
  x: real;

begin
  i := 0;
  while i < 10 do
  begin
    if i mod 2 = 0 then
      writeln('even: ', i)
    else
      writeln('odd: ', i);
    i := i + 1
  end;
  for i := 1 to 5 do
    writeln('for: ', i);
  i := 3;
  repeat
    writeln('repeat: ', i);
    i := i - 1
  until i = 0
end.
