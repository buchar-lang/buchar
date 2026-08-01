program UsesBasic;
uses mylib;
begin
  Greet;
  writeln('ok');
  writeln(RunCount);
  RunCount := RunCount + 1;
  writeln(RunCount)
end.
